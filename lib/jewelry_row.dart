import 'package:flutter/material.dart';
import 'jewelry.dart';

class JewelryRow extends StatelessWidget {
  final JewelryItem item;
  final double priceMultiplier;
  final VoidCallback onAdd;
  final VoidCallback onMinus;
  final ValueChanged<bool?> onGiftChanged;

  const JewelryRow({
    super.key,
    required this.item,
    required this.priceMultiplier,
    required this.onAdd,
    required this.onMinus,
    required this.onGiftChanged,
  });

  @override
  Widget build(BuildContext context) {
    final double unitPrice = item.basePrice * priceMultiplier;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Row(
              children: [
                Image.asset(
                  item.image,
                  width: 54,
                  height: 54,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.diamond, size: 42, color: Colors.amber),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      Text(
                        'Price: \$${unitPrice.toStringAsFixed(0)}  |  ${item.material}',
                        style: const TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onMinus,
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                Text(
                  '${item.quantity}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                IconButton(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
            Row(
              children: [
                Checkbox(
                  value: item.giftWrap,
                  onChanged: onGiftChanged,
                ),
                const Text('Gift Box (+ \$25 per item)'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}