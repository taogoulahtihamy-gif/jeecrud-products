<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter un produit</title>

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
            background: #ffffff;
            padding: 35px;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
        }

        h1 {
            margin-bottom: 8px;
            color: #111827;
        }

        .subtitle {
            color: #6b7280;
            margin-bottom: 25px;
        }

        .info {
            background: #dcfce7;
            color: #166534;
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
            background: #2563eb;
            color: white;
            border: none;
            padding: 13px 20px;
            border-radius: 10px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn:hover {
            background: #1d4ed8;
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

    <h1>Ajouter un produit</h1>
    <p class="subtitle">Remplissez le formulaire pour ajouter un nouveau produit.</p>

    <div class="info">
        ✅ Préparez les informations du produit, puis cliquez sur “Ajouter”.
    </div>

    <form action="products?action=insert" method="post">

        <label>Nom du produit <span class="required">*</span></label>
        <input type="text" name="name" placeholder="Ex : Riz, Pain, Ordinateur..." required>

        <label>Prix <span class="required">*</span></label>
        <input type="number" step="0.01" name="price" placeholder="Ex : 2500" required>

        <label>Quantité <span class="required">*</span></label>
        <input type="number" name="quantity" placeholder="Ex : 10" required>

        <label>Type <span class="required">*</span></label>
        <select name="type" required>
            <option value="Alimentaire">Alimentaire</option>
            <option value="Informatique">Informatique</option>
            <option value="Vestimentaire">Vestimentaire</option>
            <option value="Autre">Autre</option>
        </select>

        <button type="submit" class="btn">+ Ajouter le produit</button>
    </form>

    <a class="back" href="products">← Retour à la liste des produits</a>

</div>

</body>
</html>