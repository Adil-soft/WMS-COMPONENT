import "package:flutter/material.dart";
import "../../domain/models/product.dart";


class ProductListView extends StatelessWidget{
 	
 	final List<Product> products;
 	
	ProductListView({
	 super.key,
	 required this.products
	});
 
	@override
	Widget build(BuildContext context){
	 	
	 	return ListView.builder(
	 	        padding: const EdgeInsets.all(12),
	 		itemCount:products.length,
	 		itemBuilder:(context, index){
	 			final product = products[index];
	 			return ListTile(
	 				leading: Icon( Icons.inventory_2, color: Colors.blueGrey),
	 				title: Text(product.name),
	 				subtitle: Text("ID: ${product.id}"),
	 				trailing: Text("${product.quantity} uds"),
	 			);
	 		},
	 	);
	
	
	}


}
