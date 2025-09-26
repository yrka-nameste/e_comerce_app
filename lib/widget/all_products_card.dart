import 'package:e_commerce_app/widget/support_widget.dart';
import 'package:flutter/material.dart';

class AllProductsCard extends StatelessWidget {
  final String imagePath;
  final String price;
  final String textCard;
  const AllProductsCard({
    super.key,
    required this.imagePath,
    required this.textCard,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200, // увеличил чуть для удобства
      width: 150,
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            spreadRadius: 2,
            offset: const Offset(2, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- картинка ---
          Expanded(
            child: Center(
              child: Image.asset(
                imagePath,
                height: 90,
                width: 90,
                fit: BoxFit.contain,
              ),
            ),
          ),

          // --- название товара ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              textCard,
              style: AppWidget.minBoldTextFieldStyle(),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          const SizedBox(height: 4),

          // --- цена и кнопка ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: AppWidget.minBoldTextFieldStyle(),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFfd6f3e),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.add, color: Colors.white),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
