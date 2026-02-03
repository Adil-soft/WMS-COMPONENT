import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../data/repositories/memory_inventory_repository.dart";
import "../../domain/repositories/inventory_repository.dart";

//Creamos una variable global (fuera de cualquier clase). En Riverpod, los providers son globales para que cualquier pantalla pueda "enchufarse" a ellos. 

final inventoryRepositoryProvider = Provider<InventoryRepository>((ref){
	
	return  MemoryInventoryRepository();
});
