<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="gestionmed.entity.Patient" %>
<%
    Patient patient = (Patient) request.getAttribute("patient");
    boolean modification = patient != null;
    String action = modification
        ? request.getContextPath() + "/patient/update"
        : request.getContextPath() + "/patient/register";
    String activePage = modification ? "patients" : "patient-form";
    String pageTitle = modification ? "Modifier un patient" : "Nouveau patient";
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <%@ include file="../layout/head.jspf" %>
    <title><%= pageTitle %> — GestionMed</title>
</head>
<body class="bg-slate-50 text-slate-900 antialiased">

    <div class="min-h-screen flex">
        <%@ include file="../layout/sidebar.jspf" %>

        <div class="flex-1 flex flex-col min-w-0">
            <%@ include file="../layout/header.jspf" %>

            <main class="flex-1 p-4 sm:p-6 max-w-4xl w-full mx-auto space-y-5">

                <div class="flex items-center justify-between">
                    <a href="<%= request.getContextPath() %>/patient"
                       class="inline-flex items-center gap-1.5 text-sm font-medium text-slate-600 hover:text-slate-900 transition">
                        <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M10.5 19.5L3 12m0 0l7.5-7.5M3 12h18" />
                        </svg>
                        <span>Retour à la liste</span>
                    </a>
                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="flex items-start gap-2.5 p-3.5 rounded-lg bg-red-50 border border-red-200 text-red-700 text-sm">
                        <svg class="w-5 h-5 shrink-0 text-red-600 mt-0.5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m9-.75a9 9 0 11-18 0 9 9 0 0118 0zm-9 3.75h.008v.008H12v-.008z" />
                        </svg>
                        <span><%= request.getAttribute("error") %></span>
                    </div>
                <% } %>

                <form action="<%= action %>" method="POST" class="bg-white rounded-xl border border-slate-200 p-6 space-y-6">
                    <% if (modification) { %>
                        <input type="hidden" name="id" value="<%= patient.getId() %>">
                    <% } %>

                    <div>
                        <h2 class="text-base font-semibold text-slate-900 pb-3 border-b border-slate-200">
                            Identité et accès
                        </h2>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 mt-4">
                            <div>
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Nom</label>
                                <input type="text" name="nom" value="${patientForm.nom}" required
                                       class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                            </div>

                            <div>
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Prénom</label>
                                <input type="text" name="prenom" value="${patientForm.prenom}" required
                                       class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                            </div>

                            <div>
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Date de naissance</label>
                                <input type="date" name="dateNaissance" value="${patientForm.dateNaissance}" required
                                       class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                            </div>

                            <div>
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Genre</label>
                                <select name="genre" required
                                        class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                                    <option value="">-- Choisir le genre --</option>
                                    <option value="M" ${patientForm.genre == 'M' ? 'selected' : ''}>Homme</option>
                                    <option value="F" ${patientForm.genre == 'F' ? 'selected' : ''}>Femme</option>
                                    <option value="Autre" ${patientForm.genre == 'Autre' ? 'selected' : ''}>Autre</option>
                                </select>
                            </div>

                            <div>
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Email</label>
                                <input type="email" name="email" value="${patientForm.email}" <%= modification ? "readonly" : "" %> required
                                       class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 <%= modification ? "bg-slate-50 text-slate-500 cursor-not-allowed" : "bg-white" %> focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                            </div>

                            <% if (!modification) { %>
                                <div>
                                    <label class="block text-xs font-medium text-slate-700 mb-1.5">Mot de passe</label>
                                    <input type="password" name="password" required
                                           class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                                </div>
                            <% } %>
                        </div>
                    </div>

                    <div>
                        <h2 class="text-base font-semibold text-slate-900 pb-3 border-b border-slate-200">
                            Coordonnées et informations médicales
                        </h2>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 mt-4">
                            <div>
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Téléphone</label>
                                <input type="text" name="telephone" value="${patientForm.telephone}" required
                                       class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                            </div>

                            <div>
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Groupe sanguin</label>
                                <select name="groupeSanguin"
                                        class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                                    <option value="">-- Choisir le groupe sanguin --</option>
                                    <option value="A_POSITIF" ${patientForm.groupeSanguin == 'A_POSITIF' ? 'selected' : ''}>A+</option>
                                    <option value="A_NEGATIF" ${patientForm.groupeSanguin == 'A_NEGATIF' ? 'selected' : ''}>A-</option>
                                    <option value="B_POSITIF" ${patientForm.groupeSanguin == 'B_POSITIF' ? 'selected' : ''}>B+</option>
                                    <option value="B_NEGATIF" ${patientForm.groupeSanguin == 'B_NEGATIF' ? 'selected' : ''}>B-</option>
                                    <option value="AB_POSITIF" ${patientForm.groupeSanguin == 'AB_POSITIF' ? 'selected' : ''}>AB+</option>
                                    <option value="AB_NEGATIF" ${patientForm.groupeSanguin == 'AB_NEGATIF' ? 'selected' : ''}>AB-</option>
                                    <option value="O_POSITIF" ${patientForm.groupeSanguin == 'O_POSITIF' ? 'selected' : ''}>O+</option>
                                    <option value="O_NEGATIF" ${patientForm.groupeSanguin == 'O_NEGATIF' ? 'selected' : ''}>O-</option>
                                </select>
                            </div>

                            <div class="sm:col-span-2">
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Adresse</label>
                                <input type="text" name="adresse" value="${patientForm.adresse}"
                                       class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                            </div>

                            <div>
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Code postal</label>
                                <input type="text" name="codePostal" value="${patientForm.codePostal}"
                                       class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                            </div>

                            <div>
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Ville</label>
                                <input type="text" name="ville" value="${patientForm.ville}"
                                       class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                            </div>
                        </div>
                    </div>

                    <div class="pt-4 border-t border-slate-200 flex flex-col-reverse sm:flex-row sm:justify-end gap-2.5">
                        <a href="<%= request.getContextPath() %>/patient"
                           class="inline-flex items-center justify-center px-4 py-2 rounded-lg border border-slate-200 text-sm font-medium text-slate-700 hover:bg-slate-50 transition">
                            Annuler
                        </a>
                        <button type="submit"
                                class="inline-flex items-center justify-center gap-2 px-5 py-2 rounded-lg bg-teal-600 hover:bg-teal-700 text-white text-sm font-medium transition shadow-xs">
                            <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5" />
                            </svg>
                            <span><%= modification ? "Enregistrer les modifications" : "Créer le patient" %></span>
                        </button>
                    </div>
                </form>

            </main>
        </div>
    </div>

    <%@ include file="../layout/scripts.jspf" %>
</body>
</html>
