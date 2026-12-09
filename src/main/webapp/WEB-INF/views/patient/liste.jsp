<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="gestionmed.entity.Patient" %>
<%
    String activePage = "patients";
    String pageTitle = "Liste des patients";
    List<Patient> patients = (List<Patient>) request.getAttribute("patients");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <%@ include file="../layout/head.jspf" %>
    <title>Liste des patients — GestionMed</title>
</head>
<body class="bg-slate-50 text-slate-900 antialiased">

    <div class="min-h-screen flex">
        <%@ include file="../layout/sidebar.jspf" %>

        <div class="flex-1 flex flex-col min-w-0">
            <%@ include file="../layout/header.jspf" %>

            <main class="flex-1 p-4 sm:p-6 max-w-7xl w-full mx-auto space-y-5">

                <% if (request.getAttribute("success") != null) { %>
                    <div class="flex items-center gap-2.5 p-3.5 rounded-lg bg-emerald-50 border border-emerald-200 text-emerald-800 text-sm">
                        <svg class="w-5 h-5 shrink-0 text-emerald-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                        <span><%= request.getAttribute("success") %></span>
                    </div>
                <% } %>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="flex items-center gap-2.5 p-3.5 rounded-lg bg-red-50 border border-red-200 text-red-700 text-sm">
                        <svg class="w-5 h-5 shrink-0 text-red-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m9-.75a9 9 0 11-18 0 9 9 0 0118 0zm-9 3.75h.008v.008H12v-.008z" />
                        </svg>
                        <span><%= request.getAttribute("error") %></span>
                    </div>
                <% } %>

                <!-- Action Bar -->
                <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                    <p class="text-sm text-slate-500">
                        Consultez, modifiez et gérez les dossiers patients enregistrés.
                    </p>
                    <a href="<%= request.getContextPath() %>/patient/nouveau"
                       class="inline-flex items-center justify-center gap-2 px-4 py-2 rounded-lg bg-teal-600 hover:bg-teal-700 text-white text-sm font-medium transition shadow-xs shrink-0">
                        <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
                        </svg>
                        <span>Nouveau patient</span>
                    </a>
                </div>

                <!-- Mobile Cards (shown on < md) -->
                <div class="space-y-3 md:hidden">
                    <% if (patients != null && !patients.isEmpty()) {
                        for (Patient patient : patients) { %>
                        <div class="bg-white rounded-xl border border-slate-200 p-4 space-y-3">
                            <div class="flex items-start justify-between gap-3">
                                <div class="min-w-0">
                                    <p class="font-semibold text-slate-900 truncate"><%= patient.getNom() %> <%= patient.getPrenom() %></p>
                                    <p class="text-xs font-mono text-slate-500 mt-0.5"><%= patient.getNumeroIdentification() != null ? patient.getNumeroIdentification() : "-" %></p>
                                </div>
                                <% if (patient.getGroupeSanguin() != null) { %>
                                    <span class="inline-flex px-2 py-0.5 rounded-md text-xs font-medium bg-slate-100 text-slate-700 border border-slate-200 shrink-0">
                                        <%= patient.getGroupeSanguin() %>
                                    </span>
                                <% } %>
                            </div>

                            <div class="grid grid-cols-2 gap-2 text-xs text-slate-600 pt-2 border-t border-slate-100">
                                <div class="min-w-0">
                                    <span class="text-slate-400 block">Téléphone</span>
                                    <span class="text-slate-700 break-words"><%= patient.getTelephone() != null ? patient.getTelephone() : "—" %></span>
                                </div>
                                <div class="min-w-0">
                                    <span class="text-slate-400 block">Ville</span>
                                    <span class="text-slate-700 break-words"><%= patient.getVille() != null && !patient.getVille().isEmpty() ? patient.getVille() : "—" %></span>
                                </div>
                                <div class="col-span-2 min-w-0">
                                    <span class="text-slate-400 block">Email</span>
                                    <span class="text-slate-700 break-all"><%= patient.getUser() != null ? patient.getUser().getEmail() : "—" %></span>
                                </div>
                            </div>

                            <div class="flex items-center justify-end gap-2 pt-2 border-t border-slate-100">
                                <a href="<%= request.getContextPath() %>/patient/fiche?id=<%= patient.getId() %>"
                                   class="inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg text-xs font-medium text-teal-700 bg-teal-50 hover:bg-teal-100 transition">
                                    <svg class="w-3.5 h-3.5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                                        <path stroke-linecap="round" stroke-linejoin="round" d="M2.036 12.322a1.012 1.012 0 010-.639C3.423 7.51 7.36 4.5 12 4.5c4.638 0 8.573 3.007 9.963 7.178.07.207.07.431 0 .639C20.577 16.49 16.64 19.5 12 19.5c-4.638 0-8.573-3.007-9.963-7.178z" />
                                        <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                                    </svg>
                                    <span>Fiche</span>
                                </a>
                                <a href="<%= request.getContextPath() %>/patient/modifier?id=<%= patient.getId() %>"
                                   class="inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg text-xs font-medium text-slate-700 bg-slate-100 hover:bg-slate-200 transition">
                                    <svg class="w-3.5 h-3.5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                                        <path stroke-linecap="round" stroke-linejoin="round" d="M16.862 4.487l1.687-1.688a1.875 1.875 0 112.652 2.652L10.582 16.07a4.5 4.5 0 01-1.897 1.13L6 18l.8-2.685a4.5 4.5 0 011.13-1.897l8.932-8.931z" />
                                    </svg>
                                    <span>Modifier</span>
                                </a>
                                <form action="<%= request.getContextPath() %>/patient/delete" method="POST" class="inline">
                                    <input type="hidden" name="id" value="<%= patient.getId() %>">
                                    <button type="submit"
                                            onclick="return confirm('Voulez-vous vraiment supprimer ce patient ?');"
                                            class="inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg text-xs font-medium text-red-600 bg-red-50 hover:bg-red-100 transition">
                                        <svg class="w-3.5 h-3.5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                                            <path stroke-linecap="round" stroke-linejoin="round" d="M14.74 9l-.346 9m-4.788 0L9.26 9m9.968-3.21c.342.052.682.107 1.022.166m-1.022-.165L18.16 19.673a2.25 2.25 0 01-2.244 2.077H8.084a2.25 2.25 0 01-2.244-2.077L4.772 5.79m14.456 0a48.108 48.108 0 00-3.478-.397m-12 .562c.34-.059.68-.114 1.022-.165m0 0a48.11 48.11 0 013.478-.397m7.5 0v-.916c0-1.18-.91-2.164-2.09-2.201a51.964 51.964 0 00-3.32 0c-1.18.037-2.09 1.022-2.09 2.201v.916m7.5 0a48.667 48.667 0 00-7.5 0" />
                                        </svg>
                                        <span>Supprimer</span>
                                    </button>
                                </form>
                            </div>
                        </div>
                    <% } } else { %>
                        <div class="bg-white rounded-xl border border-slate-200 p-8 text-center text-slate-400">
                            <p class="text-sm font-medium text-slate-600">Aucun patient enregistré</p>
                            <p class="text-xs text-slate-400 mt-0.5">Commencez par créer un premier dossier patient.</p>
                        </div>
                    <% } %>
                </div>

                <!-- Table Card (shown on >= md) -->
                <div class="hidden md:block bg-white rounded-xl border border-slate-200 overflow-hidden">
                    <div class="overflow-x-auto">
                        <table class="w-full text-left border-collapse text-sm">
                            <thead>
                                <tr class="bg-slate-50 border-b border-slate-200 text-xs font-semibold uppercase tracking-wider text-slate-500">
                                    <th class="px-4 py-3 whitespace-nowrap">N° Identification</th>
                                    <th class="px-4 py-3 whitespace-nowrap">Patient</th>
                                    <th class="px-4 py-3 whitespace-nowrap">Naissance / Genre</th>
                                    <th class="px-4 py-3 whitespace-nowrap">Téléphone</th>
                                    <th class="px-4 py-3 whitespace-nowrap">Localisation</th>
                                    <th class="px-4 py-3 whitespace-nowrap">Groupe sanguin</th>
                                    <th class="px-4 py-3 text-right whitespace-nowrap">Actions</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-200">
                                <% if (patients != null && !patients.isEmpty()) {
                                    for (Patient patient : patients) { %>
                                    <tr class="hover:bg-slate-50/70 transition">
                                        <td class="px-4 py-3 font-mono text-xs text-slate-600 whitespace-nowrap">
                                            <%= patient.getNumeroIdentification() != null ? patient.getNumeroIdentification() : "-" %>
                                        </td>
                                        <td class="px-4 py-3">
                                            <div class="font-medium text-slate-900"><%= patient.getNom() %> <%= patient.getPrenom() %></div>
                                            <div class="text-xs text-slate-500"><%= patient.getUser() != null ? patient.getUser().getEmail() : "" %></div>
                                        </td>
                                        <td class="px-4 py-3 whitespace-nowrap">
                                            <div class="text-slate-700"><%= patient.getDateNaissance() %></div>
                                            <div class="text-xs text-slate-500"><%= patient.getGenre() %></div>
                                        </td>
                                        <td class="px-4 py-3 text-slate-600 whitespace-nowrap">
                                            <%= patient.getTelephone() != null ? patient.getTelephone() : "" %>
                                        </td>
                                        <td class="px-4 py-3">
                                            <div class="text-slate-700"><%= patient.getVille() != null ? patient.getVille() : "" %></div>
                                            <div class="text-xs text-slate-500">
                                                <%= patient.getAdresse() != null ? patient.getAdresse() : "" %>
                                                <%= patient.getCodePostal() != null ? " " + patient.getCodePostal() : "" %>
                                            </div>
                                        </td>
                                        <td class="px-4 py-3 whitespace-nowrap">
                                            <% if (patient.getGroupeSanguin() != null) { %>
                                                <span class="inline-flex px-2 py-0.5 rounded-md text-xs font-medium bg-slate-100 text-slate-700 border border-slate-200">
                                                    <%= patient.getGroupeSanguin() %>
                                                </span>
                                            <% } else { %>
                                                <span class="text-xs text-slate-400">—</span>
                                            <% } %>
                                        </td>
                                        <td class="px-4 py-3 whitespace-nowrap">
                                            <div class="flex items-center justify-end gap-1">
                                                <a href="<%= request.getContextPath() %>/patient/fiche?id=<%= patient.getId() %>"
                                                   title="Voir la fiche"
                                                   class="p-1.5 rounded-md text-slate-500 hover:text-teal-700 hover:bg-teal-50 transition">
                                                    <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                                                        <path stroke-linecap="round" stroke-linejoin="round" d="M2.036 12.322a1.012 1.012 0 010-.639C3.423 7.51 7.36 4.5 12 4.5c4.638 0 8.573 3.007 9.963 7.178.07.207.07.431 0 .639C20.577 16.49 16.64 19.5 12 19.5c-4.638 0-8.573-3.007-9.963-7.178z" />
                                                        <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                                                    </svg>
                                                </a>
                                                <a href="<%= request.getContextPath() %>/patient/modifier?id=<%= patient.getId() %>"
                                                   title="Modifier"
                                                   class="p-1.5 rounded-md text-slate-500 hover:text-slate-900 hover:bg-slate-100 transition">
                                                    <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                                                        <path stroke-linecap="round" stroke-linejoin="round" d="M16.862 4.487l1.687-1.688a1.875 1.875 0 112.652 2.652L10.582 16.07a4.5 4.5 0 01-1.897 1.13L6 18l.8-2.685a4.5 4.5 0 011.13-1.897l8.932-8.931z" />
                                                    </svg>
                                                </a>
                                                <form action="<%= request.getContextPath() %>/patient/delete" method="POST" class="inline">
                                                    <input type="hidden" name="id" value="<%= patient.getId() %>">
                                                    <button type="submit"
                                                            title="Supprimer"
                                                            onclick="return confirm('Voulez-vous vraiment supprimer ce patient ?');"
                                                            class="p-1.5 rounded-md text-slate-500 hover:text-red-600 hover:bg-red-50 transition">
                                                        <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75">
                                                            <path stroke-linecap="round" stroke-linejoin="round" d="M14.74 9l-.346 9m-4.788 0L9.26 9m9.968-3.21c.342.052.682.107 1.022.166m-1.022-.165L18.16 19.673a2.25 2.25 0 01-2.244 2.077H8.084a2.25 2.25 0 01-2.244-2.077L4.772 5.79m14.456 0a48.108 48.108 0 00-3.478-.397m-12 .562c.34-.059.68-.114 1.022-.165m0 0a48.11 48.11 0 013.478-.397m7.5 0v-.916c0-1.18-.91-2.164-2.09-2.201a51.964 51.964 0 00-3.32 0c-1.18.037-2.09 1.022-2.09 2.201v.916m7.5 0a48.667 48.667 0 00-7.5 0" />
                                                        </svg>
                                                    </button>
                                                </form>
                                            </div>
                                        </td>
                                    </tr>
                                <% } } else { %>
                                    <tr>
                                        <td colspan="7" class="px-4 py-12 text-center">
                                            <div class="flex flex-col items-center justify-center text-slate-400">
                                                <svg class="w-8 h-8 mb-2" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
                                                    <path stroke-linecap="round" stroke-linejoin="round" d="M15 19.128a9.38 9.38 0 002.625.372 9.337 9.337 0 004.121-.952 4.125 4.125 0 00-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 018.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0111.964-3.07M12 6.375a3.375 3.375 0 11-6.75 0 3.375 3.375 0 016.75 0z" />
                                                </svg>
                                                <p class="text-sm font-medium text-slate-600">Aucun patient enregistré</p>
                                                <p class="text-xs text-slate-400 mt-0.5">Commencez par créer un premier dossier patient.</p>
                                            </div>
                                        </td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>

            </main>
        </div>
    </div>

    <%@ include file="../layout/scripts.jspf" %>
</body>
</html>
