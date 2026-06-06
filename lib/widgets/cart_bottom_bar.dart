import 'package:flutter/material.dart';

class CartBottomBar extends StatelessWidget {
  final Map<String, int> cart;
  final Function(String) onRemove;
  final VoidCallback onView;

  const CartBottomBar({
    super.key,
    required this.cart,
    required this.onRemove,
    required this.onView,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
  margin: const EdgeInsets.all(10),
  padding: const EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 18,
  ),
  decoration: BoxDecoration(
    color: Colors.black,
    borderRadius: BorderRadius.circular(18),
  ),
  child: Row(
    children: [
      Expanded(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: cart.entries.map((entry) {
              return Container(
                margin: const EdgeInsets.only(
                  right: 8,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text(
                      "${entry.key} x${entry.value}",
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () => onRemove(entry.key),
                      child: const Icon(
                        Icons.close,
                        color: Colors.redAccent,
                        size: 15,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
      ElevatedButton(
        onPressed: onView,
        child: const Text(
  "Checkout",
  style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  ),
),
      ),
    ],
  ),
);
  }
}