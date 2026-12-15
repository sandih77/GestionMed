## Consultation

- Etablissement medicale
- Medecin nandray ilay patient
- Parametre
  - temperature
  - tension arterielle (chiffre 2)
  - BPM (battement par minute)
  - poids
- table "consultation"
  - patient
  - medecin
  - etablissement medical
  - mamoka parametre 1 sy ordonnance 1
  - date et heure
- ordonnance
  - medicament
  - posologie
  - duree
- nouvelle entité medicament (anarana/libelle)
- page pour faire consultation
- atao mise à jour ny fiche patient
  - asiana liste consultation sy details

## TABLE

- espace_medical
  - id
  - libelle

- parametre
  - id
  - temperature
  - tension arterielle
  - bpm
  - poids

- medicament
  - id
  - libelle

- ordonnance
  - id
  - medicament_id
  - posologie
  - duree

- consultation
  - id
  - patient_id
  - medecin_id
  - espace_medicale_id
  - ordonnace_id
  - parametre_id
  - date et heure
