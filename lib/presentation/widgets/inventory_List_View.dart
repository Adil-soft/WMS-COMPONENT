import "package:flutter/material.dart";
import "../../domain/models/product.dart";

class ProductListView extends StatelessWidget {
  final List<Product> products;
  final Function(Product) onEdit;
  final Function(Product) onDelete;

  const ProductListView({
    super.key,
    required this.products,
    required this.onEdit,
    required this.onDelete
  });

  static const _headerStyle = TextStyle(
    fontWeight: FontWeight.w800,
    fontSize: 14,
    color: Colors.blueGrey,
    letterSpacing: 1.2,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Table Header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          color: Colors.white.withOpacity(0.05),
          child: const Row(
            children: [
              Expanded(flex: 3, child: Text("Medicamento", style: _headerStyle)),
              Expanded(flex: 2, child: Text("ID/SKU", style: _headerStyle)),
              Expanded(flex: 1, child: Text("Stock", style: _headerStyle, textAlign: TextAlign.end)),
              Expanded(flex:1 , child: SizedBox()),
              Expanded(flex:1, child: SizedBox()),
            ],
          ),
        ),
        // Data List
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.only(bottom: 80, left: 0, right: 0, top: 0), 
            itemCount: products.length,
            separatorBuilder: (context, index) => const Divider(height: 1, color: Colors.white10),
            itemBuilder: (context, index) {
              final product = products[index];
              return _ProductRow(product: product, onEdit: onEdit, onDelete: onDelete);
            },
          ),
        ),
      ],
    );
  }
}

class _ProductRow extends StatelessWidget {
  final Product product;
  final Function(Product) onEdit;
  final Function(Product) onDelete;

  const _ProductRow({
    required this.product,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              product.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
              softWrap: true,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(product.id, style: const TextStyle(color: Colors.grey, fontSize: 16)),
          ),
         Expanded(
	  flex: 1,
	  child: Padding(
	    padding: const EdgeInsets.only(right: 20), // Le damos un "aire" para que no pegue al borde
	    child: Text(
	      '${product.quantity}',
	      textAlign: TextAlign.end,
	      style: TextStyle(
		color: product.quantity < 5 ? Colors.redAccent : Colors.greenAccent,
		fontWeight: FontWeight.bold,
		fontSize: 16, 
	      ),
	    ),
	  ),
	),
          // CELDA DE ACCIONES UNIFICADA
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, 
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.edit_outlined, color: Colors.blueGrey, size: 20),
                  onPressed: () => onEdit(product),
                ),
                const SizedBox(width: 12), 
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20), // Corregido
                  onPressed: () => onDelete(product),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

