import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CartItemTile extends StatelessWidget {
  final ProductModel item;

  const CartItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 2,
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(item.image, width: 50),
        ),
        title: Text(item.name,
            style: const TextStyle(
                fontSize: 17, fontWeight: FontWeight.bold)),
        subtitle: Text("Rp ${item.price}"),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () {
            context.read<CartProvider>().removeItem(item);
          },
        ),
      ),
    );
  }
}
