<?php

$id = isset($_GET['id']) ? intval($_GET['id']) : 0;

if ($id <= 0) {
    die("Identifiant patient invalide");
}

$apiUrl = "http://127.0.0.1:8080/gestionmed/api/patient/fiche?id=" . $id;

$response = file_get_contents($apiUrl);

if ($response === false) {
    die("Impossible de contacter l'API");
}

$patient = json_decode($response, true);

if (!$patient) {
    die("Patient introuvable");
}

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Fiche patient</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            padding: 30px;
        }

        .fiche {
            max-width: 600px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #1769aa;
            text-align: center;
        }

        .info {
            padding: 12px;
            border-bottom: 1px solid #eee;
        }

        .label {
            font-weight: bold;
            color: #555;
        }
    </style>
</head>

<body>

    <div class="fiche">

        <h2>Fiche du patient</h2>

        <div class="info">
            <span class="label">Identifiant :</span>
            <?= htmlspecialchars($patient['id']) ?>
        </div>

        <div class="info">
            <span class="label">Nom :</span>
            <?= htmlspecialchars($patient['nom']) ?>
        </div>

        <div class="info">
            <span class="label">Prénom :</span>
            <?= htmlspecialchars($patient['prenom']) ?>
        </div>

        <div class="info">
            <span class="label">Date de naissance :</span>
            <?= htmlspecialchars($patient['dateNaissance']) ?>
        </div>

        <div class="info">
            <span class="label">Genre :</span>
            <?= htmlspecialchars($patient['genre']) ?>
        </div>

        <div class="info">
            <span class="label">Numéro d'identification :</span>
            <?= htmlspecialchars($patient['numeroIdentification']) ?>
        </div>

        <div class="info">
            <span class="label">Téléphone :</span>
            <?= htmlspecialchars($patient['telephone']) ?>
        </div>

        <div class="info">
            <span class="label">Adresse :</span>
            <?= htmlspecialchars($patient['adresse'] ?? '') ?>
        </div>

        <div class="info">
            <span class="label">Ville :</span>
            <?= htmlspecialchars($patient['ville'] ?? '') ?>
        </div>

    </div>

</body>

</html>

<body>

</body>

</html>