package gestionmed.main;

import com.rabbitmq.client.AMQP;
import com.rabbitmq.client.Channel;
import com.rabbitmq.client.Connection;
import com.rabbitmq.client.ConnectionFactory;

import java.nio.charset.StandardCharsets;

public class Producer {
    private final static String QUEUE_NAME = "patient";

    public static void main(String[] argv) throws Exception {
        ConnectionFactory factory = new ConnectionFactory();
        factory.setHost("localhost");
        factory.setPort(5672);
        factory.setVirtualHost("/");
        factory.setUsername("sandih");
        factory.setPassword("sandih");

        try (Connection connection = factory.newConnection();
                Channel channel = connection.createChannel()) {

            // Déclaration cohérente : durable = true
            channel.queueDeclare(QUEUE_NAME, true, false, false, null);

            String message = "{\"id\": 101, \"nom\": \"Dupont\", \"statut\": \"admis\"}";

            // MessagePersistentBasic indique que le message survit au redémarrage du broker
            channel.basicPublish(
                    "",
                    QUEUE_NAME,
                    new AMQP.BasicProperties.Builder()
                            .contentType("application/json")
                            .deliveryMode(2) // 2 = persistant
                            .build(),
                    message.getBytes(StandardCharsets.UTF_8));

            System.out.println(" [Java] Message envoyé dans 'patient' : " + message);
        }
    }
}