
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes candidatures - StageManager</title>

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

        .badge {
            padding: 6px 12px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: bold;
        }

        .attente {
            background: #fff3cd;
            color: #856404;
        }

        .acceptee {
            background: #d4edda;
            color: #155724;
        }

        .refusee {
            background: #f8d7da;
            color: #721c24;
        }

        .empty {
            text-align: center;
            padding: 30px;
            color: #777;
        }
    </style>
</head>

<body>

<h2>Mes candidatures</h2>

<table>
    <thead>
    <tr>
        <th>Sujet du stage</th>
        <th>Domaine</th>
        <th>Entreprise</th>
        <th>État</th>
    </tr>
    </thead>

    <tbody>

    <c:choose>
        <c:when test="${not empty candidatures}">

            <c:forEach var="candidature" items="${candidatures}">
                <tr>
                    <td>${candidature.stage.sujet}</td>

                    <td>${candidature.stage.domaine}</td>

                    <td>${candidature.stage.entreprise}</td>

                    <td>
                        <c:choose>
                            <c:when test="${candidature.state == 'ATTENTE'}">
                                <span class="badge attente">En attente</span>
                            </c:when>

                            <c:when test="${candidature.state == 'AFFECTE'}">
                                <span class="badge acceptee">Acceptée</span>
                            </c:when>

                            <c:when test="${candidature.state == 'REFUSE'}">
                                <span class="badge refusee">Refusée</span>
                            </c:when>

                            <c:otherwise>
                                    <span class="badge attente">
                                            ${candidature.state}
                                    </span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>

        </c:when>

        <c:otherwise>
            <tr>
                <td colspan="4" class="empty">
                    Vous n'avez pas encore effectué de candidature.
                </td>
            </tr>
        </c:otherwise>
    </c:choose>

    </tbody>
</table>

</body>
</html>
