import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import 'presentation/screens/inventoryScreen.dart';



void main(){

 	runApp(
 	   	//const no significa solo que "no cambia", significa que el objeto se crea en tiempo de compilación
 		const ProviderScope(
 		 	child:WmsApp(),
 		),
 	
 	);



}

class WmsApp extends StatelessWidget{

	const WmsApp({super.key});
	
	@override 
	Widget build(BuildContext context){
			
		return MaterialApp(
		 debugShowCheckedModeBanner:false,
		 title:'WMS MASTER',
		 theme:ThemeData(
		    colorScheme: ColorScheme.fromSeed(
          	    seedColor: Colors.blueGrey,
                    brightness: Brightness.dark,
                ),
		  useMaterial3:true,
		 ),
		 home:InventoryScreen(),
		
		
		);	
	}
}









