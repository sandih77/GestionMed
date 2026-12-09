import os
import qrcode
import json
import pika
from pathlib import Path
import shutil
import socket

BASE_DIR = "/usr/local/cdn/patient"
QUEUE_NAME = "patient"

def get_local_ip():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        s.connect(("8.8.8.8", 80))
        ip = s.getsockname()[0]
        return ip
    finally:
        s.close()


def generate_qr(patient_data):
    patient_id = patient_data["patientId"]

    patient_dir = os.path.join(BASE_DIR, f"{patient_id}/qrcode")
    os.makedirs(patient_dir, exist_ok=True)

    qr_path = os.path.join(
        patient_dir,
        f"{patient_id}_qrcode.jpeg"
    )

    # Récupération automatique de l'adresse IP
    ip = get_local_ip()

    # URL dynamique
    qr_data = (
        f"http://{ip}:8000/fiche.php?id={patient_id}"
    )

    print(f"URL QR : {qr_data}")

    qr = qrcode.QRCode(
        version=None,
        error_correction=qrcode.constants.ERROR_CORRECT_H,
        box_size=10,
        border=4
    )

    qr.add_data(qr_data)
    qr.make(fit=True)

    qr_image = qr.make_image(
        fill_color="black",
        back_color="white"
    ).convert("RGB")

    qr_image.save(qr_path, format="JPEG", quality=95)

    print(f"[OK] Patient {patient_id} : {qr_path}")

def remove_qr(patient_data):
    patient_id = patient_data['patientId']
    numero_identification = patient_data['numeroIdentification'] 
    patient_qr_path = Path(f"{BASE_DIR}/{patient_id}")
    if patient_qr_path.exists() and patient_qr_path.is_dir():
        shutil.rmtree(patient_qr_path)
        print(f"[OK] Patient {numero_identification} qr effacé : {patient_qr_path}")


def on_message_received(ch, method, properties, body):
    try:
        data = json.loads(body.decode("utf-8"))
        print(f" [Python] Traitement du patient : {data.get('numeroIdentification')}")
        
        action = data.get("action")
        if action == "generateQr":
            generate_qr(data)
        elif action == "deleteQr":
            remove_qr(data)
        else :
            print(f"Action inconnue : {action}")

        ch.basic_ack(delivery_tag=method.delivery_tag)
    except Exception as e:
        print(f" [!] Erreur lors du traitement : {e}")
        ch.basic_nack(delivery_tag=method.delivery_tag, requeue=False)

def main():
    credentials = pika.PlainCredentials("sandih", "sandih")
    parameters = pika.ConnectionParameters(
        host="localhost",
        port=5672,
        virtual_host="/",
        credentials=credentials
    )
    
    connection = pika.BlockingConnection(parameters)
    channel = connection.channel()

    channel.queue_declare(queue=QUEUE_NAME, durable=True, exclusive=False, auto_delete=False)
    
    channel.basic_qos(prefetch_count=1)

    channel.basic_consume(
        queue=QUEUE_NAME,
        on_message_callback=on_message_received,
        auto_ack=False
    )

    print(" [*] Worker Python prêt. En attente de nouveaux patients...")
    channel.start_consuming()

if __name__ == "__main__":
    main()