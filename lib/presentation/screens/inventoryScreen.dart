import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../providers/inventory_state.dart";



class InventoryScreen extends ConsumerWidget{
	
	const InventoryScreen({super.key});

	@override
	Widget build(BuildContext context, WidgetRef ref){
		
		return Scaffold(
		 appBar:AppBar(
		  title: const Text("WMS MASTER INVENTORY"),
		 ),
		 body:const Center(
		  child:Text("conectando con el inventario..."),
		 ),
		);
	
	}

}
