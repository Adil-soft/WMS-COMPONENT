import "../../domain/models/product.dart";

final List<Product> mockProducts = [
  Product(
    id: 'REF-88291-A',
    name: 'PARACETAMOL Kern Pharma 500mg (Caja 20 comprimidos)',
    quantity: 125,
    price: 3.50,
    expiration: DateTime(2026, 12, 31),
  ),
  Product(
    id: 'REF-10023-B',
    name: 'IBUPROFENO 600mg (Sobres)',
    quantity: 4, // PROBARÁ TU LÓGICA DE STOCK BAJO
    price: 5.25,
    expiration: DateTime(2025, 05, 20),
  ),
  Product(
    id: 'REF-55412-C',
    name: 'AMOXICILINA / ÁCIDO CLAVULÁNICO Sandoz 500/125mg',
    quantity: 42,
    price: 12.80,
    expiration: DateTime(2027, 01, 15),
  ),
  Product(
    id: 'REF-99201-D',
    name: 'BETADINE Solución Dérmica 100ml',
    quantity: 8,
    price: 8.90,
    expiration: DateTime(2026, 06, 10),
  ),
  Product(
    id: 'REF-00123-E',
    name: 'ASPIRINA 100mg (Caja 30 comprimidos)',
    quantity: 200,
    price: 4.10,
    expiration: DateTime(2028, 02, 28),
  ),
  Product(
    id: 'REF-77211-F',
    name: 'VENTOLIN Inhalador 100mcg',
    quantity: 15,
    price: 18.50,
    expiration: DateTime(2025, 11, 30),
  ),
  Product(
    id: 'REF-33455-G',
    name: 'LORATADINA 10mg (Antihistamínico)',
    quantity: 60,
    price: 6.75,
    expiration: DateTime(2026, 08, 22),
  ),
  Product(
    id: 'REF-22100-H',
    name: 'OMEPRAZOL 20mg (Protector gástrico)',
    quantity: 3, // OTRA PRUEBA DE STOCK BAJO
    price: 2.95,
    expiration: DateTime(2027, 04, 01),
  ),
];

