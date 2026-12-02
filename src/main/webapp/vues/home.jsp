
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des stages</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 30px;
        }

        h2 {
            color: #263445;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 2px 8px #ddd;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        th {
            background: #263445;
            color: white;
        }

        tr:hover {
            background: #f8fafc;
        }

        .btn {
            background: #2563eb;
            color: white;
            padding: 9px 16px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            cursor: pointer;
        }

        .btn:hover {
            background: #1d4ed8;
        }
    </style>
</head>

<body>

<h2>Liste des stages disponibles</h2>

<table>
    <thead>
    <tr>
        <th>Sujet</th>
        <th>Domaine</th>
        <th>Entreprise</th>
        <th>Description</th>
        <th>Action</th>
    </tr>
    </thead>

    <tbody>
    <c:forEach var="stage" items="${stages}">
        <tr>
            <td>${stage.sujet}</td>
            <td>${stage.domaine}</td>
            <td>${stage.entreprise}</td>
            <td>${stage.description}</td>
            <td>
                <a href="${pageContext.request.contextPath}/candidatures/postuler/${stage.id}"
                   class="btn">
                    Postuler
                </a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
</html>
