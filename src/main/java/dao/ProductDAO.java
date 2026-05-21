package dao;

import model.Product;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/*
 * Classe ProductDAO
 * -----------------
 * DAO = Data Access Object
 *
 * Cette classe contient toutes les requêtes SQL
 * permettant de manipuler la table products.
 */
public class ProductDAO {

    /*
     * Connection :
     * représente la connexion avec MySQL.
     */
    private Connection connection;

    /*
     * Constructeur :
     * initialise la connexion à la base.
     */
    public ProductDAO() {
        connection = DBConnection.getConnection();
    }

    /*
     * INSERT PRODUCT
     * --------------
     * Cette méthode ajoute un produit dans MySQL.
     */
    public void insertProduct(Product product) {

        try {

            /*
             * Requête SQL INSERT.
             *
             * Les ? sont des paramètres dynamiques.
             */
            String sql =
                    "INSERT INTO products(name, price, quantity, type) VALUES (?, ?, ?, ?)";

            /*
             * PreparedStatement :
             * version sécurisée des requêtes SQL.
             */
            PreparedStatement ps =
                    connection.prepareStatement(sql);

            /*
             * Remplacement des ? par les vraies valeurs.
             */
            ps.setString(1, product.getName());
            ps.setDouble(2, product.getPrice());
            ps.setInt(3, product.getQuantity());
            ps.setString(4, product.getType());

            /*
             * executeUpdate()
             * exécute INSERT, UPDATE ou DELETE.
             */
            ps.executeUpdate();

            System.out.println("Produit ajouté.");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /*
     * GET ALL PRODUCTS
     * ----------------
     * Retourne tous les produits de la base.
     */
    public List<Product> getAllProducts() {

        /*
         * List :
         * stocke plusieurs produits.
         */
        List<Product> products = new ArrayList<>();

        try {

            /*
             * Requête SELECT.
             */
            String sql = "SELECT * FROM products";

            /*
             * Statement :
             * utilisé ici car il n'y a pas de paramètres.
             */
            Statement statement =
                    connection.createStatement();

            /*
             * ResultSet :
             * contient les résultats SQL.
             */
            ResultSet rs =
                    statement.executeQuery(sql);

            /*
             * Parcours des résultats ligne par ligne.
             */
            while (rs.next()) {

                Product product = new Product();

                /*
                 * Récupération des colonnes SQL.
                 */
                product.setId(rs.getLong("id"));
                product.setName(rs.getString("name"));
                product.setPrice(rs.getDouble("price"));
                product.setQuantity(rs.getInt("quantity"));
                product.setType(rs.getString("type"));

                /*
                 * Ajout dans la liste.
                 */
                products.add(product);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return products;
    }

    /*
     * GET PRODUCT BY ID
     * -----------------
     * Retourne un seul produit selon son id.
     */
    public Product getProductById(long id) {

        Product product = null;

        try {

            String sql =
                    "SELECT * FROM products WHERE id=?";

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ps.setLong(1, id);

            ResultSet rs = ps.executeQuery();

            /*
             * if au lieu de while
             * car on cherche un seul produit.
             */
            if (rs.next()) {

                product = new Product();

                product.setId(rs.getLong("id"));
                product.setName(rs.getString("name"));
                product.setPrice(rs.getDouble("price"));
                product.setQuantity(rs.getInt("quantity"));
                product.setType(rs.getString("type"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return product;
    }

    /*
     * UPDATE PRODUCT
     * --------------
     * Modifie un produit existant.
     */
    public void updateProduct(Product product) {

        try {

            String sql =
                    "UPDATE products SET name=?, price=?, quantity=?, type=? WHERE id=?";

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ps.setString(1, product.getName());
            ps.setDouble(2, product.getPrice());
            ps.setInt(3, product.getQuantity());
            ps.setString(4, product.getType());

            /*
             * WHERE id=?
             * donc il faut envoyer l'id.
             */
            ps.setLong(5, product.getId());

            ps.executeUpdate();

            System.out.println("Produit modifié.");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /*
     * DELETE PRODUCT
     * --------------
     * Supprime un produit selon son id.
     */
    public void deleteProduct(long id) {

        try {

            String sql =
                    "DELETE FROM products WHERE id=?";

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ps.setLong(1, id);

            ps.executeUpdate();

            System.out.println("Produit supprimé.");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}