class JewelryItem {
  int id;
  String name;
  double basePrice;
  String material;
  String image;
  int quantity;
  bool giftWrap;

  JewelryItem({
    required this.id,
    required this.name,
    required this.basePrice,
    required this.material,
    required this.image,
    this.quantity = 0,
    this.giftWrap = false,
  });
}

class JewelryData {
  static List<JewelryItem> items = [
    JewelryItem(
      id: 1,
      name: 'Royal Solitaire Ring',
      basePrice: 1200,
      material: '18K Gold',
      image: 'assets/images/ring1.png',
    ),
    JewelryItem(
      id: 2,
      name: 'Classic Tennis Bracelet',
      basePrice: 1850,
      material: '21K Gold',
      image: 'assets/images/bracelet1.png',
    ),
    JewelryItem(
      id: 3,
      name: 'Heart Pendant Necklace',
      basePrice: 950,
      material: '18K Gold',
      image: 'assets/images/necklace1.png',
    ),
    JewelryItem(
      id: 4,
      name: 'Pearl Drop Earrings',
      basePrice: 620,
      material: 'Silver 925',
      image: 'assets/images/earrings1.png',
    ),
    JewelryItem(
      id: 5,
      name: 'Bahraini Gold Bangle',
      basePrice: 2100,
      material: '21K Gold',
      image: 'assets/images/bangle1.png',
    ),
    JewelryItem(
      id: 6,
      name: 'Emerald Halo Ring',
      basePrice: 1650,
      material: '18K Gold',
      image: 'assets/images/ring2.png',
    ),
    JewelryItem(
      id: 7,
      name: 'Minimalist Chain',
      basePrice: 540,
      material: 'Silver 925',
      image: 'assets/images/chain1.png',
    ),
    JewelryItem(
      id: 8,
      name: 'Luxury Anklet',
      basePrice: 730,
      material: '18K Gold',
      image: 'assets/images/anklet1.png',
    ),
    JewelryItem(
      id: 9,
      name: 'Diamond Studs',
      basePrice: 1400,
      material: '21K Gold',
      image: 'assets/images/studs1.png',
    ),
    JewelryItem(
      id: 10,
      name: 'Signet Ring',
      basePrice: 880,
      material: 'Silver 925',
      image: 'assets/images/signet1.png',
    ),
  ];
}