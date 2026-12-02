<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="gestionmed.entity.Patient" %>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des patients</title>
</head>

<body>

    <% if (request.getAttribute("success") != null) { %>
        <p style="color: green;">
            <%= request.getAttribute("success") %>
        </p>
    <% } %>

    <h1>Liste des patients</h1>

    <ul>
        <li>
            <a href="<%= request.getContextPath() %>/patient/nouveau">
                Nouveau patient
            </a>
        </li>
        <li>
            <a href="<%= request.getContextPath() %>/home">
                Retour à l'accueil
            </a>
        </li>
    </ul>

    <table border="1" cellpadding="10" cellspacing="0">
        <thead>
            <tr>
                <th>ID</th>
                <th>Numéro d'identification</th>
                <th>Nom</th>
                <th>Prenom</th>
                <th>Date de naissance</th>
                <th>Genre</th>
                <th>Telephone</th>
                <th>Email</th>
                <th>Adresse</th>
                <th>Code postal</th>
                <th>Ville</th>
                <th>Groupe sanguin</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>

            <%
                List<Patient> patients =
                    (List<Patient>) request.getAttribute("patients");

                if (patients != null && !patients.isEmpty()) {

                    for (Patient patient : patients) {
            %>

                <tr>
                    <td><%= patient.getId() %></td>
                    <td><%= patient.getNumeroIdentification() %></td>
                    <td><%= patient.getNom() %></td>
                    <td><%= patient.getPrenom() %></td>
                    <td><%= patient.getDateNaissance() %></td>
                    <td><%= patient.getGenre() %></td>
                    <td><%= patient.getTelephone() %></td>
                    <td><%= patient.getUser() != null ? patient.getUser().getEmail() : "" %></td>
                    <td><%= patient.getAdresse() != null ? patient.getAdresse() : "" %></td>
                    <td><%= patient.getCodePostal() != null ? patient.getCodePostal() : "" %></td>
                    <td><%= patient.getVille() != null ? patient.getVille() : "" %></td>
                    <td><%= patient.getGroupeSanguin() != null ? patient.getGroupeSanguin() : "" %></td>
                    <td>
                        <a href="<%= request.getContextPath() %>/patient/fiche?id=<%= patient.getId() %>">
                            Voir la fiche
                        </a>
                        <a href="<%= request.getContextPath() %>/patient/modifier?id=<%= patient.getId() %>">
                            Modifier
                        </a>
                        <form action="<%= request.getContextPath() %>/patient/delete"
                            method="POST"
                            style="display:inline;">

                            <input type="hidden"
                                name="id"
                                value="<%= patient.getId() %>">

                            <button type="submit"
                                    onclick="return confirm('Voulez-vous vraiment supprimer ce patient ?');">
                                Supprimer
                            </button>

                        </form>
                    </td>
                </tr>

            <%
                    }

                } else {
            %>

                <tr>
                    <td colspan="12" style="text-align: center;">
                        Aucun patient enregistre.
                    </td>
                </tr>

            <%
                }
            %>

        </tbody>
    </table>

</body>
</html>
