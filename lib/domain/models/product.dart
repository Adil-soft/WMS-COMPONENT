class Product{
 final String id;
 final String name;
 final int quantity;
 final double price;
 final DateTime expiration;
 
 const Product({
  required this.id,
  required this.name,
  required this.quantity,
  required this.price,
  required this.expiration,
 });
 
 Product copyWith({
  String? id,
  String? name,
  int? quantity,
  double? price,
  DateTime? expiration,
  
 }){
  return Product(
   id: id ?? this.id,
   name: name ?? this.name,
   quantity: quantity ?? this.quantity,
   price: price ?? this.price,
   expiration: expiration ?? this.expiration,
  );
 
 }
 
 


}
