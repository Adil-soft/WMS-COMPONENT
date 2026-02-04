import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../providers/inventory_state.dart";
import "../widgets/inventory_List_View.dart";


class InventoryScreen extends ConsumerWidget{
  
	const InventoryScreen({super.key});
	
	@override 
	Widget build(BuildContext context, WidgetRef ref){
		
		final products = ref.watch(inventoryProvider); 	
		
		return Scaffold(
			backgroundColor: const Color(0xFF121212),
			appBar:AppBar(
			 title: const Text("WMS MASTER STOCK"),
			 centerTitle: true,
			),
			body:products.isEmpty
				? const Center(child: Text("Stock vacio..."))
				: ProductListView(products: products),
		);
		
	
	}



}

