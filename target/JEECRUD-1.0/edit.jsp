<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Product" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modifier Produit</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            color: #1f2937;
        }

        .container {
            width: 90%;
            max-width: 900px;
            margin: 50px auto;
            background: white;
            padding: 35px;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
        }

        h1 {
            margin-bottom: 8px;
            color: #111827;
            font-size: 34px;
        }

        .subtitle {
            color: #6b7280;
            margin-bottom: 25px;
        }

        .info {
            background: #fef3c7;
            color: #92400e;
            padding: 14px;
            border-radius: 10px;
            margin-bottom: 25px;
            font-weight: bold;
        }

        label {
            font-weight: bold;
            display: block;
            margin-bottom: 8px;
        }

        input, select {
            width: 100%;
            padding: 12px;
            border: 1px solid #d1d5db;
            border-radius: 10px;
            margin-bottom: 18px;
            font-size: 15px;
        }

        input:focus, select:focus {
            outline: none;
            border-color: #2563eb;
        }

        .btn {
            background: #f59e0b;
            color: white;
            border: none;
            padding: 13px 20px;
            border-radius: 10px;
            font-weight: bold;
            cursor: pointer;
        }

        .back {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: #2563eb;
            font-weight: bold;
        }

        .required {
            color: red;
        }
    </style>
</head>

<body>

<div class="container">

    <%
        Product product = (Product) request.getAttribute("product");
    %>

    <h1>Modifier un produit</h1>
    <p class="subtitle">Modifiez les informations du produit puis validez.</p>

    <div class="info">✏️ Vous êtes en mode modification.</div>

    <form action="products?action=update" method="post">

        <input type="hidden" name="id" value="<%= product.getId() %>">

        <label>Nom du produit <span class="required">*</span></label>
        <input type="text" name="name" value="<%= product.getName() %>" required>

        <label>Prix en FCFA <span class="required">*</span></label>
        <input type="number" step="0.01" name="price" value="<%= product.getPrice() %>" required>

        <label>Quantité <span class="required">*</span></label>
        <input type="number" name="quantity" value="<%= product.getQuantity() %>" required>

        <label>Type <span class="required">*</span></label>
        <select name="type" required>
            <option value="Alimentaire" <%= "Alimentaire".equals(product.getType()) ? "selected" : "" %>>Alimentaire</option>
            <option value="Informatique" <%= "Informatique".equals(product.getType()) ? "selected" : "" %>>Informatique</option>
            <option value="Vestimentaire" <%= "Vestimentaire".equals(product.getType()) ? "selected" : "" %>>Vestimentaire</option>
            <option value="Autre" <%= "Autre".equals(product.getType()) ? "selected" : "" %>>Autre</option>
        </select>

        <button type="submit" class="btn">Enregistrer les modifications</button>

    </form>

    <a class="back" href="products">← Retour à la liste</a>

</div>

</body>
</html>