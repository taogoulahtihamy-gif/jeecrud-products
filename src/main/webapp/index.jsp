<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Product" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Produits</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 0;
            color: #1f2937;
        }

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        h1 {
            margin: 0;
            color: #111827;
            font-size: 32px;
        }

        .btn-add {
            background: #2563eb;
            color: white;
            padding: 12px 18px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: bold;
        }

        .btn-add:hover {
            background: #1d4ed8;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            padding: 14px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-weight: bold;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 12px;
            overflow: hidden;
        }

        th {
            background: #111827;
            color: white;
            padding: 14px;
            text-align: left;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #e5e7eb;
        }

        tr:hover {
            background: #f9fafb;
        }

        .actions a {
            text-decoration: none;
            padding: 7px 10px;
            border-radius: 8px;
            font-size: 14px;
            margin-right: 5px;
            display: inline-block;
        }

        .details {
            background: #e0f2fe;
            color: #0369a1;
        }

        .edit {
            background: #fef3c7;
            color: #92400e;
        }

        .delete {
            background: #fee2e2;
            color: #991b1b;
        }

        .empty {
            text-align: center;
            color: #6b7280;
            padding: 25px;
        }

        .price {
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="header">
        <h1>Gestion des Produits</h1>
        <a class="btn-add" href="products?action=new">+ Ajouter un produit</a>
    </div>

    <%
        String success = request.getParameter("success");

        if (success != null && !success.isEmpty()) {
    %>
        <div class="success" id="successMessage">
            ✅ <%= success %>
        </div>

        <script>
            setTimeout(function () {
                const message = document.getElementById("successMessage");

                if (message) {
                    message.style.display = "none";
                }
            }, 3000);
        </script>
    <%
        }
    %>

    <table>
        <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Prix</th>
            <th>Quantité</th>
            <th>Type</th>
            <th>Actions</th>
        </tr>

        <%
            List<Product> products =
                    (List<Product>) request.getAttribute("products");

            if (products != null && !products.isEmpty()) {

                for (Product product : products) {
        %>

        <tr>
            <td><%= product.getId() %></td>
            <td><%= product.getName() %></td>
            <td class="price"><%= product.getPrice() %> FCFA</td>
            <td><%= product.getQuantity() %></td>
            <td><%= product.getType() %></td>

            <td class="actions">
                <a class="details" href="products?action=details&id=<%= product.getId() %>">
                    Détail
                </a>

                <a class="edit" href="products?action=edit&id=<%= product.getId() %>">
                    Modifier
                </a>

                <a class="delete"
                   href="products?action=delete&id=<%= product.getId() %>"
                   onclick="return confirm('Voulez-vous vraiment supprimer ce produit ?');">
                    Supprimer
                </a>
            </td>
        </tr>

        <%
                }

            } else {
        %>

        <tr>
            <td colspan="6" class="empty">Aucun produit trouvé.</td>
        </tr>

        <%
            }
        %>

    </table>

</div>

</body>
</html>