package gestionmed.service.rabbitmq;

import com.google.gson.Gson;
import com.rabbitmq.client.AMQP;
import com.rabbitmq.client.Channel;
import com.rabbitmq.client.Connection;
import com.rabbitmq.client.ConnectionFactory;

import gestionmed.entity.Patient;

import org.springframework.stereotype.Service;

import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;

@Service
public class RabbitMQSender {

    private static final String QUEUE_NAME = "patient";
    private final ConnectionFactory factory;
    private final Gson gson = new Gson();

    public RabbitMQSender() {
        this.factory = new ConnectionFactory();
        this.factory.setHost("localhost");
        this.factory.setPort(5672);
        this.factory.setVirtualHost("/");
        this.factory.setUsername("sandih");
        this.factory.setPassword("sandih");
    }

    public void sendPatientQrRequest(Patient patient) {
        try (Connection connection = factory.newConnection();
                Channel channel = connection.createChannel()) {

            channel.queueDeclare(QUEUE_NAME, true, false, false, null);

            Map<String, Object> payload = new HashMap<>();
            payload.put("patientId", patient.getId());
            payload.put("numeroIdentification", patient.getNumeroIdentification());
            payload.put("action", "generateQr");
            payload.put("timestamp", System.currentTimeMillis());

            String messageJson = gson.toJson(payload);

            AMQP.BasicProperties props = new AMQP.BasicProperties.Builder()
                    .contentType("application/json")
                    .deliveryMode(2)
                    .build();

            channel.basicPublish("", QUEUE_NAME, props, messageJson.getBytes(StandardCharsets.UTF_8));
            System.out.println(" [x] Demande QR envoyée pour le patient : " + patient.getNumeroIdentification());

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void removePatientQr(Patient patient) {
        try (Connection connection = factory.newConnection();
                Channel channel = connection.createChannel()) {

            channel.queueDeclare(QUEUE_NAME, true, false, false, null);

            Map<String, Object> payload = new HashMap<>();
            payload.put("patientId", patient.getId());
            payload.put("numeroIdentification", patient.getNumeroIdentification());
            payload.put("action", "deleteQr");
            payload.put("timestamp", System.currentTimeMillis());

            String messageJson = gson.toJson(payload);

            AMQP.BasicProperties props = new AMQP.BasicProperties.Builder()
                    .contentType("application/json")
                    .deliveryMode(2)
                    .build();

            channel.basicPublish("", QUEUE_NAME, props, messageJson.getBytes(StandardCharsets.UTF_8));
            System.out.println(
                    " [x] Demande d'effacement de qr envoyée pour le patient : " + patient
                            .getNumeroIdentification());

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}