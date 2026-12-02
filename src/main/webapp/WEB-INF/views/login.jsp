<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - GestionMed</title>
</head>
<body>


    <h1>GestionMed</h1>

    <% if (request.getAttribute("error") !=null) { %>
        <div style="color: red; margin-bottom: 10px;">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/login" method="POST">
        <div class="form-group">
            <label for="email">Adresse email</label>
            <input 
                type="email" 
                id="email" 
                name="email" 
                placeholder="dr.dupont@gestionmed.local" 
                required 
                autocomplete="email"
                value="admin@gmail.com"
            >
        </div>

        <div class="form-group">
            <label for="password">Mot de passe</label>
            <input 
                type="password" 
                id="password" 
                name="password" 
                placeholder="••••••••" 
                required 
                autocomplete="current-password"
                value="admin123"
            >
        </div>

        <button type="submit" class="btn-submit">Se connecter</button>
    </form>
</body>
</html>