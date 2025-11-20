import 'package:flutter/material.dart';
import '../models/dashboard_data.dart'; // Ensure this path is correct

class ProductItem extends StatelessWidget {
  // Explicitly use the model type name ProductItemData
  final ProductData data; 

  // FIX 1: Corrected constructor syntax (Key? key) and named parameter
  const ProductItem({Key? key, required this.data}) : super(key: key);
  
  // FIX 2: Removed this line as it was redundant and incorrect for a StatelessWidget
  // String? get name => null; 

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [ // Added a slight shadow for depth
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // FIX 3: Replaced data.//imageUrl with a proper Image.network widget
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                data.imageUrl,
                fit: BoxFit.cover,
                // Fallback for network errors (shows a bag icon instead)
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.shopping_bag_outlined,
                    color: Colors.grey,
                    size: 30,
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              // FIX 4: Corrected syntax from .start to CrossAxisAlignment.start
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data.sku,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                // Assuming price is a string like "$46.00"
                data.price,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.green.shade700,
                ),
              ),
              // Conditional check to only show original price if available
              if (data.originalPrice.isNotEmpty) 
                Text(
                  data.originalPrice,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}