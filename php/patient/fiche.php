<?php

$id = isset($_GET['id']) ? intval($_GET['id']) : 0;
$error = null;
$patient = null;

if ($id <= 0) {
    $error = "Identifiant patient invalide.";
} else {
    $apiUrl = "http://127.0.0.1:8080/gestionmed/api/patient/fiche?id=" . $id;
    $response = @file_get_contents($apiUrl);

    if ($response === false) {
        $error = "Impossible de contacter l'API GestionMed.";
    } else {
        $patient = json_decode($response, true);
        if (!$patient) {
            $error = "Patient introuvable.";
        }
    }
}

?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche patient — GestionMed</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-50 text-slate-900 antialiased min-h-screen flex flex-col">

    <!-- Top Bar -->
    <header class="h-16 bg-white border-b border-slate-200 px-4 sm:px-6 flex items-center justify-between">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-teal-600 text-white flex items-center justify-center shrink-0">
                <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
                </svg>
            </div>
            <div>
                <span class="font-semibold text-slate-900 tracking-tight block leading-none">GestionMed</span>
                <span class="text-xs text-slate-500">Espace Santé</span>
            </div>
        </div>
        <span class="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full text-xs font-medium bg-teal-50 text-teal-700 border border-teal-200">
            <svg class="w-3.5 h-3.5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                <path stroke-linecap="round" stroke-linejoin="round" d="M15 9h3.75M15 12h3.75M15 15h3.75M4.5 19.5h15a2.25 2.25 0 002.25-2.25V6.75A2.25 2.25 0 0019.5 4.5h-15a2.25 2.25 0 00-2.25 2.25v10.5A2.25 2.25 0 004.5 19.5zm6-10.125a1.875 1.875 0 11-3.75 0 1.875 1.875 0 013.75 0zm1.294 6.336a6.721 6.721 0 01-3.17.789 6.721 6.721 0 01-3.168-.789 3.376 3.376 0 016.338 0z" />
            </svg>
            Fiche patient
        </span>
    </header>

    <!-- Main Content -->
    <main class="flex-1 p-4 sm:p-6 flex items-start justify-center">
        <div class="w-full max-w-2xl mt-2 sm:mt-4">

            <?php if ($error !== null): ?>
                <div class="bg-white rounded-xl border border-slate-200 p-8 text-center">
                    <div class="w-11 h-11 rounded-full bg-red-50 text-red-600 flex items-center justify-center mx-auto mb-3">
                        <svg class="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m9-.75a9 9 0 11-18 0 9 9 0 0118 0zm-9 3.75h.008v.008H12v-.008z" />
                        </svg>
                    </div>
                    <h1 class="text-base font-semibold text-slate-900">Accès impossible</h1>
                    <p class="text-sm text-slate-500 mt-1"><?= htmlspecialchars($error) ?></p>
                </div>
            <?php else: ?>
                <div class="bg-white rounded-xl border border-slate-200 p-6">
                    <div class="flex flex-wrap items-center justify-between gap-3 pb-4 border-b border-slate-200">
                        <div>
                            <h1 class="text-lg font-semibold text-slate-900">
                                <?= htmlspecialchars(($patient['nom'] ?? '') . ' ' . ($patient['prenom'] ?? '')) ?>
                            </h1>
                            <p class="text-xs font-mono text-slate-500 mt-0.5">
                                N° <?= htmlspecialchars($patient['numeroIdentification'] ?? '') ?>
                            </p>
                        </div>
                        <?php if (!empty($patient['groupeSanguin'])): ?>
                            <span class="inline-flex items-center px-2.5 py-1 rounded-md text-xs font-semibold bg-teal-50 text-teal-700 border border-teal-200">
                                Groupe : <?= htmlspecialchars($patient['groupeSanguin']) ?>
                            </span>
                        <?php endif; ?>
                    </div>

                    <dl class="grid grid-cols-1 sm:grid-cols-2 gap-x-6 gap-y-4 mt-5 text-sm">
                        <div class="min-w-0">
                            <dt class="text-xs font-medium text-slate-500">Identifiant</dt>
                            <dd class="mt-1 text-slate-900 font-medium">#<?= htmlspecialchars($patient['id'] ?? '') ?></dd>
                        </div>
                        <div class="min-w-0">
                            <dt class="text-xs font-medium text-slate-500">Numéro d'identification</dt>
                            <dd class="mt-1 text-slate-900 font-mono text-xs break-all"><?= htmlspecialchars($patient['numeroIdentification'] ?? '—') ?></dd>
                        </div>
                        <div class="min-w-0">
                            <dt class="text-xs font-medium text-slate-500">Date de naissance</dt>
                            <dd class="mt-1 text-slate-900"><?= htmlspecialchars($patient['dateNaissance'] ?? '—') ?></dd>
                        </div>
                        <div class="min-w-0">
                            <dt class="text-xs font-medium text-slate-500">Genre</dt>
                            <dd class="mt-1 text-slate-900"><?= htmlspecialchars($patient['genre'] ?? '—') ?></dd>
                        </div>
                        <div class="min-w-0">
                            <dt class="text-xs font-medium text-slate-500">Téléphone</dt>
                            <dd class="mt-1 text-slate-900 break-words"><?= htmlspecialchars($patient['telephone'] ?? '—') ?></dd>
                        </div>
                        <div class="min-w-0">
                            <dt class="text-xs font-medium text-slate-500">Ville</dt>
                            <dd class="mt-1 text-slate-900 break-words"><?= !empty($patient['ville']) ? htmlspecialchars($patient['ville']) : '—' ?></dd>
                        </div>
                        <div class="sm:col-span-2 min-w-0">
                            <dt class="text-xs font-medium text-slate-500">Adresse</dt>
                            <dd class="mt-1 text-slate-900 break-words">
                                <?= !empty($patient['adresse']) ? htmlspecialchars($patient['adresse']) : '—' ?>
                                <?php if (!empty($patient['codePostal'])): ?>
                                    <span class="text-slate-500">(<?= htmlspecialchars($patient['codePostal']) ?>)</span>
                                <?php endif; ?>
                            </dd>
                        </div>
                    </dl>
                </div>
            <?php endif; ?>

            <p class="text-center text-xs text-slate-400 mt-6">GestionMed — Fiche patient</p>
        </div>
    </main>

</body>

</html>
