<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="gestionmed.entity.EspaceMedicale" %>
<%
    EspaceMedicale espacemedicale = (EspaceMedicale) request.getAttribute("espacemedicale");
    boolean modification = espacemedicale != null;
    String action = modification
        ? request.getContextPath() + "/espacemedicale/update"
        : request.getContextPath() + "/espacemedicale/register";
    String activePage = modification ? "espacemedicale" : "espacemedicalenouveau";
    String pageTitle = modification ? "Modifier une espace medicale" : "Nouvelle espace medicale";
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
                    <a href="<%= request.getContextPath() %>/espacemedicale"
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
                        <input type="hidden" name="id" value="<%= espacemedicale.getId() %>">
                    <% } %>

                    <div>
                        <h2 class="text-base font-semibold text-slate-900 pb-3 border-b border-slate-200">
                            Nouvelle espace medicale
                        </h2>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 mt-4">
                            <div>
                                <label class="block text-xs font-medium text-slate-700 mb-1.5">Nom</label>
                                <input type="text" name="nom" value="${espacemedicale.nom}" required
                                       class="w-full px-3 py-2 text-sm rounded-lg border border-slate-300 bg-white focus:outline-none focus:ring-2 focus:ring-teal-500/20 focus:border-teal-600 transition">
                            </div>
                        </div>
                    </div>
                    <div class="pt-4 border-t border-slate-200 flex flex-col-reverse sm:flex-row sm:justify-end gap-2.5">
                        <a href="<%= request.getContextPath() %>/espacemedicale"
                           class="inline-flex items-center justify-center px-4 py-2 rounded-lg border border-slate-200 text-sm font-medium text-slate-700 hover:bg-slate-50 transition">
                            Annuler
                        </a>
                        <button type="submit"
                                class="inline-flex items-center justify-center gap-2 px-5 py-2 rounded-lg bg-teal-600 hover:bg-teal-700 text-white text-sm font-medium transition shadow-xs">
                            <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5" />
                            </svg>
                            <span><%= modification ? "Enregistrer les modifications" : "Créer l espace medicale" %></span>
                        </button>
                    </div>
                </form>

            </main>
        </div>
    </div>

    <%@ include file="../layout/scripts.jspf" %>
</body>
</html>
