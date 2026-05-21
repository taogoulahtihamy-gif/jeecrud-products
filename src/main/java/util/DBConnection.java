package util;

import java.sql.Connection;
import java.sql.DriverManager;

/*
 * Classe DBConnection
 * -------------------
 * Cette classe permet de gérer la connexion
 * entre Java et MySQL.
 */
public class DBConnection {

    /*
     * URL de connexion MySQL
     *
     * localhost :
     * signifie que MySQL est installé sur ton ordinateur.
     *
     * 3306 :
     * port par défaut de MySQL.
     *
     * jee_crud_products :
     * nom de la base de données.
     */
    private static final String URL =
            "jdbc:mysql://localhost:3306/jee_crud_products";

    /*
     * Nom utilisateur MySQL.
     * Généralement root avec XAMPP.
     */
    private static final String USER = "root";

    /*
     * Mot de passe MySQL.
     * Si aucun mot de passe :
     * laisser vide.
     */
    private static final String PASSWORD = "";

    /*
     * Méthode getConnection()
     * -----------------------
     * Retourne une connexion active à la base de données.
     */
    public static Connection getConnection() {

        /*
         * Connection représente la connexion SQL.
         */
        Connection connection = null;

        try {

            /*
             * Chargement du driver MySQL.
             *
             * Cette ligne permet à Java
             * de comprendre qu'on utilise MySQL.
             */
            Class.forName("com.mysql.cj.jdbc.Driver");

            /*
             * Création de la connexion.
             */
            connection = DriverManager.getConnection(
                    URL,
                    USER,
                    PASSWORD
            );

            System.out.println("Connexion MySQL réussie.");

        } catch (Exception e) {

            /*
             * Affiche l'erreur complète
             * si la connexion échoue.
             */
            e.printStackTrace();
        }

        return connection;
    }
}