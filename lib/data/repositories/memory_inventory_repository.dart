import "../../domain/models/product.dart";
import "../../domain/repositories/inventory_repository.dart";
import "../dataSource/mock_inventory_data.dart";

class MemoryInventoryRepository implements InventoryRepository{
 // ==== define private list to store products ====
 final List<Product> _products = List.from(mockProducts);


 //=== implement interfaz or contract from domain/repositories..====
 @override
 List<Product> getProducts(){
  return _products;
 }
 @override
 void addProduct(Product product){
  	_products.add(product);
 }
 
 @override
 void updateProduct(Product product){
  final index = _products.indexWhere( (p) => p.id == product.id);
  // if index is -1 means productos deosn't exists 
  if( index != -1 ){
  	_products[index] = product;
  }
 	
 }
 
 @override
 void deleteProduct(String id){
  _products.removeWhere((p) => p.id == id);
  
 }
 
 @override
 List<Product> searchProduct(String query){
   // convert query to lowercase and delete any empty space:
   final lowerQuery = query.trim().toLowerCase();
   
   return _products.where((product){
    final matchName = product.name.toLowerCase().contains(lowerQuery);
    final matchId = product.id.toLowerCase().contains(lowerQuery);
    
    return matchName || matchId;
   }).toList();
   	
 	
 	
 }
 
}





























