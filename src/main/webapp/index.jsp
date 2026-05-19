<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.gestion.model.Employe" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Employés</title>
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            border-bottom: 3px solid #4CAF50;
            padding-bottom: 10px;
        }
        h2 {
            color: #555;
            margin-top: 30px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: inline-block;
            width: 100px;
            font-weight: bold;
        }
        input, select {
            padding: 8px;
            width: 250px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-left: 100px;
        }
        button:hover {
            background-color: #45a049;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        .error {
            color: red;
            margin: 10px 0;
            padding: 10px;
            background-color: #ffe0e0;
            border-radius: 4px;
        }
        .info {
            background-color: #e0f7e0;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📋 Gestion des Employés</h1>

        <div class="info">
            ℹ️ Les données sont stockées en mémoire (pas de base de données)
        </div>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null && !error.isEmpty()) {
        %>
            <div class="error">⚠️ <%= error %></div>
        <%
            }
        %>

        <h2>➕ Ajouter un employé</h2>
        <!-- URL FIXE : /jee/employes ou /employes selon votre contexte -->
        <form action="employes" method="post">
            <div class="form-group">
                <label>Nom :</label>
                <input type="text" name="nom" required placeholder="Dupont">
            </div>
            <div class="form-group">
                <label>Prénom :</label>
                <input type="text" name="prenom" placeholder="Jean">
            </div>
            <div class="form-group">
                <label>Email :</label>
                <input type="email" name="email" placeholder="jean@email.com">
            </div>
            <div class="form-group">
                <label>Service :</label>
                <select name="service">
                    <option value="IT">IT</option>
                    <option value="RH">RH</option>
                    <option value="Marketing">Marketing</option>
                    <option value="Finance">Finance</option>
                    <option value="Commercial">Commercial</option>
                </select>
            </div>
            <div class="form-group">
                <label>Salaire :</label>
                <input type="number" step="0.01" name="salaire" required placeholder="35000">
            </div>
            <button type="submit">✅ Ajouter</button>
        </form>

        <h2>📊 Liste des employés</h2>

        <%
            List<Employe> employes = (List<Employe>) request.getAttribute("employes");
            if (employes == null || employes.isEmpty()) {
        %>
            <p>Aucun employé enregistré.</p>
        <%
            } else {
        %>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Email</th>
                        <th>Service</th>
                        <th>Salaire (€)</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Employe emp : employes) {
                    %>
                        <tr>
                            <td><%= emp.getId() %></td>
                            <td><%= emp.getNom() != null ? emp.getNom() : "" %></td>
                            <td><%= emp.getPrenom() != null ? emp.getPrenom() : "" %></td>
                            <td><%= emp.getEmail() != null ? emp.getEmail() : "" %></td>
                            <td><%= emp.getService() != null ? emp.getService() : "" %></td>
                            <td><%= emp.getSalaire() != null ? emp.getSalaire() : "" %></td>
                        </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
            <p><strong>Total :</strong> <%= employes.size() %> employé(s)</p>
        <%
            }
        %>
    </div>
</body>
</html>