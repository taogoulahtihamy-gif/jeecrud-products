<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Product" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Détail Produit</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            color: #1f2937;
        }

        .container {
            width: 90%;
            max-width: 850px;
            margin: 50px auto;
            background: white;
            border-radius: 18px;
            padding: 35px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
        }

        h1 {
            margin-top: 0;
            font-size: 34px;
            color: #111827;
        }

        .card {
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 14px;
            padding: 25px;
            margin-top: 25px;
        }

        .row {
            padding: 14px 0;
            border-bottom: 1px solid #e5e7eb;
        }

        .row:last-child {
            border-bottom: none;
        }

        .label {
            font-weight: bold;
            color: #6b7280;
            display: block;
            margin-bottom: 6px;
        }

        .value {
            font-size: 18px;
            color: #111827;
        }

        .price {
            color: #2563eb;
            font-weight: bold;
            font-size: 22px;
        }

        .actions {
            margin-top: 25px;
        }

        .btn {
            text-decoration: none;
            padding: 12px 18px;
            border-radius: 10px;
            font-weight: bold;
            display: inline-block;
            margin-right: 10px;
        }

        .btn-edit {
            background: #fef3c7;
            color: #92400e;
        }

        .btn-back {
            background: #e5e7eb;
            color: #111827;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Détail du produit</h1>

    <%
        Product product = (Product) request.getAttribute("product");
    %>

    <% if (product != null) { %>

        <div class="card">
            <div class="row">
                <span class="label">ID</span>
                <span class="value"><%= product.getId() %></span>
            </div>

            <div class="row">
                <span class="label">Nom</span>
                <span class="value"><%= product.getName() %></span>
            </div>

            <div class="row">
                <span class="label">Prix</span>
                <span class="value price"><%= product.getPrice() %> FCFA</span>
            </div>

            <div class="row">
                <span class="label">Quantité</span>
                <span class="value"><%= product.getQuantity() %></span>
            </div>

            <div class="row">
                <span class="label">Type</span>
                <span class="value"><%= product.getType() %></span>
            </div>
        </div>

        <div class="actions">
            <a class="btn btn-edit" href="products?action=edit&id=<%= product.getId() %>">Modifier</a>
            <a class="btn btn-back" href="products">Retour à la liste</a>
        </div>

    <% } else { %>

        <div class="card">Produit introuvable.</div>

    <% } %>

</div>

</body>
</html>