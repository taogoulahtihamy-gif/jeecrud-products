package model;

/*
 * Classe Product
 * ----------------
 * Cette classe représente un produit.
 * Chaque objet Product correspond à une ligne dans la table products.
 */
public class Product {

    /*
     * id :
     * identifiant unique du produit.
     * Correspond au BIGINT dans MySQL.
     */
    private long id;

    /*
     * name :
     * nom du produit.
     */
    private String name;

    /*
     * price :
     * prix du produit.
     * double permet de stocker des nombres décimaux.
     */
    private double price;

    /*
     * quantity :
     * quantité disponible.
     */
    private int quantity;

    /*
     * type :
     * catégorie du produit.
     * Exemple :
     * Alimentaire
     * Informatique
     * Vestimentaire
     * Autre
     */
    private String type;

    /*
     * Constructeur vide.
     * Obligatoire dans beaucoup de cas Java/JEE.
     */
    public Product() {
    }

    /*
     * Constructeur complet avec tous les champs.
     * Utilisé surtout quand on récupère les données depuis la base.
     */
    public Product(long id, String name, double price, int quantity, String type) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.quantity = quantity;
        this.type = type;
    }

    /*
     * Constructeur sans id.
     * Utilisé lors de l'ajout d'un produit.
     * L'id sera généré automatiquement par MySQL.
     */
    public Product(String name, double price, int quantity, String type) {
        this.name = name;
        this.price = price;
        this.quantity = quantity;
        this.type = type;
    }

    /*
     * GETTERS ET SETTERS
     * -------------------
     * Permettent d'accéder aux variables privées.
     */

    public long getId() {
        return id;
    }

    public void setId(long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    } 

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    } 

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    } 

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }
}