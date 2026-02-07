import "package:flutter/material.dart";
import "../../domain/models/product.dart";

class ProductListView extends StatelessWidget {
  final List<Product> products;

  const ProductListView({
    super.key,
    required this.products,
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
            ],
          ),
        ),
        // Data List
        Expanded(
          child: ListView.separated(
            itemCount: products.length,
            separatorBuilder: (context, index) => const Divider(height: 1, color: Colors.white10),
            itemBuilder: (context, index) {
              final product = products[index];
              return _ProductRow(product: product);
            },
          ),
        ),
      ],
    );
  }
}

class _ProductRow extends StatelessWidget {
  final Product product;

  const _ProductRow({required this.product});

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
            child: Text(product.id, style: const TextStyle(color: Colors.grey)),
          ),
          Expanded(
            flex: 1,
            child: Text(
              '${product.quantity}',
              textAlign: TextAlign.end,
              style: TextStyle(
                color: product.quantity < 5 ? Colors.redAccent : Colors.greenAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
