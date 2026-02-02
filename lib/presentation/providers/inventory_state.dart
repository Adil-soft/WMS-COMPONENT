import "package:flutter_riverpod/flutter_riverpod.dart";
import "invetory_provider.dart";
import "../../domain/models/product.dart";


class InventoryNotifer extends Notifer<List<Product>>{
 
	@override
	List<Product> build(){
		ref.read(inventoryRepositoryProvider).getProducts();
	}
}
