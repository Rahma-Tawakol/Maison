import '../models/product.dart';

/// A catalog of furniture products used in the application.
final List<Product> sampleProducts = [
  Product(
    id: '1',
    name: 'Ubi Armchair',
    category: 'Chairs',
    price: 849.00,
    description:
        'A comfy, chubby armchair easily setting a chic vibe in your living room or home office. Its exquisitely contoured construction and resilient upholstery constitute a next-generation seating that invites to sit back and relax.',
    rating: 4.8,
    reviewCount: 124,
    isFavorite: false,
    variants: [
      ProductVariant(
        colorValue: 0xFF3033ad,
        colorName: 'Blueberry Pie',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_FUR2602_UbiArmchair_BlueberryPie-1.png?format=webp&v=1751453109&width=400400w',
          'https://noo.ma/cdn/shop/files/Ubi-Armchair-Blueberry-Pie-FUR2602_index_7.jpg?format=webp&v=1751453109&width=400400w',
          'https://noo.ma/cdn/shop/files/Ubi-Armchair-Blueberry-Pie-FUR2602_index_2.jpg?format=webp&v=1751453109&width=400400w',
          'https://noo.ma/cdn/shop/files/Ubi-Armchair-Blueberry-Pie-FUR2602_index_3.jpg?format=webp&v=1751453109&width=400400w'
        ],
      ),
      ProductVariant(
        colorValue: 0xFFd1c09d,
        colorName: 'Classic Beige',
        images: [
          'https://noo.ma/cdn/shop/products/nooma_FUR2601_UbiArmchair_ClassicBeigeWool-1_21d5aaa8-5f94-411a-89ea-325b66ca6592.png?format=webp&v=1699539189&width=400400w',
          'https://noo.ma/cdn/shop/files/Ubi-Armchair-Classic-Beige-FUR2601_index_5.jpg?format=webp&v=1750986476&width=400400w',
          'https://noo.ma/cdn/shop/files/Ubi-Armchair-Classic-Beige-FUR2601_index_2.jpg?format=webp&v=1750986477&width=400400w',
          'https://noo.ma/cdn/shop/files/Ubi-Armchair-Classic-Beige-FUR2601_index_3.jpg?format=webp&v=1750986478&width=400400w'
        ],
      ),
    ],
  ),
  Product(
    id: '2',
    name: 'Meko Dining Table',
    category: 'Tables',
    price: 1299.00,
    description:
        'A sleek, rectangular design and playfully rounded corners. Designed for both style and practicality, the Meko table seamlessly integrates into modern dining spaces.',
    rating: 4.6,
    reviewCount: 89,
    isFavorite: true,
    variants: [
      ProductVariant(
        colorValue: 0xFF97abc9,
        colorName: 'Frosty Blue',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_MekoDiningTable_FrostyBlue_AuburnRed-1.png?format=webp&v=1741702219&width=400400w',
          'https://noo.ma/cdn/shop/files/Meko-Dining-Table-140-Frosty-Blue-Auburn-Red-FUR4615_index_3.png?format=webp&v=1773660116&width=400400w',
          'https://noo.ma/cdn/shop/files/Meko-Dining-Table-140-Frosty-Blue-Auburn-Red-FUR4615_index_1.png?format=webp&v=1773660107&width=400400w'
        ],
      ),
      ProductVariant(
        colorValue: 0xFF8f3c33,
        colorName: 'Auburn Red',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_MekoDiningTable_AuburnRed-1.png?format=webp&v=1741702218&width=400400w',
          'https://noo.ma/cdn/shop/files/Meko-Dining-Table-140-Auburn-Red-FUR4611_index_2.png?format=webp&v=1773660210&width=400400w',
          'https://noo.ma/cdn/shop/files/Meko-Dining-Table-140-Auburn-Red-FUR4611_index_1.png?format=webp&v=1773660196&width=400400w'
        ],
      ),
    ],
  ),
  Product(
    id: '3',
    name: 'Flom Sofa',
    category: 'Sofas',
    price: 2150.00,
    description:
        'A soft and chubby sofa, an invitation to relax that guarantees sheer comfort, at all times. Built from simple modules, designed to meet your spatial needs.',
    rating: 4.9,
    reviewCount: 211,
    isFavorite: false,
    variants: [
      ProductVariant(
        colorValue: 0xFFdbcfc3,
        colorName: 'Cloud Beige',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_FUR_FlomSofa_2seater_CloudBeige-1.png?format=webp&v=1688027083&width=400400w',
          'https://noo.ma/cdn/shop/files/Flom-Sofa-2-seater-Cloud-Beige-FUR4042.2_index_1.jpg?format=webp&v=1750982117&width=400400w',
          'https://noo.ma/cdn/shop/files/Flom-Sofa-2-seater-Cloud-Beige-FUR4042.2_index_2.jpg?format=webp&v=1750980937&width=400400w'
        ],
      ),
      ProductVariant(
        colorValue: 0xFF535051,
        colorName: 'Fog Grey',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_FUR4047.2_FlomSofa_FogGrey-1-min.png?format=webp&v=1750962280&width=400400w',
          'https://noo.ma/cdn/shop/files/Flom-Sofa-2-seater-Fog-Grey-FUR4046.2_index_2_72834b73-5c0e-4da7-a4af-77936f6fae40.jpg?format=webp&v=1750982220&width=400400w',
        ],
      ),
    ],
  ),
  Product(
    id: '4',
    name: 'Zam Table Lamp',
    category: 'Lighting',
    price: 329.00,
    description:
        'A geometric table lamp with a sturdy wooden base, casting a soft glow that creates a peaceful atmosphere on any bedside table or countertop. Elegant colors and a delicate fabric lampshade bring out the simple yet compelling design.',
    rating: 4.5,
    reviewCount: 67,
    isFavorite: false,
    variants: [
      ProductVariant(
        colorValue: 0xFF515327,
        colorName: 'Forest Green',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_ZamTableLamp_ForestGreen-1.png?format=webp&v=1754572031&width=400400w',
          'https://noo.ma/cdn/shop/files/Zam-Table-Lamp-Forest-Green-ACC1412_index_2.jpg?format=webp&v=1754573827&width=400400w',
          'https://noo.ma/cdn/shop/files/Zam-Table-Lamp-Forest-Green-ACC1412_index_3.jpg?format=webp&v=1754573827&width=400400w'
        ],
      ),
      ProductVariant(
        colorValue: 0xFFb08d8f,
        colorName: 'Pale Violet',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_ZamTableLamp_PaleViolet-1.png?format=webp&v=1754573225&width=400400w',
          'https://noo.ma/cdn/shop/files/Zam-Table-Lamp-Pale-Violet-ACC1413_index_2.jpg?format=webp&v=1754573860&width=400400w',
          'https://noo.ma/cdn/shop/files/Zam-Table-Lamp-Pale-Violet-ACC1413_index_3.jpg?format=webp&v=1754573858&width=400400w'
        ],
      ),
    ],
  ),
  Product(
    id: '5',
    name: 'Teidi Shelving Unit',
    category: 'Storage',
    price: 675.00,
    description:
        'An outstanding shelving unit, open for customization thanks to the modifiable number of shelves and its tool-free assembly. The harmonious design coupled with elegant veneer finish make Teidi a modern and functional addition to your interior.',
    rating: 4.4,
    reviewCount: 53,
    isFavorite: true,
    variants: [
      ProductVariant(
        colorValue: 0xFF3033ad,
        colorName: 'Blueberry Pie',
        images: [
          'https://noo.ma/cdn/shop/products/nooma_fur1423_teidishelving_blueberrypie-1.png?format=webp&v=1630587818&width=400400w',
          'https://noo.ma/cdn/shop/files/Teidi-Shelving-Unit-4-tier-Blueberry-Pie-FUR1423_index_1.jpg?format=webp&v=1750987468&width=400400w',
          'https://noo.ma/cdn/shop/files/Teidi-Shelving-Unit-4-tier-Blueberry-Pie-FUR1423_index_3.jpg?format=webp&v=1750987457&width=400400w'
        ],
      ),
      ProductVariant(
        colorValue: 0xFF393939,
        colorName: 'Volcano Black',
        images: [
          'https://noo.ma/cdn/shop/products/nooma_fur1421_teidishelving_vulcanoblack-1.png?format=webp&v=1630587721&width=400400w',
          'https://noo.ma/cdn/shop/files/Teidi-Shelving-Unit-4-tier-Vulcano-Black-FUR1421_index_1.jpg?format=webp&v=1750987434&width=400400w',
          'https://noo.ma/cdn/shop/files/Teidi-Shelving-Unit-4-tier-Vulcano-Black-FUR1421_index_3.jpg?format=webp&v=1750987433&width=400400w'
        ],
      ),
    ],
  ),
  Product(
    id: '6',
    name: 'Mumo Bed Frame',
    category: 'Bedroom',
    price: 1480.00,
    description:
        'An upholstered bed with a low, stable frame and a softly rounded contour. Its textured bouclé finish and curvy silhouette suit both playful and minimal bedroom styles. The bed comes with optional storage compartment, fitted with a pneumatic lift for easy access.',
    rating: 4.7,
    reviewCount: 98,
    isFavorite: false,
    variants: [
      ProductVariant(
        colorValue: 0xFF532a19,
        colorName: 'Chocolate Brown',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_MumoBed_ChocolateBrownBoucle-1.png?format=webp&v=1773405750&width=400400w',
          'https://noo.ma/cdn/shop/files/Mumo-Bed-Chocolate-Brown-Boucle-FUR1801.140_Option_Slats-Included_No-Slats_index_2.png?format=webp&v=1773909509&width=400400w',
          'https://noo.ma/cdn/shop/files/Mumo-Bed-Chocolate-Brown-Boucle-FUR1801.140_Option_Slats-Included_No-Slats_index_6.png?format=webp&v=1773909509&width=400400w'
        ],
      ),
      ProductVariant(
        colorValue: 0xFF596650,
        colorName: 'Thyme Green',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_MumoBed_ThymeGreenBoucle-1.png?format=webp&v=1773405857&width=400400w',
          'https://noo.ma/cdn/shop/files/Mumo-Bed-Thyme-Green-Boucle-FUR1802.140_Option_Slats-Included_No-Slats_index_2.png?format=webp&v=1773851145&width=400400w',
          'https://noo.ma/cdn/shop/files/Mumo-Bed-Thyme-Green-Boucle-FUR1802.140_Option_Slats-Included_No-Slats_index_6.png?format=webp&v=1773851145&width=400400w'
        ],
      ),
    ],
  ),
  Product(
    id: '7',
    name: 'Ande Side Table',
    category: 'Tables',
    price: 265.00,
    description:
        'A practical side table designed to easily match different living room arrangements. Its light and handy form allows you to slide it over any armchair or sofa, allowing you to save space, while keeping your things comfortably within reach. Minimalist design in many color options, crafted from durable steel.',
    rating: 4.3,
    reviewCount: 41,
    isFavorite: false,
    variants: [
      ProductVariant(
        colorValue: 0xFFE8E0D5,
        colorName: 'Volcano Black',
        images: [
          'https://noo.ma/cdn/shop/products/nooma_fur1081_andesidetable_vulcanoblack-1_72a3dcad-2449-406f-92e7-c12e7fce2518.png?format=webp&v=1749546038&width=400400w',
          'https://noo.ma/cdn/shop/files/Ande-Side-Table-Vulcano-Black-FUR1081_index_2.jpg?format=webp&v=1750977306&width=400400w',
          'https://noo.ma/cdn/shop/files/Ande-Side-Table-Vulcano-Black-FUR1081_index_6.jpg?format=webp&v=1750977306&width=400400w',
          'https://noo.ma/cdn/shop/files/Ande-Side-Table-Vulcano-Black-FUR1081_index_7.jpg?format=webp&v=1750977306&width=400400w'
        ],
      ),
      ProductVariant(
        colorValue: 0xFF97abc9,
        colorName: 'Frosty Blue',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_AndeSideTable_FrostyBlue-1_adc4153f-050d-4321-9504-d01dc67d1314.png?format=webp&v=1751456566&width=400400w',
          'https://noo.ma/cdn/shop/files/Ande-Side-Table-Frosty-Blue-FUR1087_index_2.jpg?format=webp&v=1751456566&width=400400w',
          'https://noo.ma/cdn/shop/files/Ande-Side-Table-Frosty-Blue-FUR1087_index_4.jpg?format=webp&v=1751456566&width=400400w',
          'https://noo.ma/cdn/shop/files/Ande-Side-Table-Frosty-Blue-FUR1087_index_5.jpg?format=webp&v=1751456566&width=400400w'
        ],
      ),
      ProductVariant(
        colorValue: 0xFFc97334,
        colorName: 'Orange Peel',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_FUR1084_AndeSideTable_OrangePeel-1.png?format=webp&v=1751456190&width=400400w',
          'https://noo.ma/cdn/shop/files/Ande-Side-Table-Orange-Peel-FUR1084_index_2.jpg?format=webp&v=1751456190&width=400400w',
          'https://noo.ma/cdn/shop/files/Ande-Side-Table-Orange-Peel-FUR1084_index_6.jpg?format=webp&v=1751456190&width=400400w',
          'https://noo.ma/cdn/shop/files/Ande-Side-Table-Orange-Peel-FUR1084_index_7.jpg?format=webp&v=1751456190&width=400400w'
        ],
      ),
    ],
  ),
  Product(
    id: '8',
    name: 'Met TV Stand',
    category: 'Storage',
    price: 990.00,
    description:
        'A sleek, carefully designed TV stand, a perfect match for your living room furniture and home electronics. Its spacious compartments will help you effortlessly display any media devices, books, vinyl collections and more.',
    rating: 4.6,
    reviewCount: 76,
    isFavorite: false,
    variants: [
      ProductVariant(
        colorValue: 0xFFe0d5c5,
        colorName: 'Almond Grey',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_FUR1033_MetMediaFurniture_AlmondGrey-1.png?format=webp&v=1751469590&width=400400w',
          'https://noo.ma/cdn/shop/files/Met-TV-Stand-Almond-Grey-FUR1033_index_5.jpg?format=webp&v=1751469590&width=400400w',
          'https://noo.ma/cdn/shop/files/Met-TV-Stand-Almond-Grey-FUR1033_index_2.jpg?format=webp&v=1751469590&width=400400w',
          'https://noo.ma/cdn/shop/files/Met-TV-Stand-Almond-Grey-FUR1033_index_3.jpg?format=webp&v=1751469590&width=400400w',
          'https://noo.ma/cdn/shop/files/Met-TV-Stand-Almond-Grey-FUR1033_index_4.jpg?format=webp&v=1751469590&width=400400w'
        ],
      ),
      ProductVariant(
        colorValue: 0xFF8f230d,
        colorName: 'Terracotta Blush',
        images: [
          'https://noo.ma/cdn/shop/files/nooma_FUR1032_MetMediaFurniture_TerracottaBlush-2.png?format=webp&v=1750974452&width=400400w',
          'https://noo.ma/cdn/shop/files/Met-TV-Stand-Terracotta-Blush-FUR1032_index_7.jpg?format=webp&v=1750986127&width=400400w',
          'https://noo.ma/cdn/shop/files/Met-TV-Stand-Terracotta-Blush-FUR1032_index_2.jpg?format=webp&v=1750986127&width=400400w',
          'https://noo.ma/cdn/shop/files/Met-TV-Stand-Terracotta-Blush-FUR1032_index_3.jpg?format=webp&v=1750986127&width=400400w',
          'https://noo.ma/cdn/shop/files/Met-TV-Stand-Terracotta-Blush-FUR1032_index_4.jpg?format=webp&v=1750986127&width=400400w'
        ],
      ),
    ],
  ),
];

// Computes a unique list of categories from the product list.
// Always includes 'All' as the first option for filtering.
List<String> get allCategories {
  final cats = sampleProducts.map((p) => p.category).toSet().toList();
  cats.sort();
  return ['All', ...cats];
}

