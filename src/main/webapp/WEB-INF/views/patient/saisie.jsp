
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="gestionmed.entity.Patient" %>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saisie patient</title>
</head>

<body>

<%
    Patient patient = (Patient) request.getAttribute("patient");

    boolean modification = patient != null;

    String action = modification
        ? request.getContextPath() + "/patient/update"
        : request.getContextPath() + "/patient/register";
%>

    <h1>
        <%= modification ? "Modifier un patient" : "Nouveau patient" %>
    </h1>

    <% if (request.getAttribute("error") != null) { %>
        <p style="color: red;">
            <%= request.getAttribute("error") %>
        </p>
    <% } %>

    <form action="<%= action %>" method="POST">
        <% if (modification) { %>
            <input type="hidden" name="id" value="<%= patient.getId() %>">
        <% } %>

        <div>
            <label>Nom :</label>
            <input type="text"
                   name="nom"
                   value="${patientForm.nom}"
                   required>
        </div>

        <br>

        <div>
            <label>Prénom :</label>
            <input type="text"
                   name="prenom"
                   value="${patientForm.prenom}"
                   required>
        </div>

        <br>

        <div>
            <label>Date de naissance :</label>
            <input type="date"
                   name="dateNaissance"
                   value="${patientForm.dateNaissance}"
                   required>
        </div>

        <br>

        <div>
            <label>Genre :</label>

            <select name="genre" required>
                <option value="">-- Choisir le genre --</option>

                <option value="M"
                    ${patientForm.genre == 'M' ? 'selected' : ''}>
                    Homme
                </option>

                <option value="F"
                    ${patientForm.genre == 'F' ? 'selected' : ''}>
                    Femme
                </option>

                <option value="Autre" ${patientForm.genre == 'Autre' ? 'selected' : ''}>
                    Autre
                </option>
            </select>
        </div>

        <br>

        <div>
            <label>Téléphone :</label>
            <input type="text"
                   name="telephone"
                   value="${patientForm.telephone}"
                   required>
        </div>

        <br>

        <div>
            <label>Email :</label>
            <input type="email"
                   name="email"
                   value="${patientForm.email}"
                   <%= modification ? "readonly" : "" %>
                   required>
        </div>

        <br>

        <% if (!modification) { %>

            <div>
                <label>Mot de passe :</label>
                <input type="password"
                       name="password"
                       required>
            </div>

            <br>

        <% } %>

        <div>
            <label>Adresse :</label>
            <input type="text"
                   name="adresse"
                   value="${patientForm.adresse}">
        </div>

        <br>

        <div>
            <label>Code postal :</label>
            <input type="text"
                   name="codePostal"
                   value="${patientForm.codePostal}">
        </div>

        <br>

        <div>
            <label>Ville :</label>
            <input type="text"
                   name="ville"
                   value="${patientForm.ville}">
        </div>

        <br>

        <div>
            <label>Groupe sanguin :</label>

            <select name="groupeSanguin">

                <option value="">-- Choisir le groupe sanguin --</option>

                <option value="A_POSITIF"
                    ${patientForm.groupeSanguin == 'A_POSITIF' ? 'selected' : ''}>
                    A+
                </option>

                <option value="A_NEGATIF"
                    ${patientForm.groupeSanguin == 'A_NEGATIF' ? 'selected' : ''}>
                    A-
                </option>

                <option value="B_POSITIF"
                    ${patientForm.groupeSanguin == 'B_POSITIF' ? 'selected' : ''}>
                    B+
                </option>

                <option value="B_NEGATIF"
                    ${patientForm.groupeSanguin == 'B_NEGATIF' ? 'selected' : ''}>
                    B-
                </option>

                <option value="AB_POSITIF"
                    ${patientForm.groupeSanguin == 'AB_POSITIF' ? 'selected' : ''}>
                    AB+
                </option>

                <option value="AB_NEGATIF"
                    ${patientForm.groupeSanguin == 'AB_NEGATIF' ? 'selected' : ''}>
                    AB-
                </option>

                <option value="O_POSITIF"
                    ${patientForm.groupeSanguin == 'O_POSITIF' ? 'selected' : ''}>
                    O+
                </option>

                <option value="O_NEGATIF"
                    ${patientForm.groupeSanguin == 'O_NEGATIF' ? 'selected' : ''}>
                    O-
                </option>

            </select>
        </div>

        <br>

        <button type="submit">
            <%= modification
                ? "Enregistrer les modifications"
                : "Créer le patient" %>
        </button>

        <a href="<%= request.getContextPath() %>/patient">
            Annuler
        </a>

    </form>

</body>
</html>
