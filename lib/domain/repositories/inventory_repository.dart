import "../models/product.dart";


abstract class InventoryRepository{
 // ==== Get list of products ====
 List<Product> getProducts();
 
 //==== Insert product in inventory ===
 void addProduct(Product product);
 
 //==== Update product ====
 void updateProduct(Product product);
 
 //==== Delete product ====
 void deleteProduct(String id);
 
 //==== Search producto ===
 List<Product> searchProduct(String query);

}
