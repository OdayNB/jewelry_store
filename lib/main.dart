import 'package:flutter/material.dart';
import 'jewelry.dart';
import 'jewelry_row.dart';

void main() {
  runApp(const JewelryStoreApp());
}

class JewelryStoreApp extends StatelessWidget {
  const JewelryStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.brown,
          foregroundColor: Colors.white,
        ),
      ),
      home: const JewelryHomePage(),
    );
  }
}

class JewelryHomePage extends StatefulWidget {
  const JewelryHomePage({super.key});

  @override
  State<JewelryHomePage> createState() => _JewelryHomePageState();
}

class _JewelryHomePageState extends State<JewelryHomePage> {
  // Radio button selected option: '18K', '21K', or 'Silver'
  String selectedTier = '18K';

  // Checklist items for order verification
  final List<String> checklistLabels = [
    'Verify ring / chain size',
    'Include authenticity certificate',
    'Confirm insured delivery',
  ];
  final List<bool> checklistChecked = [false, false, false];

  double getTierMultiplier() {
    if (selectedTier == '21K') {
      return 1.15;
    } else if (selectedTier == 'Silver') {
      return 0.65;
    }
    return 1.0; // '18K'
  }

  int getTotalItems() {
    int count = 0;
    for (var item in JewelryData.items) {
      count += item.quantity;
    }
    return count;
  }

  double getTotalPrice() {
    double total = 0;
    double mult = getTierMultiplier();
    for (var item in JewelryData.items) {
      double itemPrice = item.basePrice * mult;
      if (item.giftWrap) {
        itemPrice += 25;
      }
      total += itemPrice * item.quantity;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    double mult = getTierMultiplier();

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.diamond),
        title: const Text('Jewelry Store'),
        actions: [
          const Icon(Icons.shopping_bag),
          const SizedBox(width: 6),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Text(
                '${getTotalItems()}',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Radio buttons section for selecting jewelry tier/metal
          Container(
            color: Colors.amber[50],
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: [
                    Radio<String>(
                      value: '18K',
                      groupValue: selectedTier,
                      onChanged: (val) {
                        setState(() {
                          selectedTier = val!;
                        });
                      },
                    ),
                    const Text('18K'),
                  ],
                ),
                Row(
                  children: [
                    Radio<String>(
                      value: '21K',
                      groupValue: selectedTier,
                      onChanged: (val) {
                        setState(() {
                          selectedTier = val!;
                        });
                      },
                    ),
                    const Text('21K (+15%)'),
                  ],
                ),
                Row(
                  children: [
                    Radio<String>(
                      value: 'Silver',
                      groupValue: selectedTier,
                      onChanged: (val) {
                        setState(() {
                          selectedTier = val!;
                        });
                      },
                    ),
                    const Text('Silver (-35%)'),
                  ],
                ),
              ],
            ),
          ),

          // Dynamic products list
          Expanded(
            child: ListView.builder(
              itemCount: JewelryData.items.length,
              itemBuilder: (context, index) {
                var jewelry = JewelryData.items[index];
                return JewelryRow(
                  item: jewelry,
                  priceMultiplier: mult,
                  onAdd: () {
                    setState(() {
                      jewelry.quantity++;
                    });
                  },
                  onMinus: () {
                    setState(() {
                      if (jewelry.quantity > 0) {
                        jewelry.quantity--;
                      }
                    });
                  },
                  onGiftChanged: (checked) {
                    setState(() {
                      jewelry.giftWrap = checked ?? false;
                    });
                  },
                );
              },
            ),
          ),

          // Checklist section
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Order Checklist:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                ...List.generate(checklistLabels.length, (i) {
                  return CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(checklistLabels[i], style: const TextStyle(fontSize: 13)),
                    value: checklistChecked[i],
                    onChanged: (val) {
                      setState(() {
                        checklistChecked[i] = val ?? false;
                      });
                    },
                  );
                }),
              ],
            ),
          ),

          // Bottom summary bar
          Container(
            color: Colors.brown[50],
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Selected Items: ${getTotalItems()}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Total: \$${getTotalPrice().toStringAsFixed(2)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}