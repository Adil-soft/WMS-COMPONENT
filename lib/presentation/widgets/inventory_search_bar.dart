import 'dart:async'; // Necesario para el Timer
import 'package:flutter/material.dart'; // NECESARIO para UI, Colors, Padding, etc.
import 'package:flutter_riverpod/flutter_riverpod.dart'; // NECESARIO para ConsumerState
import '../providers/inventory_state.dart'; // NECESARIO para inventoryProvider

class InventorySearchBar extends ConsumerStatefulWidget {
  const InventorySearchBar({super.key});

  @override
  ConsumerState<InventorySearchBar> createState() => _InventorySearchBarState();
}

class _InventorySearchBarState extends ConsumerState<InventorySearchBar> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
     super.initState();
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextField(
        controller: _controller,
        style: const TextStyle(color: Colors.white),
        onChanged: (value) {
          // Reactividad visual inmediata para la X
          //setState(() {}); 

          if (_debounce?.isActive ?? false) _debounce?.cancel();
          _debounce = Timer(const Duration(milliseconds: 500), () {
            ref.read(inventoryProvider.notifier).searchProduct(value);
          });
        },
        decoration: InputDecoration(
          hintText: "Buscar fármaco o SKU...",
          hintStyle: const TextStyle(color: Colors.white54),
          prefixIcon: const Icon(Icons.search, color: Colors.blueGrey),
          suffixIcon: _controller.text.isNotEmpty 
            ? IconButton(
                icon: const Icon(Icons.clear, color: Colors.white38, size: 22),
                onPressed: () {
                  _controller.clear();
                  ref.read(inventoryProvider.notifier).searchProduct('');
                  setState(() {});
                },
              ) 
            : null,
          filled: true,
          fillColor: Colors.white.withOpacity(0.05),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.white10),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF00897B), width: 2),
          ),
        ),
      ),
    );
  }
}

