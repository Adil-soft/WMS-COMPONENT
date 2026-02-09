import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../providers/inventory_state.dart";





class InventorySearchBar extends ConsumerWidget{
  const InventorySearchBar({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref){
    return Padding(
     padding: const EdgeInsets.symmetric(horizontal:16 , vertical: 8 ),
     child:Container(
      child:TextField(
       style: const TextStyle(color:Colors.white),
       onChanged: (value) => ref.read(inventoryProvider.notifier).searchProduct(value),
       decoration: InputDecoration(
        hintText: "Buscar farmaco O SKD...",
        prefixIcon: const Icon(Icons.search, color: Colors.blueGrey),
        enabledBorder: OutlineInputBorder(
         borderRadius: BorderRadius.circular(12),
       ),
      ),
      ),
     ),
    );
   
   
  
  }

	




}
