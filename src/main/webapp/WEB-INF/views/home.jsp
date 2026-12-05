<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    String activePage = "home";
    String pageTitle = "Tableau de bord";
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <%@ include file="layout/head.jspf" %>
    <title>Tableau de bord — GestionMed</title>
</head>
<body class="bg-slate-50 text-slate-900 antialiased">

    <div class="min-h-screen flex">
        <%@ include file="layout/sidebar.jspf" %>

        <div class="flex-1 flex flex-col min-w-0">
            <%@ include file="layout/header.jspf" %>

            <main class="flex-1 p-4 sm:p-6 max-w-7xl w-full mx-auto space-y-6">
                <!-- Welcome Banner -->
                <div class="bg-white rounded-xl border border-slate-200 p-6">
                    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                        <div class="min-w-0">
                            <h2 class="text-lg font-semibold text-slate-900 break-words">Bienvenue, <%= user != null ? user : "Utilisateur" %></h2>
                            <p class="text-sm text-slate-500 mt-1">
                                Vous êtes connecté en tant que <span class="font-medium text-slate-700"><%= role != null ? role : "MEMBRE" %></span>. Accédez rapidement aux modules de gestion.
                            </p>
                        </div>
                        <a href="<%= request.getContextPath() %>/patient/nouveau"
                           class="inline-flex items-center justify-center gap-2 px-4 py-2 rounded-lg bg-teal-600 hover:bg-teal-700 text-white text-sm font-medium transition shadow-xs shrink-0">
                            <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
                            </svg>
                            <span>Nouveau patient</span>
                        </a>
                    </div>
                </div>

                <!-- Quick Access Cards -->
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                    <a href="<%= request.getContextPath() %>/patient"
                       class="group bg-white rounded-xl border border-slate-200 p-5 hover:border-teal-600/40 hover:shadow-xs transition flex items-start gap-4">
                        <div class="p-2.5 rounded-lg bg-teal-50 text-teal-700 shrink-0">
                            <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M15 19.128a9.38 9.38 0 002.625.372 9.337 9.337 0 004.121-.952 4.125 4.125 0 00-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 018.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0111.964-3.07M12 6.375a3.375 3.375 0 11-6.75 0 3.375 3.375 0 016.75 0zm8.25 2.25a2.625 2.625 0 11-5.25 0 2.625 2.625 0 015.25 0z" />
                            </svg>
                        </div>
                        <div class="min-w-0">
                            <h3 class="text-sm font-semibold text-slate-900 group-hover:text-teal-700 transition">Gestion des patients</h3>
                            <p class="text-xs text-slate-500 mt-1">Consulter la liste complète, modifier les dossiers et voir les QR codes.</p>
                        </div>
                    </a>

                    <a href="<%= request.getContextPath() %>/patient/nouveau"
                       class="group bg-white rounded-xl border border-slate-200 p-5 hover:border-teal-600/40 hover:shadow-xs transition flex items-start gap-4">
                        <div class="p-2.5 rounded-lg bg-slate-100 text-slate-700 shrink-0">
                            <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M19 7.5v3m0 0v3m0-3h3m-3 0h-3m-2.25-4.125a3.375 3.375 0 11-6.75 0 3.375 3.375 0 016.75 0zM4 19.235v-.11a6.375 6.375 0 0112.75 0v.109A12.318 12.318 0 0110.374 21c-2.331 0-4.512-.645-6.374-1.766z" />
                            </svg>
                        </div>
                        <div class="min-w-0">
                            <h3 class="text-sm font-semibold text-slate-900 group-hover:text-teal-700 transition">Enregistrer un patient</h3>
                            <p class="text-xs text-slate-500 mt-1">Créer un nouveau dossier patient et générer automatiquement son QR code.</p>
                        </div>
                    </a>
                </div>
            </main>
        </div>
    </div>

    <%@ include file="layout/scripts.jspf" %>
</body>
</html>
