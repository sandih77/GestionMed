
import requests
import os
import qrcode

API_URL = "http://localhost:8080/gestionmed/api/patient/list"
BASE_DIR = "/usr/local/cdn/patient"

import socket

def get_local_ip():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        s.connect(("8.8.8.8", 80))
        ip = s.getsockname()[0]
        return ip
    finally:
        s.close()

def get_patients():

    try:
        response = requests.get(API_URL, timeout=30)

        response.raise_for_status()

        patients = response.json()

        return patients

    except requests.exceptions.RequestException as e:
        print(f"[ERROR] Erreur API : {e}")
        return []

def generate_qr(patient_id, numero_identification):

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


def main():

    print("Récupération des patients via API...")

    patients = get_patients()

    print(f"{len(patients)} patients trouvés.")

    os.makedirs(BASE_DIR, exist_ok=True)

    success = 0
    errors = 0

    for patient in patients:

        try:
            patient_id = patient["id"]
            numero_identification = patient["numeroIdentification"]

            if not numero_identification:
                print(f"[SKIP] Patient {patient_id} : numéro absent")
                continue

            generate_qr(
                patient_id,
                numero_identification
            )

            success += 1

        except Exception as e:
            print(f"[ERROR] Patient : {e}")
            errors += 1

    print("\n========== RÉSULTAT ==========")
    print(f"QR codes générés : {success}")
    print(f"Erreurs : {errors}")
    print("==============================")


if __name__ == "__main__":
    main()
