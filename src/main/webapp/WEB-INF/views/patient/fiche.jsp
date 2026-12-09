<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="gestionmed.entity.Patient" %>
<%
    Patient patient = (Patient) request.getAttribute("patient");
    String activePage = "patients";
    String pageTitle = "Fiche du patient";
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <%@ include file="../layout/head.jspf" %>
    <title>Fiche du patient — GestionMed</title>
</head>
<body class="bg-slate-50 text-slate-900 antialiased">

    <div class="min-h-screen flex">
        <%@ include file="../layout/sidebar.jspf" %>

        <div class="flex-1 flex flex-col min-w-0">
            <%@ include file="../layout/header.jspf" %>

            <main class="flex-1 p-4 sm:p-6 max-w-6xl w-full mx-auto space-y-5">

                <div class="flex flex-wrap items-center justify-between gap-3">
                    <a href="<%= request.getContextPath() %>/patient"
                       class="inline-flex items-center gap-1.5 text-sm font-medium text-slate-600 hover:text-slate-900 transition">
                        <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M10.5 19.5L3 12m0 0l7.5-7.5M3 12h18" />
                        </svg>
                        <span>Retour à la liste</span>
                    </a>

                    <% if (patient != null) { %>
                        <a href="<%= request.getContextPath() %>/patient/modifier?id=<%= patient.getId() %>"
                           class="inline-flex items-center gap-2 px-4 py-2 rounded-lg bg-teal-600 hover:bg-teal-700 text-white text-sm font-medium transition shadow-xs">
                            <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M16.862 4.487l1.687-1.688a1.875 1.875 0 112.652 2.652L10.582 16.07a4.5 4.5 0 01-1.897 1.13L6 18l.8-2.685a4.5 4.5 0 011.13-1.897l8.932-8.931z" />
                            </svg>
                            <span>Modifier le patient</span>
                        </a>
                    <% } %>
                </div>

                <% if (patient != null) { %>
                    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                        <!-- Patient Details -->
                        <div class="lg:col-span-2 bg-white rounded-xl border border-slate-200 p-6">
                            <div class="flex flex-wrap items-center justify-between gap-3 pb-4 border-b border-slate-200">
                                <div>
                                    <h2 class="text-lg font-semibold text-slate-900">
                                        <%= patient.getNom() %> <%= patient.getPrenom() %>
                                    </h2>
                                    <p class="text-xs font-mono text-slate-500 mt-0.5">
                                        N° <%= patient.getNumeroIdentification() != null ? patient.getNumeroIdentification() : "" %>
                                    </p>
                                </div>
                                <% if (patient.getGroupeSanguin() != null) { %>
                                    <span class="inline-flex items-center px-2.5 py-1 rounded-md text-xs font-semibold bg-teal-50 text-teal-700 border border-teal-200">
                                        Groupe : <%= patient.getGroupeSanguin() %>
                                    </span>
                                <% } %>
                            </div>

                            <dl class="grid grid-cols-1 sm:grid-cols-2 gap-x-6 gap-y-4 mt-5 text-sm">
                                <div>
                                    <dt class="text-xs font-medium text-slate-500">ID Dossier</dt>
                                    <dd class="mt-1 text-slate-900 font-medium">#<%= patient.getId() %></dd>
                                </div>
                                <div>
                                    <dt class="text-xs font-medium text-slate-500">Date de naissance</dt>
                                    <dd class="mt-1 text-slate-900"><%= patient.getDateNaissance() %></dd>
                                </div>
                                <div>
                                    <dt class="text-xs font-medium text-slate-500">Genre</dt>
                                    <dd class="mt-1 text-slate-900"><%= patient.getGenre() %></dd>
                                </div>
                                <div>
                                    <dt class="text-xs font-medium text-slate-500">Téléphone</dt>
                                    <dd class="mt-1 text-slate-900"><%= patient.getTelephone() %></dd>
                                </div>
                                <div>
                                    <dt class="text-xs font-medium text-slate-500">Email</dt>
                                    <dd class="mt-1 text-slate-900 break-words"><%= patient.getUser() != null ? patient.getUser().getEmail() : "—" %></dd>
                                </div>
                                <div>
                                    <dt class="text-xs font-medium text-slate-500">Adresse</dt>
                                    <dd class="mt-1 text-slate-900 break-words"><%= patient.getAdresse() != null && !patient.getAdresse().isEmpty() ? patient.getAdresse() : "—" %></dd>
                                </div>
                                <div>
                                    <dt class="text-xs font-medium text-slate-500">Code postal</dt>
                                    <dd class="mt-1 text-slate-900"><%= patient.getCodePostal() != null && !patient.getCodePostal().isEmpty() ? patient.getCodePostal() : "—" %></dd>
                                </div>
                                <div>
                                    <dt class="text-xs font-medium text-slate-500">Ville</dt>
                                    <dd class="mt-1 text-slate-900"><%= patient.getVille() != null && !patient.getVille().isEmpty() ? patient.getVille() : "—" %></dd>
                                </div>
                                <div>
                                    <dt class="text-xs font-medium text-slate-500">Date de création</dt>
                                    <dd class="mt-1 text-slate-600 text-xs"><%= patient.getCreatedAt() %></dd>
                                </div>
                                <div>
                                    <dt class="text-xs font-medium text-slate-500">Dernière modification</dt>
                                    <dd class="mt-1 text-slate-600 text-xs"><%= patient.getUpdatedAt() %></dd>
                                </div>
                            </dl>
                        </div>

                        <!-- QR Code Card -->
                        <div class="bg-white rounded-xl border border-slate-200 p-6 flex flex-col items-center text-center justify-center">
                            <div class="w-9 h-9 rounded-lg bg-slate-100 text-slate-700 flex items-center justify-center mb-3">
                                <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M3.75 4.875c0-.621.504-1.125 1.125-1.125h4.5c.621 0 1.125.504 1.125 1.125v4.5c0 .621-.504 1.125-1.125 1.125h-4.5A1.125 1.125 0 013.75 9.375v-4.5zM3.75 14.625c0-.621.504-1.125 1.125-1.125h4.5c.621 0 1.125.504 1.125 1.125v4.5c0 .621-.504 1.125-1.125 1.125h-4.5a1.125 1.125 0 01-1.125-1.125v-4.5zM13.5 4.875c0-.621.504-1.125 1.125-1.125h4.5c.621 0 1.125.504 1.125 1.125v4.5c0 .621-.504 1.125-1.125 1.125h-4.5A1.125 1.125 0 0113.5 9.375v-4.5z" />
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M6.75 6.75h.75v.75h-.75v-.75zM6.75 16.5h.75v.75h-.75v-.75zM16.5 6.75h.75v.75h-.75v-.75zM13.5 13.5h.75v.75h-.75v-.75zM13.5 19.5h.75v.75h-.75v-.75zM19.5 13.5h.75v.75h-.75v-.75zM19.5 19.5h.75v.75h-.75v-.75zM16.5 16.5h.75v.75h-.75v-.75z" />
                                </svg>
                            </div>
                            <h3 class="text-sm font-semibold text-slate-900">QR Code du patient</h3>
                            <p class="text-xs text-slate-500 mt-1 mb-4">Identifiant rapide du dossier</p>

                            <div class="p-3 rounded-xl border border-slate-200 bg-slate-50">
                                <img src="http://www.cdn.mg/patient/<%= patient.getId() %>/qrcode/<%= patient.getId() %>_qrcode.jpeg"
                                     alt="QR Code du patient"
                                     class="w-44 h-44 object-contain rounded-lg bg-white">
                            </div>

                            <p class="mt-4 text-xs font-mono text-slate-600 bg-slate-100 px-3 py-1 rounded-md border border-slate-200">
                                <%= patient.getNumeroIdentification() %>
                            </p>
                        </div>
                    </div>
                <% } else { %>
                    <div class="bg-white rounded-xl border border-slate-200 p-8 text-center">
                        <p class="text-sm font-medium text-slate-700">Patient introuvable.</p>
                        <a href="<%= request.getContextPath() %>/patient"
                           class="inline-flex items-center gap-1.5 mt-3 text-sm font-medium text-teal-600 hover:text-teal-700">
                            Retour à la liste
                        </a>
                    </div>
                <% } %>

            </main>
        </div>
    </div>

    <%@ include file="../layout/scripts.jspf" %>
</body>
</html>
