import "package:flutter_riverpod/flutter_riverpod.dart";
import "inventory_provider.dart";
import "../../domain/models/product.dart";


class InventoryNotifier extends Notifier<List<Product>> {
  @override
  List<Product> build() {
    return ref.read(inventoryRepositoryProvider).getProducts();
  }

  void addProduct(Product product) {
    final repo = ref.read(inventoryRepositoryProvider);
    repo.addProduct(product);
    state = List.from(repo.getProducts()); // Usamos List.from para asegurar que Riverpod detecte el cambio
  }

  void deleteProduct(String id) {
    final repo = ref.read(inventoryRepositoryProvider);
    repo.deleteProduct(id);
    state = List.from(repo.getProducts());
  }

  void updateProduct(Product product) {
    final repo = ref.read(inventoryRepositoryProvider);
    repo.updateProduct(product);
    state = List.from(repo.getProducts());
  }
  
  void searchProduct(String query){
   final repo = ref.read(inventoryRepositoryProvider);
   if(query.isEmpty){
     state = List.from(repo.getProducts());
     return;
   }else{
     state = repo.searchProduct(query);
     
   }
   
   
  }
}

// El "Canal de comunicaicon" 
final inventoryProvider = NotifierProvider<InventoryNotifier, List<Product>>(() {
  return InventoryNotifier();
});













