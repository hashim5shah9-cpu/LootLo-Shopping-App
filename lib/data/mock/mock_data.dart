import '../../features/catalog/models/product.dart';
import '../../features/checkout/models/address.dart';
import '../../features/home/models/deal.dart';
import '../../features/home/models/home_models.dart';

class MockData {
  MockData._();

  static final List<HomeCategory> categories = [
    const HomeCategory(id: 'electronics', name: 'Electronics', icon: '📱'),
    const HomeCategory(id: 'fashion', name: 'Fashion', icon: '👗'),
    const HomeCategory(id: 'home', name: 'Home', icon: '🏠'),
    const HomeCategory(id: 'beauty', name: 'Beauty', icon: '💄'),
    const HomeCategory(id: 'sports', name: 'Sports', icon: '⚽'),
    const HomeCategory(id: 'toys', name: 'Toys', icon: '🧸'),
    const HomeCategory(id: 'books', name: 'Books', icon: '📚'),
    const HomeCategory(id: 'grocery', name: 'Grocery', icon: '🛒'),
  ];

  static const List<PromoBanner> banners = [
    PromoBanner(
      id: 'b1',
      title: 'Flash Sale',
      subtitle: 'Up to 70% off top picks',
      imageUrl:
          'https://images.unsplash.com/photo-1607082349566-187342175e2f?w=1200&h=500&fit=crop',
      colorSeed: 0xFF6C63FF,
      actionLabel: 'Shop Now',
    ),
    PromoBanner(
      id: 'b2',
      title: 'New Season',
      subtitle: 'Fresh arrivals every week',
      imageUrl:
          'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=1200&h=500&fit=crop',
      colorSeed: 0xFFFF6B6B,
      actionLabel: 'Explore',
    ),
    PromoBanner(
      id: 'b3',
      title: 'Free Shipping',
      subtitle: 'On orders over \$50',
      imageUrl:
          'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=1200&h=500&fit=crop',
      colorSeed: 0xFF2ECC71,
      actionLabel: 'Learn More',
    ),
    PromoBanner(
      id: 'b4',
      title: 'Azadi Deals',
      subtitle: 'Up to 60% off | 14 Aug Special',
      imageUrl:
          'https://images.unsplash.com/photo-1590073242678-70ee3fc28f8e?w=1200&h=500&fit=crop',
      colorSeed: 0xFF008000,
      actionLabel: 'Celebrate',
    ),
  ];

  static final List<Product> products = [
    // ─── Electronics (10) ───────────────────────────────────────────────────
    Product(
      id: 'p1',
      name: 'Wireless Noise-Cancelling Headphones',
      brand: 'SoundMax',
      category: 'Electronics',
      description:
          'Premium over-ear headphones with active noise cancellation, 40-hour battery life and crystal-clear call quality. Plush memory-foam ear cushions for all-day comfort.',
      price: 8999,
      originalPrice: 14999,
      images: [
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1583394838336-acd977736f90?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1487215078519-e21cc028cb29?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 1243,
      reviews: [
        Review(
          userName: 'Ayesha K.',
          rating: 5,
          comment: 'Battery life is insane and the noise cancelling works perfectly on flights.',
          date: DateTime(2026, 5, 12),
        ),
        Review(
          userName: 'Rahul M.',
          rating: 4,
          comment: 'Great sound quality. A bit tight on the ears initially but comfortable after a week.',
          date: DateTime(2026, 4, 2),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'Silver', 'Navy']),
      ],
      isFeatured: true,
      isTrending: true,
      isFlashSale: true,
    ),
    Product(
      id: 'p2',
      name: 'Smart Fitness Watch Series X',
      brand: 'PulseTech',
      category: 'Electronics',
      description:
          'Track your workouts, heart rate, sleep and 50+ sport modes. 10-day battery, GPS built-in, and water resistant to 50m.',
      price: 12999,
      originalPrice: 19999,
      images: [
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1579586337278-3befd40fd17a?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 867,
      reviews: [
        Review(
          userName: 'David L.',
          rating: 5,
          comment: 'Accurate GPS and the AMOLED display looks gorgeous outdoors.',
          date: DateTime(2026, 6, 20),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['42mm', '46mm']),
        ProductVariant(name: 'Band', options: ['Sport', 'Nylon', 'Leather']),
      ],
      isFeatured: true,
      isTrending: true,
      isFlashSale: true,
    ),
    Product(
      id: 'p5',
      name: 'Mechanical Keyboard 75%',
      brand: 'KeyForge',
      category: 'Electronics',
      description:
          'Hot-swappable gasket-mounted keyboard with RGB backlight, PBT keycaps and tri-mode connectivity (USB-C, 2.4G, Bluetooth).',
      price: 4999,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1595225476474-87563907a212?w=800&h=800&fit=crop',
      ],
      rating: 4.9,
      reviewCount: 756,
      reviews: [
        Review(
          userName: 'Tom W.',
          rating: 5,
          comment: 'Thocky sound, solid build. The wireless latency is imperceptible.',
          date: DateTime(2026, 5, 28),
        ),
      ],
      variants: [
        ProductVariant(name: 'Switch', options: ['Red', 'Brown', 'Blue']),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p10',
      name: 'Bluetooth Portable Speaker',
      brand: 'SoundMax',
      category: 'Electronics',
      description:
          'IPX7 waterproof speaker with 360° sound, 24h playtime and a built-in power bank. Pair two for stereo.',
      price: 12597,
      originalPrice: 18197,
      images: [
        'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1589003077984-894e133dabab?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 1489,
      reviews: [
        Review(
          userName: 'Chris B.',
          rating: 5,
          comment: 'Surprisingly punchy bass for the size. Survived a pool day.',
          date: DateTime(2026, 6, 17),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'Blue', 'Red']),
      ],
      isFlashSale: true,
      isTrending: true,
    ),
    Product(
      id: 'p13',
      name: '4K Smart TV 55"',
      brand: 'VisionCore',
      category: 'Electronics',
      description:
          'Ultra-bright 4K QLED display with Dolby Vision, voice control and all your favourite streaming apps built in. Thin bezel design.',
      price: 8999,
      originalPrice: 14999,
      images: [
        'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1461151304267-38535e780c79?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 621,
      reviews: [
        Review(
          userName: 'Hassan R.',
          rating: 5,
          comment: 'Picture quality is stunning for the price. Setup took five minutes.',
          date: DateTime(2026, 6, 2),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['43"', '55"', '65"']),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p14',
      name: 'Wireless Earbuds Pro',
      brand: 'SoundMax',
      category: 'Electronics',
      description:
          'True wireless earbuds with active noise cancelling, wireless charging case and 30h total playtime. Touch controls with app EQ.',
      price: 4999,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1590658268037-6bf12f032f55?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1572569511254-d8f925fe2cbb?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1876,
      reviews: [
        Review(
          userName: 'Mina S.',
          rating: 5,
          comment: 'ANC punches way above this price. They stay put during workouts too.',
          date: DateTime(2026, 7, 9),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['White', 'Black', 'Mint']),
      ],
      isTrending: true,
      isFlashSale: true,
    ),
    Product(
      id: 'p15',
      name: 'HD Webcam 1080p',
      brand: 'ClearCast',
      category: 'Electronics',
      description:
          'Full HD webcam with autofocus, dual noise-reducing mics, privacy shutter and a universal clip for any laptop or monitor.',
      price: 9797,
      originalPrice: 13997,
      images: [
        'https://images.unsplash.com/photo-1587826080692-f439cd0b70da?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1596742578443-7682ef5251cd?w=800&h=800&fit=crop',
      ],
      rating: 4.3,
      reviewCount: 412,
      reviews: [
        Review(
          userName: 'Priya N.',
          rating: 4,
          comment: 'Crisp image for video calls. The privacy shutter is a great touch.',
          date: DateTime(2026, 4, 18),
        ),
      ],
    ),
    Product(
      id: 'p16',
      name: 'RGB Gaming Mouse',
      brand: 'KeyForge',
      category: 'Electronics',
      description:
          'Lightweight 58g gaming mouse with 26K DPI optical sensor, optical switches and customisable RGB. 6 programmable buttons.',
      price: 11197,
      originalPrice: 15397,
      images: [
        'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1563295592-53f257a4a215?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 934,
      reviews: [
        Review(
          userName: 'Alex G.',
          rating: 5,
          comment: 'Featherlight and the sensor tracking is flawless on my cloth pad.',
          date: DateTime(2026, 5, 21),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'White']),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p17',
      name: 'Power Bank 20000mAh',
      brand: 'VoltEdge',
      category: 'Electronics',
      description:
          'Fast-charging 20000mAh power bank with USB-C PD 65W output, LED display and dual ports. Charges a laptop on the go.',
      price: 11760,
      originalPrice: 16520,
      images: [
        'https://images.unsplash.com/photo-1609091839311-d5365f9ff1c5?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1585338107529-13afc5f02586?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 1287,
      reviews: [
        Review(
          userName: 'Derek P.',
          rating: 5,
          comment: 'Charged my phone four times and still had 30% left. Solid build.',
          date: DateTime(2026, 6, 28),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p18',
      name: 'Tablet 11" with Stylus',
      brand: 'VisionCore',
      category: 'Electronics',
      description:
          '11-inch 2K display tablet with 128GB storage, quad speakers and an included low-latency stylus. Perfect for notes and media.',
      price: 8999,
      originalPrice: 14999,
      images: [
        'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1585790050230-5dd28404ccb9?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 318,
      reviews: [
        Review(
          userName: 'Faisal A.',
          rating: 4,
          comment: 'Great screen for streaming and the stylus feels natural for notes.',
          date: DateTime(2026, 3, 27),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Graphite', 'Silver', 'Sky']),
      ],
      isFeatured: true,
    ),

    // ─── Fashion (10) ───────────────────────────────────────────────────────
    Product(
      id: 'p3',
      name: 'Organic Cotton Hoodie',
      brand: 'UrbanWear',
      category: 'Fashion',
      description:
          'Ultra-soft organic cotton hoodie with a relaxed fit, kangaroo pocket and brushed fleece lining. Machine washable.',
      price: 8000,
      originalPrice: 15000,
      images: [
        'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1578768079470-0a1e6e3c88a1?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 432,
      reviews: [
        Review(
          userName: 'Sara J.',
          rating: 5,
          comment: 'So soft! Runs slightly large which I love for the relaxed look.',
          date: DateTime(2026, 3, 15),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'Grey', 'Olive', 'Cream']),
        ProductVariant(name: 'Size', options: ['S', 'M', 'L', 'XL', 'XXL']),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p6',
      name: 'Retro Sneakers Classic',
      brand: 'UrbanWear',
      category: 'Fashion',
      description:
          'Timeless low-top sneakers with a cushioned sole and premium suede overlays. Available in full size runs.',
      price: 4999,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 689,
      reviews: [
        Review(
          userName: 'Mike D.',
          rating: 4,
          comment: 'Very comfortable out of the box. Style goes with everything.',
          date: DateTime(2026, 2, 10),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['White', 'Black', 'Beige']),
        ProductVariant(name: 'Size', options: ['7', '8', '9', '10', '11', '12']),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p8',
      name: 'Anti-Blue-Light Glasses',
      brand: 'VisionLab',
      category: 'Fashion',
      description:
          'Lightweight TR90 frames with anti-blue-light lenses. Reduces eye strain during long screen sessions.',
      price: 5597,
      originalPrice: 8397,
      images: [
        'https://images.unsplash.com/photo-1574259127547-2b7b84d8b45f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=800&h=800&fit=crop',
      ],
      rating: 4.2,
      reviewCount: 351,
      reviews: [
        Review(
          userName: 'Omar F.',
          rating: 4,
          comment: 'Subtle tint, comfortable. My eyes thank me after work.',
          date: DateTime(2026, 4, 22),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Clear', 'Black', 'Tortoise']),
      ],
    ),
    Product(
      id: 'p19',
      name: 'Classic Denim Jacket',
      brand: 'UrbanWear',
      category: 'Fashion',
      description:
          'Structured denim jacket in medium-wash with button front, chest pockets and a slightly relaxed fit. A wardrobe staple.',
      price: 8000,
      originalPrice: 15000,
      images: [
        'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1543076499-a6133cb932fd?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 274,
      reviews: [
        Review(
          userName: 'Liam C.',
          rating: 5,
          comment: 'Perfect weight for spring evenings. Wash held up great.',
          date: DateTime(2026, 5, 6),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['S', 'M', 'L', 'XL']),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p20',
      name: 'Summer Floral Dress',
      brand: 'Bloom&Co',
      category: 'Fashion',
      description:
          'Flowy midi dress with a delicate floral print, adjustable straps and side pockets. Lightweight breathable viscose.',
      price: 8000,
      originalPrice: 15000,
      images: [
        'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 198,
      reviews: [
        Review(
          userName: 'Hannah W.',
          rating: 5,
          comment: 'Bought it in two colors, the fit is so flattering.',
          date: DateTime(2026, 6, 11),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Rose Print', 'Blue Print', 'Yellow Print']),
        ProductVariant(name: 'Size', options: ['XS', 'S', 'M', 'L']),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p21',
      name: 'Genuine Leather Belt',
      brand: 'LeatherLine',
      category: 'Fashion',
      description:
          'Full-grain leather belt with a brushed steel buckle. 35mm width that pairs with jeans, chinos and trousers.',
      price: 7837,
      originalPrice: 11197,
      images: [
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1624222247344-550fb60583dc?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 486,
      reviews: [
        Review(
          userName: 'George T.',
          rating: 4,
          comment: 'Aged beautifully over six months. Buckle is solid.',
          date: DateTime(2026, 4, 9),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'Brown', 'Tan']),
        ProductVariant(name: 'Size', options: ['30', '32', '34', '36', '38']),
      ],
    ),
    Product(
      id: 'p22',
      name: 'Wool Knit Beanie',
      brand: 'Bloom&Co',
      category: 'Fashion',
      description:
          'Chunky ribbed knit beanie in soft merino blend wool with a fold-over cuff. Keeps you cosy all winter.',
      price: 5317,
      originalPrice: 7557,
      images: [
        'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1579617460221-7f11e0c6b94f?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 132,
      reviews: [
        Review(
          userName: 'Zara B.',
          rating: 5,
          comment: 'So warm and the colour is exactly as pictured.',
          date: DateTime(2026, 1, 15),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Charcoal', 'Mustard', 'Burgundy']),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p23',
      name: 'Essential Cotton Tee (3-pack)',
      brand: 'UrbanWear',
      category: 'Fashion',
      description:
          'Three-pack of heavyweight 100% combed cotton tees with a classic crew neck. Pre-shrunk and wrinkle resistant.',
      price: 6997,
      originalPrice: 9797,
      images: [
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1622445275576-721325763afe?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1042,
      reviews: [
        Review(
          userName: 'Noah E.',
          rating: 5,
          comment: 'Best basic tees I have owned. Thick fabric that keeps its shape.',
          date: DateTime(2026, 6, 25),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['White/Black/Grey', 'Assorted']),
        ProductVariant(name: 'Size', options: ['S', 'M', 'L', 'XL', 'XXL']),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p24',
      name: 'Running Shorts with Liner',
      brand: 'AeroFit',
      category: 'Fashion',
      description:
          'Featherlight running shorts with a built-in liner, zip pocket and reflective details. Moisture-wicking fabric.',
      price: 8000,
      originalPrice: 12037,
      images: [
        'https://images.unsplash.com/photo-1591195853828-11db59a44f6b?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1556906781-9a412961c28c?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 289,
      reviews: [
        Review(
          userName: 'Kiran V.',
          rating: 4,
          comment: 'No chafing even on long runs. Zip pocket holds my key securely.',
          date: DateTime(2026, 5, 30),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'Navy', 'Red']),
        ProductVariant(name: 'Size', options: ['S', 'M', 'L', 'XL']),
      ],
    ),
    Product(
      id: 'p25',
      name: 'Chelsea Ankle Boots',
      brand: 'LeatherLine',
      category: 'Fashion',
      description:
          'Sleek Chelsea boots in premium leather with elastic side panels, pull tabs and a grippy rubber sole.',
      price: 4999,
      originalPrice: 10999,
      images: [
        'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1638247025967-b4e38f787b76?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1605733160314-4fc7dac4bb16?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 357,
      reviews: [
        Review(
          userName: 'Elena M.',
          rating: 5,
          comment: 'Comfortable from day one and they look way more expensive than they are.',
          date: DateTime(2026, 3, 4),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'Tan']),
        ProductVariant(name: 'Size', options: ['6', '7', '8', '9', '10', '11']),
      ],
      isFeatured: true,
    ),

    // ─── Home (10) ──────────────────────────────────────────────────────────
    Product(
      id: 'p4',
      name: 'Stainless Steel Water Bottle 1L',
      brand: 'HydraLife',
      category: 'Home',
      description:
          'Double-wall vacuum insulated bottle keeps drinks cold for 24h and hot for 12h. Leak-proof lid, fits car cup holders.',
      price: 6860,
      originalPrice: 9520,
      images: [
        'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1603988363607-e1e4a66962c6?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 2104,
      reviews: [
        Review(
          userName: 'Emily R.',
          rating: 5,
          comment: 'Ice cubes still there after 12 hours in the car. Worth every penny.',
          date: DateTime(2026, 7, 1),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Steel', 'Matte Black', 'Teal', 'Pink']),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p7',
      name: 'Scented Candle Set (3-pack)',
      brand: 'HearthHome',
      category: 'Home',
      description:
          'Hand-poured soy wax candles in Lavender, Sandalwood and Vanilla. 40+ hours burn time each. Eco-friendly packaging.',
      price: 8397,
      originalPrice: 12600,
      images: [
        'https://images.unsplash.com/photo-1602028915047-37269d1a73f7?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1603006905003-be475563bc59?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 523,
      reviews: [
        Review(
          userName: 'Nina P.',
          rating: 5,
          comment: 'The Sandalwood one is heavenly. My whole apartment smells amazing.',
          date: DateTime(2026, 6, 5),
        ),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p11',
      name: 'Ceramic Pour-Over Coffee Set',
      brand: 'HearthHome',
      category: 'Home',
      description:
          'Hand-glazed dripper, carafe and filter starter kit for the perfect slow coffee ritual at home.',
      price: 11760,
      originalPrice: 15400,
      images: [
        'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1514432324607-a09d9b4aefda?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 208,
      reviews: [
        Review(
          userName: 'Grace H.',
          rating: 4,
          comment: 'Beautiful set, makes a mean cup. The carafe is a bit delicate.',
          date: DateTime(2026, 3, 30),
        ),
      ],
    ),
    Product(
      id: 'p26',
      name: 'Memory Foam Pillow',
      brand: 'SlumberCo',
      category: 'Home',
      description:
          'Ergonomic memory foam pillow with cooling gel layer and adjustable loft. Relieves neck pain and stays cool all night.',
      price: 9237,
      originalPrice: 13997,
      images: [
        'https://images.unsplash.com/photo-1584100936595-c0654b55a2e2?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1631679706909-1844bbd07221?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 1567,
      reviews: [
        Review(
          userName: 'Rachel D.',
          rating: 5,
          comment: 'Neck pain gone in a week. The gel side really does stay cool.',
          date: DateTime(2026, 7, 5),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['Standard', 'Queen', 'King']),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p27',
      name: 'Bamboo Cutting Board Set',
      brand: 'HearthHome',
      category: 'Home',
      description:
          'Three eco-friendly bamboo boards in small, medium and large with juice grooves and non-slip edges. Built-in handles.',
      price: 7557,
      originalPrice: 10917,
      images: [
        'https://images.unsplash.com/photo-1588166524941-3bf61a9c41db?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1594226801341-41427b4e5c22?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 843,
      reviews: [
        Review(
          userName: 'James H.',
          rating: 5,
          comment: 'Beautiful grain and they wipe clean easily. No odours lingering.',
          date: DateTime(2026, 4, 26),
        ),
      ],
    ),
    Product(
      id: 'p28',
      name: 'Ultrasonic Aroma Diffuser',
      brand: 'HearthHome',
      category: 'Home',
      description:
          '400ml cool-mist diffuser with 7-colour ambient light, auto shut-off and a 10-hour runtime. Whisper quiet.',
      price: 6437,
      originalPrice: 9237,
      images: [
        'https://images.unsplash.com/photo-1602928321679-560bb453f190?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1616627561950-9f746e330187?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 689,
      reviews: [
        Review(
          userName: 'Sofia L.',
          rating: 5,
          comment: 'Runs all night quietly and the mist is really fine. Lovely ambiance.',
          date: DateTime(2026, 6, 14),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['White', 'Walnut']),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p29',
      name: 'Weighted Blanket 7kg',
      brand: 'SlumberCo',
      category: 'Home',
      description:
          '7kg weighted blanket with glass bead filling and a soft removable minky cover. Promotes deeper, calmer sleep.',
      price: 4999,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1616627561950-9f746e330187?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 421,
      reviews: [
        Review(
          userName: 'Daniel F.',
          rating: 5,
          comment: 'Feels like a hug. I fall asleep noticeably faster now.',
          date: DateTime(2026, 5, 19),
        ),
      ],
      variants: [
        ProductVariant(name: 'Weight', options: ['5kg', '7kg', '9kg']),
        ProductVariant(name: 'Color', options: ['Grey', 'Navy']),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p30',
      name: 'LED Desk Lamp',
      brand: 'LumenGlow',
      category: 'Home',
      description:
          'Dimmable LED desk lamp with 3 colour temperatures, USB charging port and a flexible gooseneck arm.',
      price: 7837,
      originalPrice: 11197,
      images: [
        'https://images.unsplash.com/photo-1507473885765-e6ed057ab6fe?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 312,
      reviews: [
        Review(
          userName: 'Oscar K.',
          rating: 4,
          comment: 'Bright enough for late-night study and the USB port is handy.',
          date: DateTime(2026, 3, 21),
        ),
      ],
    ),
    Product(
      id: 'p31',
      name: 'Dinnerware Set 16-piece',
      brand: 'HearthHome',
      category: 'Home',
      description:
          'Stoneware dinnerware set for four with dinner plates, side plates, bowls and mugs. Microwave and dishwasher safe.',
      price: 4999,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1600585152220-90363fe7e115?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 264,
      reviews: [
        Review(
          userName: 'Aisha M.',
          rating: 5,
          comment: 'Lovely rustic finish and nothing has chipped in months of daily use.',
          date: DateTime(2026, 6, 1),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Cream', 'Sage', 'Stone']),
      ],
    ),
    Product(
      id: 'p32',
      name: 'Indoor Plant Trio',
      brand: 'Verdant',
      category: 'Home',
      description:
          'Three low-maintenance houseplants — snake plant, pothos and zz plant — in ceramic pots with care guide included.',
      price: 10357,
      originalPrice: 13997,
      images: [
        'https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1459411552884-841db9b3cc2a?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1463320726281-696a485928c7?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 187,
      reviews: [
        Review(
          userName: 'Yasmin Q.',
          rating: 5,
          comment: 'Arrived healthy and the pots look great on my shelf.',
          date: DateTime(2026, 7, 12),
        ),
      ],
      isTrending: true,
    ),

    // ─── Beauty (10) ────────────────────────────────────────────────────────
    Product(
      id: 'p33',
      name: 'Vitamin C Brightening Serum',
      brand: 'GlowLab',
      category: 'Beauty',
      description:
          '15% vitamin C serum with hyaluronic acid and vitamin E. Brightens skin tone and fades dark spots in 4 weeks.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 1893,
      reviews: [
        Review(
          userName: 'Iqra Z.',
          rating: 5,
          comment: 'My dark spots visibly faded in a month. A little goes a long way.',
          date: DateTime(2026, 6, 22),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['15ml', '30ml']),
      ],
      isTrending: true,
      isFlashSale: true,
    ),
    Product(
      id: 'p34',
      name: 'Hydrating Sheet Mask (10-pack)',
      brand: 'GlowLab',
      category: 'Beauty',
      description:
          'Aloe and hyaluronic acid sheet masks that plump and hydrate in 15 minutes. Vegan, cruelty-free and alcohol-free.',
      price: 4197,
      originalPrice: 6437,
      images: [
        'https://images.unsplash.com/photo-1596755389378-c31d21fd1273?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1556228578-0d85b1a4d571?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 742,
      reviews: [
        Review(
          userName: 'Farah A.',
          rating: 4,
          comment: 'Super refreshing after long days. Skin feels bouncy afterwards.',
          date: DateTime(2026, 5, 8),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p35',
      name: 'Long-Lasting Matte Lipstick',
      brand: 'Velvette',
      category: 'Beauty',
      description:
          'Transfer-proof matte lipstick with 12-hour wear. Rich pigments in a comfortable non-drying formula.',
      price: 3637,
      originalPrice: 5317,
      images: [
        'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1599733594230-6b823276abcc?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 968,
      reviews: [
        Review(
          userName: 'Dana R.',
          rating: 5,
          comment: 'Survived lunch and coffee. The shade range is stunning.',
          date: DateTime(2026, 4, 30),
        ),
      ],
      variants: [
        ProductVariant(name: 'Shade', options: ['Ruby Red', 'Nude Rose', 'Berry', 'Coral']),
      ],
    ),
    Product(
      id: 'p36',
      name: 'Volumizing Shampoo & Conditioner',
      brand: 'LushTress',
      category: 'Beauty',
      description:
          'Sulfate-free duo with biotin and rice protein that adds body and shine to fine hair. Safe for coloured hair.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1535585209827-a15fcdbc4c2d?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1600951265741-542cebd17ae7?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1123,
      reviews: [
        Review(
          userName: 'Maya S.',
          rating: 5,
          comment: 'My hair finally has volume without feeling stripped.',
          date: DateTime(2026, 6, 30),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['250ml', '500ml']),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p37',
      name: 'Pro Makeup Brush Set (12pc)',
      brand: 'Velvette',
      category: 'Beauty',
      description:
          'Twelve vegan brushes with ultra-soft synthetic bristles for face, eyes and brows. Includes a travel pouch.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1522338151030-e1a54571a7d2?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 654,
      reviews: [
        Review(
          userName: 'Tara B.',
          rating: 5,
          comment: 'Blends like a dream and nothing sheds. Excellent value.',
          date: DateTime(2026, 5, 17),
        ),
      ],
    ),
    Product(
      id: 'p38',
      name: 'SPF 50 Sunscreen Gel',
      brand: 'GlowLab',
      category: 'Beauty',
      description:
          'Lightweight broad-spectrum SPF 50+ gel that dries clear with zero white cast. Water resistant and oil-free.',
      price: 4757,
      originalPrice: 6997,
      images: [
        'https://images.unsplash.com/photo-1556228578-0d85b1a4d571?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1571781926291-c477ebfd024b?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 1345,
      reviews: [
        Review(
          userName: 'Rimsha F.',
          rating: 5,
          comment: 'No white cast on my skin tone. Wears beautifully under makeup.',
          date: DateTime(2026, 7, 8),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['50ml', '100ml']),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p39',
      name: 'Gel Nail Polish Set (6-colour)',
      brand: 'Velvette',
      category: 'Beauty',
      description:
          'Long-lasting gel polish set with six trendy shades, chip-resistant and curing under a UV/LED lamp.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1604654894610-df63bc536371?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1519014816548-bf5fe0590565?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 487,
      reviews: [
        Review(
          userName: 'Leena K.',
          rating: 4,
          comment: 'Two weeks of wear without chips. Colours are beautiful.',
          date: DateTime(2026, 4, 12),
        ),
      ],
    ),
    Product(
      id: 'p40',
      name: 'Gentle Facial Cleanser',
      brand: 'GlowLab',
      category: 'Beauty',
      description:
          'pH-balanced gel cleanser with green tea and niacinamide. Removes makeup and impurities without stripping skin.',
      price: 4477,
      originalPrice: 6437,
      images: [
        'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1611930022073-b7a4ba5fcccd?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 821,
      reviews: [
        Review(
          userName: 'Anum S.',
          rating: 5,
          comment: 'Gentle enough for my sensitive skin. Cleanses without tightness.',
          date: DateTime(2026, 3, 25),
        ),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p41',
      name: 'Eau de Toilette 50ml',
      brand: 'Aromatica',
      category: 'Beauty',
      description:
          'Fresh floral-fruity scent with notes of bergamot, jasmine and sandalwood. Long-lasting everyday fragrance.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1541643600914-78b084683601?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1588405748880-12d1d2a59f75?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 936,
      reviews: [
        Review(
          userName: 'Nadia H.',
          rating: 5,
          comment: 'Lasts all day at work. Compliments every single time.',
          date: DateTime(2026, 6, 9),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['30ml', '50ml', '100ml']),
      ],
    ),
    Product(
      id: 'p42',
      name: 'Ionic Hair Dryer',
      brand: 'LushTress',
      category: 'Beauty',
      description:
          '2200W ionic dryer with 3 heat and 2 speed settings, cool-shot button and concentrator nozzle. Frizz-free finish.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1522338242992-e1a54571a7d2?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1585751119414-ef2636f8aede?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 578,
      reviews: [
        Review(
          userName: 'Sana M.',
          rating: 4,
          comment: 'Dries my thick hair fast and leaves it noticeably smoother.',
          date: DateTime(2026, 5, 2),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'Rose Gold']),
      ],
      isFlashSale: true,
    ),

    // ─── Sports (10) ────────────────────────────────────────────────────────
    Product(
      id: 'p9',
      name: 'Yoga Mat Pro 6mm',
      brand: 'FlexFlow',
      category: 'Sports',
      description:
          'High-density TPE mat with dual texture, alignment lines and carry strap. Non-slip in both dry and sweaty conditions.',
      price: 6000,
      originalPrice: 10000,
      images: [
        'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1120,
      reviews: [
        Review(
          userName: 'Lily T.',
          rating: 5,
          comment: 'No slipping at all in hot yoga. The alignment lines are a nice touch.',
          date: DateTime(2026, 5, 3),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Purple', 'Teal', 'Navy']),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p12',
      name: 'Backpack 28L Waterproof',
      brand: 'TrailMax',
      category: 'Sports',
      description:
          'Roll-top waterproof backpack with laptop sleeve (16"), side pockets, and breathable mesh back panel.',
      price: 4999,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1622260614153-03223fb72052?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 934,
      reviews: [
        Review(
          userName: 'Kevin A.',
          rating: 5,
          comment: 'Rode out a full downpour with my laptop inside. Zero leaks.',
          date: DateTime(2026, 2, 25),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'Olive', 'Sand']),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p43',
      name: 'Adjustable Dumbbell Set 20kg',
      brand: 'PowerCore',
      category: 'Sports',
      description:
          'Space-saving adjustable dumbbell pair from 2.5kg to 20kg with a secure twist-lock mechanism and storage tray.',
      price: 6000,
      originalPrice: 10000,
      images: [
        'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 534,
      reviews: [
        Review(
          userName: 'Bilal K.',
          rating: 5,
          comment: 'Replaces a whole rack in my tiny apartment gym. Quick to adjust.',
          date: DateTime(2026, 6, 26),
        ),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p44',
      name: 'Resistance Bands Set',
      brand: 'FlexFlow',
      category: 'Sports',
      description:
          'Five latex resistance bands from light to heavy with handles, door anchor and carry bag. Full-body training kit.',
      price: 6000,
      originalPrice: 8957,
      images: [
        'https://images.unsplash.com/photo-1598289431512-b97b0917affc?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 776,
      reviews: [
        Review(
          userName: 'Carla M.',
          rating: 4,
          comment: 'Great variety of resistance. The door anchor holds firm.',
          date: DateTime(2026, 4, 15),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p45',
      name: 'Trail Running Shoes',
      brand: 'AeroFit',
      category: 'Sports',
      description:
          'Aggressive-grip trail shoes with responsive foam midsole, rock plate and water-repellent upper. Built for off-road miles.',
      price: 4999,
      originalPrice: 10000,
      images: [
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 413,
      reviews: [
        Review(
          userName: 'Mateo R.',
          rating: 5,
          comment: 'Grips wet rocks confidently. Comfortable straight out of the box.',
          date: DateTime(2026, 5, 24),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['8', '9', '10', '11', '12', '13']),
        ProductVariant(name: 'Color', options: ['Blue', 'Orange', 'Black']),
      ],
      isFeatured: true,
      isTrending: true,
    ),
    Product(
      id: 'p46',
      name: 'Cycling Helmet',
      brand: 'TrailMax',
      category: 'Sports',
      description:
          'Ventilated road cycling helmet with 26 air vents, dial-fit adjustment and MIPS-style liner. Weighs only 260g.',
      price: 6000,
      originalPrice: 10000,
      images: [
        'https://images.unsplash.com/photo-1557803175-2f09e4d0e62c?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1511994298241-608e28f14fde?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 289,
      reviews: [
        Review(
          userName: 'Viktor S.',
          rating: 5,
          comment: 'Cool on climbs and disappears on your head. Great fit system.',
          date: DateTime(2026, 3, 18),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['S/M', 'M/L', 'L/XL']),
        ProductVariant(name: 'Color', options: ['Matte Black', 'White', 'Red']),
      ],
    ),
    Product(
      id: 'p47',
      name: 'Sports Water Bottle 750ml',
      brand: 'HydraLife',
      category: 'Sports',
      description:
          'BPA-free squeezable sports bottle with a leak-proof flip cap, carry loop and measurement markings.',
      price: 3357,
      originalPrice: 4757,
      images: [
        'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1609525251443-429ed7595a0a?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 1129,
      reviews: [
        Review(
          userName: 'Jenny L.',
          rating: 4,
          comment: 'Easy to squeeze mid-run and the cap has never leaked in my bag.',
          date: DateTime(2026, 6, 8),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Blue', 'Green', 'Pink', 'Black']),
      ],
    ),
    Product(
      id: 'p48',
      name: 'Speed Jump Rope',
      brand: 'PowerCore',
      category: 'Sports',
      description:
          'Ball-bearing speed rope with adjustable steel cable and ergonomic aluminium handles. Smooth 360° spins.',
      price: 3917,
      originalPrice: 5597,
      images: [
        'https://images.unsplash.com/photo-1434608519344-49d77a699e1d?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1517344368193-41552b6ad3f5?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 654,
      reviews: [
        Review(
          userName: 'Amir J.',
          rating: 5,
          comment: 'So smooth and the length adjustment is easy. Best cardio investment.',
          date: DateTime(2026, 5, 11),
        ),
      ],
    ),
    Product(
      id: 'p49',
      name: 'Foam Roller 45cm',
      brand: 'FlexFlow',
      category: 'Sports',
      description:
          'High-density EVA foam roller with a textured surface for deep tissue massage and improved recovery.',
      price: 6000,
      originalPrice: 9797,
      images: [
        'https://images.unsplash.com/photo-1599058945522-28d584b6f0ff?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1518611012118-696072aa579a?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 398,
      reviews: [
        Review(
          userName: 'Kim S.',
          rating: 4,
          comment: 'Firm enough to work out knots but comfortable to start with.',
          date: DateTime(2026, 4, 20),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'Purple']),
      ],
    ),
    Product(
      id: 'p50',
      name: 'Adjustable Kettlebell 12kg',
      brand: 'PowerCore',
      category: 'Sports',
      description:
          'Adjustable kettlebell with weight plates from 6kg to 12kg, ergonomic handle and non-slip base.',
      price: 6000,
      originalPrice: 10000,
      images: [
        'https://images.unsplash.com/photo-1517963879433-6ad2b056d712?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1526506118085-60ce8714f8c5?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 245,
      reviews: [
        Review(
          userName: 'Sam T.',
          rating: 5,
          comment: 'The adjustable design saves so much space. Feels balanced in swings.',
          date: DateTime(2026, 6, 3),
        ),
      ],
      isTrending: true,
    ),

    // ─── Toys (10) ──────────────────────────────────────────────────────────
    Product(
      id: 'p51',
      name: 'Building Blocks Set 500pc',
      brand: 'PlayNest',
      category: 'Toys',
      description:
          'Classic building blocks set with 500 colourful pieces, base plates and an idea booklet. Compatible with major brands.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1587654780291-39c9404d7dd0?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 1567,
      reviews: [
        Review(
          userName: 'Peter W.',
          rating: 5,
          comment: 'My kids build for hours. Pieces snap together perfectly.',
          date: DateTime(2026, 7, 2),
        ),
      ],
      variants: [
        ProductVariant(name: 'Theme', options: ['Classic', 'Space', 'City']),
      ],
      isFeatured: true,
      isTrending: true,
    ),
    Product(
      id: 'p52',
      name: 'RC Stunt Car',
      brand: 'TurboKids',
      category: 'Toys',
      description:
          '1:16 scale remote control car with 360° flips, full-proportional steering and 25-minute runtime. Includes rechargeable battery.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1594787318286-3d835c1d207f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1581235707262-8a0176c53d26?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 823,
      reviews: [
        Review(
          userName: 'Leo B.',
          rating: 5,
          comment: 'Survived a lot of abuse from my son. The flips are hilarious.',
          date: DateTime(2026, 6, 13),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p53',
      name: 'Plush Teddy Bear 40cm',
      brand: 'SnuggleSoft',
      category: 'Toys',
      description:
          'Ultra-soft plush teddy bear with embroidered features and a bean-filled bottom so it sits up. Safe for all ages.',
      price: 5000,
      originalPrice: 6997,
      images: [
        'https://images.unsplash.com/photo-1559715541-e53c572073aa?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1562040506-a9b33da1e4ec?w=800&h=800&fit=crop',
      ],
      rating: 4.9,
      reviewCount: 2345,
      reviews: [
        Review(
          userName: 'Emma K.',
          rating: 5,
          comment: 'So soft and well made. My daughter refuses to sleep without it.',
          date: DateTime(2026, 5, 16),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Brown', 'Cream', 'Pink']),
      ],
    ),
    Product(
      id: 'p54',
      name: 'Jigsaw Puzzle 1000pc',
      brand: 'BrainBox',
      category: 'Toys',
      description:
          'Premium 1000-piece puzzle with a vibrant illustrated landscape. Thick pieces with a matte finish. 70×50cm when complete.',
      price: 5000,
      originalPrice: 7837,
      images: [
        'https://images.unsplash.com/photo-1606503153255-59d8b8b82176?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1609865042691-a485b2dc5c6b?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 689,
      reviews: [
        Review(
          userName: 'Clara N.',
          rating: 5,
          comment: 'Great print quality and satisfying click-fit pieces.',
          date: DateTime(2026, 4, 27),
        ),
      ],
      variants: [
        ProductVariant(name: 'Design', options: ['Landscape', 'City Skyline', 'Ocean']),
      ],
    ),
    Product(
      id: 'p55',
      name: 'Superhero Action Figure',
      brand: 'HeroForge',
      category: 'Toys',
      description:
          'Highly articulated 15cm action figure with 22 points of movement, interchangeable hands and a display stand.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1608889335941-32ac5f405744?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1612544448445-b823006c5838?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 754,
      reviews: [
        Review(
          userName: 'Jacob M.',
          rating: 5,
          comment: 'Poses brilliantly and the paintwork is clean.',
          date: DateTime(2026, 3, 9),
        ),
      ],
      variants: [
        ProductVariant(name: 'Character', options: ['Blaze', 'Vortex', 'Steelheart']),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p56',
      name: 'Strategy Board Game',
      brand: 'BrainBox',
      category: 'Toys',
      description:
          'Award-winning strategy game for 2-6 players. Build, trade and conquer in about 45 minutes. Ages 10+.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1611371805429-8b5c1b2c34ba?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1569025690938-a00729c9e1f9?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 1120,
      reviews: [
        Review(
          userName: 'Theo A.',
          rating: 5,
          comment: 'Game night favourite. Every play feels different.',
          date: DateTime(2026, 6, 19),
        ),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p57',
      name: 'Speed Cube 3x3',
      brand: 'BrainBox',
      category: 'Toys',
      description:
          'Magnetic speed cube with a smooth corner-cutting mechanism and adjustable tension. Lubricated and ready to race.',
      price: 4197,
      originalPrice: 6157,
      images: [
        'https://images.unsplash.com/photo-1579541814924-49fef17c5be5?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1567361808960-dec9cb578182?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 1342,
      reviews: [
        Review(
          userName: 'Ryan D.',
          rating: 5,
          comment: 'Incredibly smooth. Knocked 10 seconds off my PB instantly.',
          date: DateTime(2026, 5, 29),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Classic', 'Black', 'Translucent']),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p58',
      name: 'Toy Kitchen Set',
      brand: 'PlayNest',
      category: 'Toys',
      description:
          'Compact wooden play kitchen with stove, sink, oven and 12 accessories. Encourages imaginative role play.',
      price: 4999,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1555459858-0f68d766b9ff?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 456,
      reviews: [
        Review(
          userName: 'Sophie H.',
          rating: 5,
          comment: 'Sturdy and adorable. My daughter cooks for us every day.',
          date: DateTime(2026, 4, 5),
        ),
      ],
    ),
    Product(
      id: 'p59',
      name: 'Construction Truck Set',
      brand: 'TurboKids',
      category: 'Toys',
      description:
          'Set of four die-cast construction trucks — dump truck, excavator, bulldozer and crane — with moving parts.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1591637333184-19aa84b3e01f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1566576782887-0f8b0e79bed1?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 613,
      reviews: [
        Review(
          userName: 'Owen C.',
          rating: 5,
          comment: 'Solid metal trucks. The kids love the working crane.',
          date: DateTime(2026, 6, 6),
        ),
      ],
    ),
    Product(
      id: 'p60',
      name: 'Mini Piano Keyboard',
      brand: 'MelodyMates',
      category: 'Toys',
      description:
          '37-key mini keyboard with demo songs, animal sounds and a built-in microphone. 4 AA batteries, ages 3+.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1520523839897-bd0b52f945a0?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1513883049090-d0b7439799bf?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 388,
      reviews: [
        Review(
          userName: 'Isla G.',
          rating: 4,
          comment: 'Great first keyboard. Sound quality is decent for the price.',
          date: DateTime(2026, 2, 28),
        ),
      ],
    ),

    // ─── Books (10) ─────────────────────────────────────────────────────────
    Product(
      id: 'p61',
      name: 'The Silent Horizon',
      brand: 'WordHaven',
      category: 'Books',
      description:
          'Bestselling literary novel about a lighthouse keeper and the secrets of a vanished fishing town. 384 pages, paperback.',
      price: 4000,
      originalPrice: 6000,
      images: [
        'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 3211,
      reviews: [
        Review(
          userName: 'Alice M.',
          rating: 5,
          comment: 'Could not put it down. The ending left me speechless.',
          date: DateTime(2026, 7, 3),
        ),
      ],
      variants: [
        ProductVariant(name: 'Format', options: ['Paperback', 'Hardcover', 'eBook']),
      ],
      isFeatured: true,
      isTrending: true,
    ),
    Product(
      id: 'p62',
      name: 'Everyday Cooking Made Easy',
      brand: 'ChefPress',
      category: 'Books',
      description:
          '120 simple, delicious weeknight recipes with full-colour photos, meal plans and pantry tips for busy cooks.',
      price: 4000,
      originalPrice: 6000,
      images: [
        'https://images.unsplash.com/photo-1589998059171-988d887df646?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1466637574441-749b8f19452f?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 1876,
      reviews: [
        Review(
          userName: 'Martha S.',
          rating: 5,
          comment: 'Every recipe I have tried is a winner. Gorgeous photos too.',
          date: DateTime(2026, 5, 20),
        ),
      ],
    ),
    Product(
      id: 'p63',
      name: 'Habits for Success',
      brand: 'WordHaven',
      category: 'Books',
      description:
          'Practical guide to building lasting habits, beating procrastination and designing your ideal daily routine.',
      price: 4000,
      originalPrice: 6000,
      images: [
        'https://images.unsplash.com/photo-1531988042231-d35a3cb30e93?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 2432,
      reviews: [
        Review(
          userName: 'Ben T.',
          rating: 5,
          comment: 'Actionable from chapter one. I actually stuck with the system.',
          date: DateTime(2026, 6, 21),
        ),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p64',
      name: 'Stellar Dawn',
      brand: 'NovaPress',
      category: 'Books',
      description:
          'Epic sci-fi saga of humanity\'s first interstellar colony and the signal from beyond the void. 512 pages.',
      price: 4000,
      originalPrice: 6000,
      images: [
        'https://images.unsplash.com/photo-1531988042231-d35a3cb30e93?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 1564,
      reviews: [
        Review(
          userName: 'Nathan F.',
          rating: 5,
          comment: 'World-building is incredible. The plot twists hit hard.',
          date: DateTime(2026, 4, 8),
        ),
      ],
      variants: [
        ProductVariant(name: 'Format', options: ['Paperback', 'Hardcover', 'eBook']),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p65',
      name: 'The Art of Mindfulness',
      brand: 'CalmPages',
      category: 'Books',
      description:
          'Gentle daily practices, meditations and journaling prompts to reduce stress and live more present.',
      price: 4000,
      originalPrice: 6000,
      images: [
        'https://images.unsplash.com/photo-1476275466078-4007374efbbe?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 1987,
      reviews: [
        Review(
          userName: 'Priya R.',
          rating: 5,
          comment: 'A calming read with exercises that actually fit into a busy day.',
          date: DateTime(2026, 6, 27),
        ),
      ],
    ),
    Product(
      id: 'p66',
      name: 'Bedtime Story Collection',
      brand: 'CalmPages',
      category: 'Books',
      description:
          'Forty heart-warming short stories with beautiful illustrations, perfect for ages 3-7. Hardback edition.',
      price: 4000,
      originalPrice: 6000,
      images: [
        'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800&h=800&fit=crop',
      ],
      rating: 4.9,
      reviewCount: 1123,
      reviews: [
        Review(
          userName: 'Laura W.',
          rating: 5,
          comment: 'My twins request three stories a night. Lovely illustrations.',
          date: DateTime(2026, 3, 12),
        ),
      ],
    ),
    Product(
      id: 'p67',
      name: 'Illustrated World Atlas',
      brand: 'NovaPress',
      category: 'Books',
      description:
          'Large-format atlas with 200+ detailed maps, country profiles, flags and fascinating geography facts.',
      price: 4000,
      originalPrice: 6000,
      images: [
        'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 867,
      reviews: [
        Review(
          userName: 'Robert J.',
          rating: 5,
          comment: 'Beautifully produced. My kids pore over it for hours.',
          date: DateTime(2026, 5, 5),
        ),
      ],
    ),
    Product(
      id: 'p68',
      name: 'The Midnight Files',
      brand: 'NovaPress',
      category: 'Books',
      description:
          'Gripping mystery-thriller following a detective who receives case files from the future. 400 pages, page-turner.',
      price: 4000,
      originalPrice: 6000,
      images: [
        'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1421,
      reviews: [
        Review(
          userName: 'Karen D.',
          rating: 4,
          comment: 'Twisty and fast. I finished it in a weekend.',
          date: DateTime(2026, 6, 10),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p69',
      name: 'Coding Adventures for Kids',
      brand: 'WordHaven',
      category: 'Books',
      description:
          'Fun, illustrated introduction to programming with 20 hands-on projects using block coding. Ages 8-12.',
      price: 4000,
      originalPrice: 6000,
      images: [
        'https://images.unsplash.com/photo-1515879218367-8466d910auj2?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 534,
      reviews: [
        Review(
          userName: 'Arun P.',
          rating: 5,
          comment: 'My daughter built her first game in a week. Brilliant guide.',
          date: DateTime(2026, 4, 3),
        ),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p70',
      name: 'Echoes of the Heart',
      brand: 'CalmPages',
      category: 'Books',
      description:
          'Award-winning poetry collection exploring love, loss and hope across four seasons. Pocket-sized hardcover.',
      price: 3637,
      originalPrice: 5037,
      images: [
        'https://images.unsplash.com/photo-1476275466078-4007374efbbe?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 678,
      reviews: [
        Review(
          userName: 'Grace A.',
          rating: 5,
          comment: 'Tucked it in my bag and read one poem every morning. Lovely.',
          date: DateTime(2026, 2, 14),
        ),
      ],
    ),

    // ─── Grocery (10) ───────────────────────────────────────────────────────
    Product(
      id: 'p71',
      name: 'Organic Coffee Beans 1kg',
      brand: 'FreshFields',
      category: 'Grocery',
      description:
          'Medium-roast 100% Arabica whole beans with notes of chocolate and hazelnut. Single-origin, fair-trade certified.',
      price: 3000,
      originalPrice: 5000,
      images: [
        'https://images.unsplash.com/photo-1447933601403-0c6688de566e?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1559056199-644a0c2768f4?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 2341,
      reviews: [
        Review(
          userName: 'Marco V.',
          rating: 5,
          comment: 'Easily the best beans I have bought online. Rich crema.',
          date: DateTime(2026, 7, 6),
        ),
      ],
      variants: [
        ProductVariant(name: 'Grind', options: ['Whole Beans', 'Coarse', 'Medium', 'Fine']),
      ],
      isFeatured: true,
      isTrending: true,
    ),
    Product(
      id: 'p72',
      name: 'Extra Virgin Olive Oil 750ml',
      brand: 'FreshFields',
      category: 'Grocery',
      description:
          'Cold-pressed first harvest olive oil with a fruity, peppery finish. Ideal for dressings and finishing dishes.',
      price: 3000,
      originalPrice: 5000,
      images: [
        'https://images.unsplash.com/photo-1474979266404-7f28f3e05887?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1476124369491-e7addf5db371?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 1567,
      reviews: [
        Review(
          userName: 'Giulia B.',
          rating: 5,
          comment: 'Tastes like the ones from my hometown. So fresh.',
          date: DateTime(2026, 5, 31),
        ),
      ],
    ),
    Product(
      id: 'p73',
      name: 'Premium Green Tea (100 bags)',
      brand: 'ZenLeaf',
      category: 'Grocery',
      description:
          'Hand-picked sencha green tea in 100 individually wrapped bags. Rich in antioxidants with a smooth, grassy taste.',
      price: 3000,
      originalPrice: 4757,
      images: [
        'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1893,
      reviews: [
        Review(
          userName: 'Hana K.',
          rating: 5,
          comment: 'Smooth and never bitter. My afternoon ritual.',
          date: DateTime(2026, 6, 4),
        ),
      ],
    ),
    Product(
      id: 'p74',
      name: 'Dark Chocolate 85% (3-pack)',
      brand: 'CocoaCraft',
      category: 'Grocery',
      description:
          'Intense 85% dark chocolate bars with single-origin cacao. No artificial additives, suitable for vegans.',
      price: 2797,
      originalPrice: 4197,
      images: [
        'https://images.unsplash.com/photo-1606312619070-d48b4c652a52?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1548907040-4baa42d10919?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 987,
      reviews: [
        Review(
          userName: 'Tom H.',
          rating: 5,
          comment: 'Bold, dark and satisfying. One square is enough.',
          date: DateTime(2026, 4, 11),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p75',
      name: 'Raw Almonds 500g',
      brand: 'NutNest',
      category: 'Grocery',
      description:
          'Whole natural almonds, unsalted and unroasted. A crunchy, protein-packed snack straight from the source.',
      price: 2517,
      originalPrice: 3637,
      images: [
        'https://images.unsplash.com/photo-1508061253366-f7da16e6c435?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1536590493107-3d3ce3a04180?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1456,
      reviews: [
        Review(
          userName: 'Amelie F.',
          rating: 4,
          comment: 'Fresh and crunchy, great value for the quantity.',
          date: DateTime(2026, 5, 25),
        ),
      ],
    ),
    Product(
      id: 'p76',
      name: 'Pure Wildflower Honey 500g',
      brand: 'BeeJoy',
      category: 'Grocery',
      description:
          'Raw unfiltered honey from wildflower meadows. Naturally crystallising with a delicate floral aroma.',
      price: 3000,
      originalPrice: 4477,
      images: [
        'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1471943311424-646960669fbc?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 1234,
      reviews: [
        Review(
          userName: 'Nina G.',
          rating: 5,
          comment: 'You can taste the flowers. The best honey I have had.',
          date: DateTime(2026, 6, 15),
        ),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p77',
      name: 'Granola with Berries 750g',
      brand: 'NutNest',
      category: 'Grocery',
      description:
          'Crunchy oat granola baked with honey, almonds and dried berries. No refined sugar, high in fibre.',
      price: 2237,
      originalPrice: 3217,
      images: [
        'https://images.unsplash.com/photo-1517093157656-b9eccef91cb1?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1490474418585-ba9bad8fd0ea?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 876,
      reviews: [
        Review(
          userName: 'Jack L.',
          rating: 4,
          comment: 'Perfect with yogurt. Great crunch and generous berries.',
          date: DateTime(2026, 3, 22),
        ),
      ],
    ),
    Product(
      id: 'p78',
      name: 'Basmati Rice 5kg',
      brand: 'FreshFields',
      category: 'Grocery',
      description:
          'Aged premium basmati rice with long, fluffy grains and a distinct aroma. Perfect for biryani and pilaf.',
      price: 3000,
      originalPrice: 5000,
      images: [
        'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1536304993881-ff6e9eefa2a8?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 2654,
      reviews: [
        Review(
          userName: 'Ravi S.',
          rating: 5,
          comment: 'Fragrant and each grain stays separate. My biryani has never been better.',
          date: DateTime(2026, 7, 10),
        ),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p79',
      name: 'Italian Penne Pasta 1kg',
      brand: 'CocoaCraft',
      category: 'Grocery',
      description:
          'Bronze-cut penne from durum wheat, slow dried for perfect texture and sauce holding. 100% Italian.',
      price: 1397,
      originalPrice: 2097,
      images: [
        'https://images.unsplash.com/photo-1551462147-ff29053bfc14?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1102,
      reviews: [
        Review(
          userName: 'Sophia C.',
          rating: 5,
          comment: 'The texture difference is real. Sauces cling beautifully.',
          date: DateTime(2026, 4, 29),
        ),
      ],
    ),
    Product(
      id: 'p80',
      name: 'Coconut Water 6-pack',
      brand: 'ZenLeaf',
      category: 'Grocery',
      description:
          'Naturally hydrating pure coconut water with no added sugar, in six 330ml eco-packs. Potassium-rich refreshment.',
      price: 3000,
      originalPrice: 5000,
      images: [
        'https://images.unsplash.com/photo-1536659498355-d0a743d5c2f5?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1525385133512-2f3bdd039054?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 934,
      reviews: [
        Review(
          userName: 'Diego M.',
          rating: 4,
          comment: 'Tastes fresh, not watered down. Great after workouts.',
          date: DateTime(2026, 6, 1),
        ),
      ],
      isFlashSale: true,
    ),

    // ─── Additional High-Discount Products (15+) ─────────────────────────────
    Product(
      id: 'p81',
      name: 'Portable Bluetooth Speaker',
      brand: 'SoundMax',
      category: 'Electronics',
      description:
          'Compact waterproof speaker with 360° sound and 12h battery. Perfect for travel.',
      price: 6997,
      originalPrice: 16797,
      images: [
        'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1589003077984-894e133dabab?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 876,
      reviews: [
        Review(
          userName: 'Leo K.',
          rating: 5,
          comment: 'Surprisingly loud for the size. Beach trips made better.',
          date: DateTime(2026, 5, 14),
        ),
      ],
      isFlashSale: true,
      isTrending: true,
    ),
    Product(
      id: 'p82',
      name: 'Stainless Steel Cookware Set',
      brand: 'KitchenPro',
      category: 'Home',
      description:
          '10-piece induction-ready cookware set with tempered glass lids and non-stick coating.',
      price: 4999,
      originalPrice: 14999,
      images: [
        'https://images.unsplash.com/photo-1584990347449-a5d9eb90003b?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1556906781-9a412961c28c?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 543,
      reviews: [
        Review(
          userName: 'Maria L.',
          rating: 5,
          comment: 'Heats evenly and the non-stick is still going strong after a year.',
          date: DateTime(2026, 4, 18),
        ),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p83',
      name: 'Men\'s Slim-Fit Chinos',
      brand: 'UrbanWear',
      category: 'Fashion',
      description:
          'Stretch cotton chinos with a modern slim fit. Wrinkle-resistant and machine washable.',
      price: 8000,
      originalPrice: 15000,
      images: [
        'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 321,
      reviews: [
        Review(
          userName: 'James R.',
          rating: 4,
          comment: 'Great fit and the stretch is very comfortable.',
          date: DateTime(2026, 6, 22),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Navy', 'Khaki', 'Black', 'Olive']),
        ProductVariant(name: 'Size', options: ['30', '32', '34', '36']),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p84',
      name: 'Electric Kettle 1.7L',
      brand: 'KitchenPro',
      category: 'Home',
      description:
          'BPA-free electric kettle with boil-dry protection and 360° swivel base.',
      price: 5597,
      originalPrice: 12597,
      images: [
        'https://images.unsplash.com/photo-1570968915860-54d5c301fa9f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1123,
      reviews: [
        Review(
          userName: 'Anna S.',
          rating: 5,
          comment: 'Boils water in under 3 minutes. Very quiet.',
          date: DateTime(2026, 5, 9),
        ),
      ],
      isFlashSale: true,
      isTrending: true,
    ),
    Product(
      id: 'p85',
      name: 'Wireless Earbuds Sport',
      brand: 'SoundMax',
      category: 'Electronics',
      description:
          'Sweat-proof wireless earbuds with ear hooks and 20h total playtime. Perfect for workouts.',
      price: 8397,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1590658268037-6bf12f032f55?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1572569511254-d8f925fe2cbb?w=800&h=800&fit=crop',
      ],
      rating: 4.3,
      reviewCount: 654,
      reviews: [
        Review(
          userName: 'Chris P.',
          rating: 4,
          comment: 'Stay in place during runs and the sound is decent.',
          date: DateTime(2026, 7, 1),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Black', 'Green', 'Orange']),
      ],
    ),
    Product(
      id: 'p86',
      name: 'Yoga Block Set (2-pack)',
      brand: 'FlexFlow',
      category: 'Sports',
      description:
          'High-density EVA foam yoga blocks with non-slip surface for support and alignment.',
      price: 4197,
      originalPrice: 9797,
      images: [
        'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 423,
      reviews: [
        Review(
          userName: 'Sophie M.',
          rating: 5,
          comment: 'Firm and stable. Great for deeper stretches.',
          date: DateTime(2026, 3, 14),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p87',
      name: 'Robot Vacuum Cleaner',
      brand: 'HomeTech',
      category: 'Home',
      description:
          'Smart robot vacuum with LiDAR navigation, app control and 180min runtime. Auto-charging.',
      price: 6999,
      originalPrice: 14999,
      images: [
        'https://images.unsplash.com/photo-1558317374-067fb5f30001?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1585412727339-54e4bae3bbf9?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 2341,
      reviews: [
        Review(
          userName: 'David K.',
          rating: 5,
          comment: 'Maps my apartment perfectly and avoids obstacles.',
          date: DateTime(2026, 6, 30),
        ),
      ],
      isFeatured: true,
      isTrending: true,
    ),
    Product(
      id: 'p88',
      name: 'Matte Liquid Lipstick Set',
      brand: 'Velvette',
      category: 'Beauty',
      description:
          'Six long-wearing matte liquid lipsticks in trendy shades. Lightweight and non-drying.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1599733594230-6b823276abcc?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 876,
      reviews: [
        Review(
          userName: 'Priya S.',
          rating: 5,
          comment: 'Beautiful shades and they really do last all day.',
          date: DateTime(2026, 5, 22),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p89',
      name: 'Electric Toothbrush',
      brand: 'SmileCare',
      category: 'Beauty',
      description:
          'Sonic electric toothbrush with 5 modes, 2-minute timer and 4 replacement heads.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1559590648-2864f24a1c3a?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1588776814546-1ffcf47267a5?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 1534,
      reviews: [
        Review(
          userName: 'Tom H.',
          rating: 5,
          comment: 'My dentist noticed the difference after two weeks.',
          date: DateTime(2026, 4, 5),
        ),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p90',
      name: 'Wireless Charging Pad',
      brand: 'VoltEdge',
      category: 'Electronics',
      description:
          '15W fast wireless charger compatible with all Qi devices. Sleek aluminium design.',
      price: 4197,
      originalPrice: 11197,
      images: [
        'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1609081219090-a6d81d3085bf?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 765,
      reviews: [
        Review(
          userName: 'Nina R.',
          rating: 4,
          comment: 'Charges fast and looks great on my desk.',
          date: DateTime(2026, 6, 11),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p91',
      name: 'Leather Crossbody Bag',
      brand: 'LeatherLine',
      category: 'Fashion',
      description:
          'Genuine leather crossbody bag with adjustable strap and multiple compartments.',
      price: 8000,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 432,
      reviews: [
        Review(
          userName: 'Emma T.',
          rating: 5,
          comment: 'Beautiful leather and perfect size for everyday.',
          date: DateTime(2026, 5, 30),
        ),
      ],
      variants: [
        ProductVariant(name: 'Color', options: ['Brown', 'Black', 'Tan']),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p92',
      name: 'Smart LED Light Bulbs (4-pack)',
      brand: 'LumenGlow',
      category: 'Home',
      description:
          'WiFi-enabled RGBW smart bulbs with voice control, 16 million colours and scheduling.',
      price: 8397,
      originalPrice: 19597,
      images: [
        'https://images.unsplash.com/photo-1565814636199-ae8133055c1c?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1507473885765-e6ed057ab6bb?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 987,
      reviews: [
        Review(
          userName: 'Oscar M.',
          rating: 5,
          comment: 'Setup was easy and colours are vibrant.',
          date: DateTime(2026, 7, 2),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p93',
      name: 'Kids Watercolour Painting Set',
      brand: 'PlayNest',
      category: 'Toys',
      description:
          '48-colour watercolour set with brushes, pad and mixing palette. Non-toxic and washable.',
      price: 3637,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1460661419201-fd4cecdf8a8b?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 345,
      reviews: [
        Review(
          userName: 'Laura B.',
          rating: 5,
          comment: 'My kids love it. Colours are vivid and easy to wash off.',
          date: DateTime(2026, 4, 15),
        ),
      ],
    ),
    Product(
      id: 'p94',
      name: 'Gaming Chair Pro',
      brand: 'GameZone',
      category: 'Electronics',
      description:
          'Ergonomic racing-style gaming chair with lumbar support, 4D armrests and 180° recline.',
      price: 6999,
      originalPrice: 14999,
      images: [
        'https://images.unsplash.com/photo-1598550476439-6849545f041c?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 1876,
      reviews: [
        Review(
          userName: 'Alex J.',
          rating: 5,
          comment: 'Assembly took 20 mins. Super comfortable for long sessions.',
          date: DateTime(2026, 6, 8),
        ),
      ],
      isFeatured: true,
      isTrending: true,
    ),
    Product(
      id: 'p95',
      name: 'Insulated Lunch Bag',
      brand: 'FreshFields',
      category: 'Grocery',
      description:
          'Leak-proof insulated lunch bag with multiple pockets. Keeps food cold for 8+ hours.',
      price: 3000,
      originalPrice: 5000,
      images: [
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1578932750294-f5075e85f44a?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 654,
      reviews: [
        Review(
          userName: 'Grace H.',
          rating: 5,
          comment: 'Sturdy and spacious. Ice packs stay frozen until lunch.',
          date: DateTime(2026, 5, 17),
        ),
      ],
    ),
    Product(
      id: 'p96',
      name: 'Men\'s Running Jacket',
      brand: 'AeroFit',
      category: 'Sports',
      description:
          'Windproof and water-resistant running jacket with reflective details and breathable mesh.',
      price: 6000,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1551698618-1dfe5d97d256?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 234,
      reviews: [
        Review(
          userName: 'Ben T.',
          rating: 4,
          comment: 'Lightweight and keeps the wind out on morning runs.',
          date: DateTime(2026, 3, 20),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p97',
      name: 'Portable Bluetooth Speaker',
      brand: 'SoundMax',
      category: 'Electronics',
      description:
          'Compact waterproof speaker with 360° sound, 20-hour battery and built-in microphone.',
      price: 11197,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1589003077984-894e133dabab?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1234,
      reviews: [
        Review(
          userName: 'Sam K.',
          rating: 5,
          comment: 'Surprisingly loud for its size. Great for beach trips.',
          date: DateTime(2026, 5, 10),
        ),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p98',
      name: 'Stainless Steel Water Bottle',
      brand: 'HydroLife',
      category: 'Sports',
      description:
          'Triple-insulated 750ml bottle, keeps drinks cold 24hrs or hot 12hrs. BPA-free.',
      price: 5597,
      originalPrice: 10000,
      images: [
        'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1570831739435-6601aa3fa4fb?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 2100,
      reviews: [
        Review(
          userName: 'Mia R.',
          rating: 5,
          comment: 'Best water bottle I have ever owned. Stays cold all day.',
          date: DateTime(2026, 4, 22),
        ),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p99',
      name: 'Robot Vacuum Cleaner',
      brand: 'CleanBot',
      category: 'Home',
      description:
          'Smart robot vacuum with LiDAR mapping, app control and 180-minute runtime.',
      price: 8999,
      originalPrice: 14999,
      images: [
        'https://images.unsplash.com/photo-1558618666-fcd25c85f82e?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1585412727339-54e4bae3bbf9?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 876,
      reviews: [
        Review(
          userName: 'David L.',
          rating: 4,
          comment: 'Great navigation and suction. App could be smoother.',
          date: DateTime(2026, 6, 15),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p100',
      name: 'Organic Face Serum',
      brand: 'PureGlow',
      category: 'Beauty',
      description:
          'Vitamin C serum with hyaluronic acid. Brightens skin and reduces dark spots.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1611930022073-b7a4ba5fcccd?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 543,
      reviews: [
        Review(
          userName: 'Sophia T.',
          rating: 5,
          comment: 'My skin glows after two weeks. Love this serum!',
          date: DateTime(2026, 5, 5),
        ),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p101',
      name: 'Men\'s Casual Shirt',
      brand: 'UrbanThread',
      category: 'Fashion',
      description:
          'Premium cotton casual shirt with a modern fit. Available in 8 colours.',
      price: 8000,
      originalPrice: 15000,
      images: [
        'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 432,
      reviews: [
        Review(
          userName: 'James P.',
          rating: 4,
          comment: 'Fabric is soft and fit is perfect. Great value.',
          date: DateTime(2026, 3, 18),
        ),
      ],
    ),
    Product(
      id: 'p102',
      name: 'Yoga Mat Premium',
      brand: 'ZenFlex',
      category: 'Sports',
      description:
          'Extra-thick 8mm non-slip yoga mat with carrying strap. 183cm x 61cm.',
      price: 6000,
      originalPrice: 10000,
      images: [
        'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1592432678016-e910b452f9a2?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1567,
      reviews: [
        Review(
          userName: 'Emma S.',
          rating: 5,
          comment: 'Excellent grip and cushioning. Easy to clean.',
          date: DateTime(2026, 6, 1),
        ),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p103',
      name: 'Instant Pot Duo 7-in-1',
      brand: 'CookPro',
      category: 'Home',
      description:
          '7-in-1 multi-cooker: pressure cooker, slow cooker, rice cooker and more. 6L capacity.',
      price: 4999,
      originalPrice: 14999,
      images: [
        'https://images.unsplash.com/photo-1585515320310-259814833e62?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1595087363368-38e3d4ce0d70?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 3421,
      reviews: [
        Review(
          userName: 'Rachel G.',
          rating: 5,
          comment: 'Changed our kitchen game. So versatile and fast.',
          date: DateTime(2026, 2, 14),
        ),
      ],
      isFeatured: true,
      isFlashSale: true,
    ),
    Product(
      id: 'p104',
      name: 'Kids Building Blocks Set',
      brand: 'BlockMaster',
      category: 'Toys',
      description:
          '500-piece creative building set with storage box. Ages 4+. Non-toxic plastic.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1588072432836-e10032774350?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 876,
      reviews: [
        Review(
          userName: 'Ahmed K.',
          rating: 5,
          comment: 'Hours of creative play. Great quality blocks.',
          date: DateTime(2026, 5, 20),
        ),
      ],
    ),
    Product(
      id: 'p105',
      name: 'Wireless Earbuds Pro',
      brand: 'AudioTech',
      category: 'Electronics',
      description:
          'Active noise cancelling earbuds with 30-hour battery, wireless charging and IPX5 rating.',
      price: 4999,
      originalPrice: 10999,
      images: [
        'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1606220588913-b3aacb4341ac?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 2109,
      reviews: [
        Review(
          userName: 'Chris M.',
          rating: 4,
          comment: 'Sound quality is amazing. Battery life is excellent.',
          date: DateTime(2026, 4, 10),
        ),
      ],
      isFlashSale: true,
    ),
    Product(
      id: 'p106',
      name: 'Denim Jacket Women',
      brand: 'StyleCo',
      category: 'Fashion',
      description:
          'Classic denim jacket with button closure and chest pockets. Relaxed fit.',
      price: 8000,
      originalPrice: 7999,
      images: [
        'https://images.unsplash.com/photo-1544022613-e87ca75a784a?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1576995853123-5a10305d93c0?w=800&h=800&fit=crop',
      ],
      rating: 4.3,
      reviewCount: 321,
      reviews: [
        Review(
          userName: 'Olivia R.',
          rating: 4,
          comment: 'Cute jacket, fits true to size. Good quality denim.',
          date: DateTime(2026, 3, 25),
        ),
      ],
    ),
    Product(
      id: 'p107',
      name: 'Protein Powder 2kg',
      brand: 'NutriFit',
      category: 'Grocery',
      description:
          'Whey protein concentrate with 24g protein per serving. Chocolate flavour.',
      price: 3000,
      originalPrice: 5000,
      images: [
        'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1593095948071-474c5cc2989d?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 1543,
      reviews: [
        Review(
          userName: 'Mike T.',
          rating: 5,
          comment: 'Mixes well and tastes great. Great value for money.',
          date: DateTime(2026, 6, 20),
        ),
      ],
      isTrending: true,
    ),
    Product(
      id: 'p108',
      name: 'Wooden Chess Set',
      brand: 'GameCraft',
      category: 'Toys',
      description:
          'Handcrafted wooden chess set with weighted pieces and storage board.',
      price: 5000,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1528819622765-d6bcf132f793?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1586165368502-1bad197a6461?w=800&h=800&fit=crop',
      ],
      rating: 4.9,
      reviewCount: 234,
      reviews: [
        Review(
          userName: 'William H.',
          rating: 5,
          comment: 'Beautiful craftsmanship. Pieces feel substantial.',
          date: DateTime(2026, 1, 10),
        ),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p109',
      name: 'Electric Kettle 1.7L',
      brand: 'BoilRight',
      category: 'Home',
      description:
          'Stainless steel electric kettle with temperature control and auto shut-off.',
      price: 6997,
      originalPrice: 15397,
      images: [
        'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1585237674615-2e5f91e0a1b3?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 987,
      reviews: [
        Review(
          userName: 'Nina S.',
          rating: 4,
          comment: 'Heats fast and looks sleek on the counter.',
          date: DateTime(2026, 5, 15),
        ),
      ],
    ),
    Product(
      id: 'p110',
      name: 'Lip Gloss Collection',
      brand: 'BeautyBox',
      category: 'Beauty',
      description:
          'Set of 6 moisturising lip glosses in nude and pink shades. Long-lasting shine.',
      price: 4197,
      originalPrice: 8000,
      images: [
        'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=800&h=800&fit=crop',
      ],
      rating: 4.3,
      reviewCount: 567,
      reviews: [
        Review(
          userName: 'Zara A.',
          rating: 5,
          comment: 'Beautiful shades and very moisturising.',
          date: DateTime(2026, 4, 5),
        ),
      ],
    ),
    Product(
      id: 'p111',
      name: 'Titanium Watch',
      brand: 'TimeKeeper',
      category: 'Fashion',
      description:
          'Sleek titanium watch with sapphire glass, Japanese movement and 100m water resistance.',
      price: 8000,
      originalPrice: 14999,
      images: [
        'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 654,
      reviews: [
        Review(
          userName: 'Robert K.',
          rating: 5,
          comment: 'Lightweight and elegant. Gets compliments everywhere.',
          date: DateTime(2026, 6, 10),
        ),
      ],
      isFeatured: true,
      isTrending: true,
    ),
    Product(
      id: 'p112',
      name: 'Wireless Charging Pad',
      brand: 'ChargeFast',
      category: 'Electronics',
      description:
          '15W fast wireless charger with LED indicator and anti-slip surface.',
      price: 5597,
      originalPrice: 12597,
      images: [
        'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1615526675159-e248c3021d33?w=800&h=800&fit=crop',
      ],
      rating: 4.2,
      reviewCount: 432,
      reviews: [
        Review(
          userName: 'Liam P.',
          rating: 4,
          comment: 'Charges fast and the LED is helpful at night.',
          date: DateTime(2026, 3, 30),
        ),
      ],
    ),
    Product(
      id: 'p113',
      name: 'Bamboo Desk Organiser',
      brand: 'EcoHome',
      category: 'Home',
      description:
          'Multi-compartment desk organizer made from sustainable bamboo. Includes pen holder, phone stand and slots.',
      price: 5317,
      originalPrice: 11197,
      images: [
        'https://images.unsplash.com/photo-1544457065-22136713b57a?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1518459031867-a89b944bffe4?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 321,
      reviews: [
        Review(
          userName: 'Chloe W.',
          rating: 5,
          comment: 'Looks great on my desk and keeps everything tidy.',
          date: DateTime(2026, 5, 8),
        ),
      ],
    ),
    Product(
      id: 'p114',
      name: 'Resistance Bands Set',
      brand: 'FitGear',
      category: 'Sports',
      description:
          '5-level resistance bands set with handles, door anchor and ankle straps.',
      price: 4477,
      originalPrice: 9797,
      images: [
        'https://images.unsplash.com/photo-1598289431512-b97b0917affc?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1607962837359-5e7e89f86776?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 765,
      reviews: [
        Review(
          userName: 'Jake R.',
          rating: 4,
          comment: 'Good variety of resistances. Handles are comfortable.',
          date: DateTime(2026, 4, 18),
        ),
      ],
    ),
    Product(
      id: 'p115',
      name: 'Graphic Novel Collection',
      brand: 'PageTurner',
      category: 'Books',
      description:
          'Box set of 5 bestselling graphic novels. Full colour, hardcover editions.',
      price: 4000,
      originalPrice: 6000,
      images: [
        'https://images.unsplash.com/photo-1614583225154-5fcd019e5e92?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 456,
      reviews: [
        Review(
          userName: 'Alice M.',
          rating: 5,
          comment: 'Beautiful collection. Artwork is stunning.',
          date: DateTime(2026, 6, 5),
        ),
      ],
      isFeatured: true,
    ),
    Product(
      id: 'p116',
      name: 'Organic Green Tea (100 bags)',
      brand: 'NatureLeaf',
      category: 'Grocery',
      description:
          'Premium Japanese matcha green tea bags. Rich in antioxidants and smooth flavour.',
      price: 3000,
      originalPrice: 5000,
      images: [
        'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1576092768241-dec231879fc3?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 876,
      reviews: [
        Review(
          userName: 'Yuki T.',
          rating: 5,
          comment: 'Authentic taste. My go-to green tea brand.',
          date: DateTime(2026, 5, 12),
        ),
      ],
    ),

    // ─── Azadi Deals (14th August Independence Day) ─────────────────────────
    Product(
      id: 'p_azadi_1',
      name: 'Green & White Kurta',
      brand: 'DesiWear',
      category: 'Fashion',
      description:
          'Premium cotton kurta in green and white with subtle star patterns. Perfect for Independence Day celebrations.',
      price: 2500,
      originalPrice: 5000,
      images: [
        'https://images.unsplash.com/photo-1621975506276-262816c0ed3f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1617127365659-c47fa864d8bc?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 234,
      reviews: [
        Review(
          userName: 'Ahmed R.',
          rating: 5,
          comment: 'Beautiful fabric and perfect fit for the occasion.',
          date: DateTime(2026, 8, 5),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['S', 'M', 'L', 'XL', 'XXL']),
      ],
      isFeatured: true,
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_2',
      name: 'Patriotic Lawn Collection',
      brand: 'DesiWear',
      category: 'Fashion',
      description:
          '2-piece lawn suit with vibrant green and white prints. Includes embroidered dupatta. Premium quality fabric.',
      price: 3500,
      originalPrice: 7000,
      images: [
        'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 189,
      reviews: [
        Review(
          userName: 'Sara M.',
          rating: 5,
          comment: 'Stunning print and very comfortable for all-day wear.',
          date: DateTime(2026, 8, 3),
        ),
      ],
      variants: [
        ProductVariant(name: 'Size', options: ['S', 'M', 'L', 'XL']),
      ],
      isFeatured: true,
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_3',
      name: 'Traditional Ajrak Print Scarf',
      brand: 'HeritageCraft',
      category: 'Fashion',
      description:
          'Handcrafted ajrak print scarf in deep red and green. Pure cotton with traditional block printing technique.',
      price: 1200,
      originalPrice: 2500,
      images: [
        'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 312,
      reviews: [
        Review(
          userName: 'Fatima A.',
          rating: 5,
          comment: 'Authentic ajrak quality. The colors are so vibrant.',
          date: DateTime(2026, 8, 1),
        ),
      ],
      isTrending: true,
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_4',
      name: 'Azadi Special Mango Pack',
      brand: 'FreshPak',
      category: 'Grocery',
      description:
          'Premium Sindhri and Chaunsa mangoes, 6kg box. Perfect for Independence Day gifting.',
      price: 1500,
      originalPrice: 3000,
      images: [
        'https://images.unsplash.com/photo-1553279768-865429fa0078?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1528825871115-3581a5387919?w=800&h=800&fit=crop',
      ],
      rating: 4.9,
      reviewCount: 567,
      reviews: [
        Review(
          userName: 'Hassan K.',
          rating: 5,
          comment: 'Best mangoes of the season. Perfectly ripe and sweet.',
          date: DateTime(2026, 8, 4),
        ),
      ],
      isFlashSale: true,
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_5',
      name: 'National Flag Badge Set',
      brand: 'PatrioticHub',
      category: 'Fashion',
      description:
          'Set of 12 high-quality metal flag badges with pin back. Great for Independence Day events and gifts.',
      price: 500,
      originalPrice: 1200,
      images: [
        'https://images.unsplash.com/photo-1579541814924-49fef17c5be5?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1567361808960-dec9cb578182?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 890,
      reviews: [
        Review(
          userName: 'Usman T.',
          rating: 5,
          comment: 'Good quality metal and the colors are accurate.',
          date: DateTime(2026, 8, 2),
        ),
      ],
      isFlashSale: true,
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_6',
      name: 'Independence Day Wall Art',
      brand: 'PatrioticHub',
      category: 'Home',
      description:
          'Framed patriotic wall art with Pakistan map and national motifs. Ready to hang, 40x30cm.',
      price: 2000,
      originalPrice: 4500,
      images: [
        'https://images.unsplash.com/photo-1513519245088-0e12902e35ca?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1544967082-d9d25d867d66?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 145,
      reviews: [
        Review(
          userName: 'Ayesha N.',
          rating: 5,
          comment: 'Beautiful artwork. Adds a patriotic touch to my living room.',
          date: DateTime(2026, 8, 6),
        ),
      ],
      isFeatured: true,
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_7',
      name: 'Pakistan National Flag (Large)',
      brand: 'PatrioticHub',
      category: 'Home',
      description:
          'Premium quality Pakistani national flag, 5x3 feet. Durable polyester with reinforced brass grommets.',
      price: 800,
      originalPrice: 1500,
      images: [
        'https://images.unsplash.com/photo-1568605117036-5fe5e7bab0b7?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&h=800&fit=crop',
      ],
      rating: 4.9,
      reviewCount: 1234,
      reviews: [
        Review(
          userName: 'Ali K.',
          rating: 5,
          comment: 'Excellent quality flag. Bright colors and very durable material.',
          date: DateTime(2026, 8, 7),
        ),
      ],
      isFlashSale: true,
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_8',
      name: 'Pakistani Flag Wristband Set (10pc)',
      brand: 'PatrioticHub',
      category: 'Fashion',
      description:
          'Set of 10 green and white silicone wristbands with crescent and star design. Perfect for rallies.',
      price: 400,
      originalPrice: 1000,
      images: [
        'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1579617460221-7f11e0c6b94f?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 678,
      reviews: [
        Review(
          userName: 'Zainab M.',
          rating: 5,
          comment: 'Kids loved wearing these on Independence Day. Great value.',
          date: DateTime(2026, 8, 6),
        ),
      ],
      isFlashSale: true,
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_9',
      name: 'Azadi Special Bunting (10m)',
      brand: 'PatrioticHub',
      category: 'Home',
      description:
          'Decorative bunting with Pakistani flag colors and crescent-moon design. 10 meters long, reusable.',
      price: 600,
      originalPrice: 1200,
      images: [
        'https://images.unsplash.com/photo-1513519245088-0e12902e35ca?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1544967082-d9d25d867d66?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 432,
      reviews: [
        Review(
          userName: 'Nadia H.',
          rating: 5,
          comment: 'Perfect for decorating our street for 14th August celebrations.',
          date: DateTime(2026, 8, 5),
        ),
      ],
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_10',
      name: 'Green Crescent Pin Badge (Gold)',
      brand: 'HeritageCraft',
      category: 'Fashion',
      description:
          'Elegant gold-plated crescent and star pin badge. Perfect accessory for Independence Day outfits.',
      price: 350,
      originalPrice: 800,
      images: [
        'https://images.unsplash.com/photo-1574259127547-2b7b84d8b45f?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 567,
      reviews: [
        Review(
          userName: 'Omar F.',
          rating: 5,
          comment: 'Beautiful badge, looks elegant on my lapel.',
          date: DateTime(2026, 8, 4),
        ),
      ],
      isTrending: true,
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_11',
      name: 'Patriotic Green Cap',
      brand: 'DesiWear',
      category: 'Fashion',
      description:
          'Green baseball cap with embroidered Pakistani flag. Adjustable strap, breathable mesh back.',
      price: 700,
      originalPrice: 1500,
      images: [
        'https://images.unsplash.com/photo-1588850561407-ed78c334e67a?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1521369909029-2afed882baee?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 345,
      reviews: [
        Review(
          userName: 'Bilal A.',
          rating: 5,
          comment: 'Comfortable cap with nice embroidery. Wore it all day on 14th.',
          date: DateTime(2026, 8, 6),
        ),
      ],
      isFlashSale: true,
      isAzadiSale: true,
    ),
    Product(
      id: 'p_azadi_12',
      name: 'Independence Day Gift Hamper',
      brand: 'FreshPak',
      category: 'Grocery',
      description:
          'Special gift hamper with Pakistani snacks, chocolates, flag badge and green ribbon. Perfect gift.',
      price: 2500,
      originalPrice: 5000,
      images: [
        'https://images.unsplash.com/photo-1549488344-cbb6c34cf1ac?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1512909006721-3d6018887383?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 234,
      reviews: [
        Review(
          userName: 'Fatima Z.',
          rating: 5,
          comment: 'Beautifully packaged. The snacks were delicious and the badge is a nice touch.',
          date: DateTime(2026, 8, 5),
        ),
      ],
      isFeatured: true,
      isAzadiSale: true,
    ),
  ];

  static const List<Address> addresses = [
    Address(
      id: 'addr_1',
      label: 'Home',
      fullName: 'John Doe',
      phone: '+1 555 123 4567',
      line1: '123 Maple Street, Apt 4B',
      city: 'New York',
      state: 'NY',
      zip: '10001',
      country: 'United States',
      isDefault: true,
    ),
    Address(
      id: 'addr_2',
      label: 'Work',
      fullName: 'John Doe',
      phone: '+1 555 987 6543',
      line1: '500 Tech Park Drive, Suite 300',
      city: 'Jersey City',
      state: 'NJ',
      zip: '07302',
      country: 'United States',
    ),
  ];

  static List<Product> productsByCategory(String categoryId) => products
      .where((p) => p.category.toLowerCase() == categoryId.toLowerCase())
      .toList();

  static List<Product> get flashSale =>
      products.where((p) => p.isFlashSale).toList();

  static List<Product> get trending =>
      products.where((p) => p.isTrending).toList();

  static List<Product> get featured => products.where((p) => p.isFeatured).toList();

  static List<Product> get azadiSale => products.where((p) => p.isAzadiSale).toList();

  static final List<Deal> deals = [
    Deal(
      id: 'deal_1',
      productId: 'p1',
      title: 'Mega Electronics Sale',
      description: 'Up to 50% off on selected electronics',
      discountPercent: 50,
      startDate: DateTime(2026, 8, 1),
      endDate: DateTime(2026, 8, 31),
      isActive: true,
    ),
    Deal(
      id: 'deal_2',
      productId: 'p2',
      title: 'Fashion Week Special',
      description: 'Flat 40% off on fashion items',
      discountPercent: 40,
      startDate: DateTime(2026, 8, 5),
      endDate: DateTime(2026, 8, 20),
      isActive: true,
    ),
    Deal(
      id: 'deal_3',
      productId: 'p3',
      title: 'Home Makeover',
      description: '30% off on home decor and furniture',
      discountPercent: 30,
      startDate: DateTime(2026, 7, 15),
      endDate: DateTime(2026, 8, 10),
      isActive: false,
    ),
    Deal(
      id: 'deal_4',
      productId: 'p4',
      title: 'Beauty Bonanza',
      description: 'Buy 1 Get 1 Free on cosmetics',
      discountPercent: 50,
      startDate: DateTime(2026, 7, 1),
      endDate: DateTime(2026, 7, 31),
      isActive: false,
    ),
    Deal(
      id: 'deal_5',
      productId: 'p5',
      title: 'Sports Gear Fest',
      description: 'Up to 45% off on sports equipment',
      discountPercent: 45,
      startDate: DateTime(2026, 8, 10),
      endDate: DateTime(2026, 8, 25),
      isActive: true,
    ),
    Deal(
      id: 'deal_azadi',
      productId: 'p_azadi_1',
      title: 'Azadi Deals',
      description: 'Up to 60% off on Independence Day specials',
      discountPercent: 60,
      startDate: DateTime(2026, 8, 10),
      endDate: DateTime(2026, 8, 15),
      isActive: true,
    ),
  ];

  static List<Deal> get activeDeals {
    final dayOfWeek = DateTime.now().weekday;
    final active = deals.where((d) => d.isActive).toList();
    if (active.isEmpty) return [];
    final index = (dayOfWeek - 1) % active.length;
    return [active[index]];
  }

  static List<Deal> get pastDeals => deals.where((d) => !d.isActive).toList();

  static Deal get dailyDeal {
    final dayOfWeek = DateTime.now().weekday;
    final active = deals.where((d) => d.isActive).toList();
    if (active.isEmpty) return deals.first;
    final index = (dayOfWeek - 1) % active.length;
    return active[index];
  }

  static List<Product> get megaDeals {
    final featured = products.where((p) => p.isFeatured).toList();
    final deals = featured
        .where((p) => p.originalPrice != null && (p.originalPrice! - p.price) > 2000)
        .toList();
    deals.sort((a, b) =>
        (b.originalPrice! - b.price).compareTo(a.originalPrice! - a.price));
    return deals;
  }
}

