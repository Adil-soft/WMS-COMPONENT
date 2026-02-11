import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../providers/inventory_state.dart";
import "../widgets/inventory_List_View.dart";
import "../../domain/models/product.dart";
import "../widgets/inventory_search_bar.dart";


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
			body: Column(
			 children: [
			  InventorySearchBar(),
			 // === search Bar ====
			 /*Padding(
			      padding: const EdgeInsets.symmetric(horizontal: 16.0),
			      child: ConstrainedBox(
				constraints: const BoxConstraints(maxWidth: 800), // Ancho máximo profesional
				child: const InventorySearchBar(),
			      ),
			    ),*/
			 // === List View ====
			 Expanded(
			  child:products.isEmpty
				? const Center(child: Text("Stock vacio..."))
				: ProductListView(products: products, 
				   onEdit: (p) => _showProductDialog(context, ref, product: p), 
				   onDelete: (p) => _showDeleteDialog(context, ref, p)),
			
			 ),
			 ],
			),
			floatingActionButton: FloatingActionButton.extended(
			 onPressed: () => _showProductDialog(context, ref),
			 backgroundColor: Colors.blueGrey,
			 icon:const Icon(Icons.add, color: Colors.white),
			 label: const Text("Nuevo Registro", style: TextStyle(color: Colors.white)),
			),
		);
		
	
	}
	void _showDeleteDialog(BuildContext context, WidgetRef ref, Product product) {
	  showDialog(
	    context: context,
	    builder: (context) {
	      return AlertDialog(
		title: const Text("CONFIRMAR ELIMINACIÓN"),
		content: Text("¿Está seguro de que desea eliminar ${product.name}? Esta acción no se puede deshacer."),
		// LAS ACCIONES VAN AQUÍ (Fuera del content)
		actions: [
		  TextButton(
		    onPressed: () => Navigator.pop(context),
		    style: TextButton.styleFrom(foregroundColor: Colors.grey),
		    child: const Text("CANCELAR"),
		  ),
		  ElevatedButton(
		    onPressed: () {
		      ref.read(inventoryProvider.notifier).deleteProduct(product.id);
		      Navigator.pop(context);
		    },
		    style: ElevatedButton.styleFrom(
		      backgroundColor: const Color(0xFFB71C1C), // Rojo Farmacéutico
		      foregroundColor: Colors.white,
		      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
		    ),
		    child: const Text("ELIMINAR"),
		  ),
		],
	      );
	    },
	  );
	}

	void _showProductDialog(BuildContext context, WidgetRef ref, {Product? product}){
	 final nameController = TextEditingController(text: product?.name ?? '');
	 final idController = TextEditingController(text: product?.id ?? '') ;
	 final quantityController = TextEditingController( text: product?.quantity.toString() ?? '');
	 showDialog(
	  context:context,
	  builder: (context){
	   return AlertDialog(
	    title:const Text("Registro Nuevo Medicamento"),
	    content:Column(
	     mainAxisSize: MainAxisSize.min,
	     children:[
	      TextField(
	       controller: nameController,
	       decoration: const InputDecoration(labelText: "Medicamento"),
	      ),
	      TextField(
	       controller: idController,
	       decoration: const InputDecoration(labelText: "ID"),
	      ),
	      TextField(
	       controller: quantityController,
	       decoration: const InputDecoration(labelText: "Quantity"),
	       keyboardType: TextInputType.number,
	      ),
	     ],
	    ),
	    actions:[
	     // Button cancelar:
	     TextButton(
	      onPressed: () => Navigator.pop(context),
	      style: TextButton.styleFrom(foregroundColor: Colors.red[300]),
	      child: const Text("Cancelar"),
	     ),
	     //Button guardar:
	     ElevatedButton(
	      onPressed: (){
	        // logica de guardar medicamento:
	        // extraer datos:
	        final String name = nameController.text.trim();
	        final String id = idController.text.trim();
	        final int quantity = int.tryParse(quantityController.text) ?? 0;
	        if( name.isEmpty || id.isEmpty || quantity <= 0.0) return;
	       
	        // crear nuevo objeto:
	        final newProduct = Product(
	         name: name,
	         id: id,
	         quantity: quantity,
	         price: product?.price ?? 0.0,
	         expiration: product?.expiration ?? DateTime.now().add(const Duration(days:365)),
	        );
	        // llamar al gerente provider y guardar los datos:
	        if( product== null){
	         ref.read(inventoryProvider.notifier).addProduct(newProduct);
	         //cierre del dialogo:
	         Navigator.pop(context);
	        }else if( product != null){
	         ref.read(inventoryProvider.notifier).updateProduct(newProduct);
	         Navigator.pop(context);
	        }
	       
	      },
	      style: ElevatedButton.styleFrom(
	      // VERDE FARMACÉUTICO (Teal o Emerald)
	       backgroundColor: const Color(0xFF00897B), // Un verde azulado médico profesional
	       foregroundColor: Colors.white,
	       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
	       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
	     ),
	      child: const Text("Guardar"),
	     ),
	    ],
	   );
	  },
	 );
	 
	
	}

}


























