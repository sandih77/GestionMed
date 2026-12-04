<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="gestionmed.entity.Patient" %>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche du patient</title>
</head>

<body>

<%
    Patient patient = (Patient) request.getAttribute("patient");
%>

    <h1>Fiche du patient</h1>

    <% if (patient != null) { %>

        <h2>Informations personnelles</h2>

        <table border="1" cellpadding="10" cellspacing="0">

            <tr>
                <th>ID</th>
                <td><%= patient.getId() %></td>
            </tr>

            <tr>
                <th>Numéro d'identification</th>
                <td><%= patient.getNumeroIdentification() != null
                    ? patient.getNumeroIdentification() : "" %></td>
            </tr>

            <tr>
                <th>Nom</th>
                <td><%= patient.getNom() %></td>
            </tr>

            <tr>
                <th>Prénom</th>
                <td><%= patient.getPrenom() %></td>
            </tr>

            <tr>
                <th>Date de naissance</th>
                <td><%= patient.getDateNaissance() %></td>
            </tr>

            <tr>
                <th>Genre</th>
                <td><%= patient.getGenre() %></td>
            </tr>

            <tr>
                <th>Téléphone</th>
                <td><%= patient.getTelephone() %></td>
            </tr>

            <tr>
                <th>Email</th>
                <td><%= patient.getUser() != null
                    ? patient.getUser().getEmail() : "" %></td>
            </tr>

            <tr>
                <th>Adresse</th>
                <td><%= patient.getAdresse() != null
                    ? patient.getAdresse() : "" %></td>
            </tr>

            <tr>
                <th>Code postal</th>
                <td><%= patient.getCodePostal() != null
                    ? patient.getCodePostal() : "" %></td>
            </tr>

            <tr>
                <th>Ville</th>
                <td><%= patient.getVille() != null
                    ? patient.getVille() : "" %></td>
            </tr>

            <tr>
                <th>Groupe sanguin</th>
                <td><%= patient.getGroupeSanguin() != null
                    ? patient.getGroupeSanguin() : "" %></td>
            </tr>

            <tr>
                <th>Date de création</th>
                <td><%= patient.getCreatedAt() %></td>
            </tr>

            <tr>
                <th>Dernière modification</th>
                <td><%= patient.getUpdatedAt() %></td>
            </tr>

        </table>

        <h2>QR Code du patient</h2>

        <p>
            <img
                src="http://www.cdn.mg/patient/<%= patient.getId() %>/qrcode/<%= patient.getId() %>_qrcode.jpeg"
                alt="QR Code du patient"
                width="200"
                height="200">
        </p>

        <p>
            Numéro : <%= patient.getNumeroIdentification() %>
        </p>

        <br>

        <a href="<%= request.getContextPath() %>/patient/modifier?id=<%= patient.getId() %>">
            Modifier le patient
        </a>

        <br><br>

        <a href="<%= request.getContextPath() %>/patient">
            Retour à la liste
        </a>

    <% } else { %>

        <p>Patient introuvable.</p>

        <a href="<%= request.getContextPath() %>/patient">
            Retour à la liste
        </a>

    <% } %>

</body>
</html>
