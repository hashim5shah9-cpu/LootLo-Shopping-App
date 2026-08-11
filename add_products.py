import random

file_path = r'D:\ModernCommerce\lib\data\mock\mock_data.dart'

with open(file_path, 'r', encoding='utf-8') as f:
    lines = f.readlines()

random.seed(42)

# Insert BEFORE the products list closing bracket at line 3433 (0-indexed: 3432)
# Line 3433 is "  ];" which closes the products list
# We insert before it, so the new products become part of the products list
insert_line = 3432
print(f"Inserting new products at line {insert_line + 1}")
print(f"Before: {lines[insert_line].strip()}")

def make_product(pid, name, brand, category, description, price, original_price, images, rating, review_count, variants_list, is_featured, is_trending, is_flash_sale):
    variants_str = ""
    if variants_list:
        variants_str = "      variants: [\n"
        for v in variants_list:
            opts = ", ".join([f"'{o}'" for o in v['options']])
            variants_str += f"        ProductVariant(name: '{v['name']}', options: [{opts}]),\n"
        variants_str += "      ],\n"
    
    imgs_str = ",\n        ".join([f"'https://images.unsplash.com/{img}?w=800&h=800&fit=crop'" for img in images])
    
    review_names = ['Ayesha K.', 'Hassan R.', 'Fatima A.', 'Ali M.', 'Sara J.', 'Omar F.', 'Zara B.', 'Bilal K.', 'Mina S.', 'Derek P.', 'Iqra Z.', 'Rahul M.', 'Nadia H.', 'Sana M.', 'Kiran V.']
    review_comments = [
        'Great value for money. Exactly as described.',
        'Works perfectly. Would recommend to others.',
        'Good quality and fast delivery. Happy with purchase.',
        'Exceeded my expectations. Will buy again.',
        'Solid build quality. Looks premium.',
        'Very satisfied with this purchase. Five stars.',
        'Good product at this price point.',
        'Arrived quickly and well packaged.',
        'Does what it says. Reliable and sturdy.',
        'One of the best purchases I have made online.',
    ]
    
    reviews = []
    for _ in range(random.randint(1, 3)):
        rname = random.choice(review_names)
        rrating = random.randint(4, 5)
        rcomment = random.choice(review_comments)
        rdate = f"DateTime(2026, {random.randint(1, 12)}, {random.randint(1, 28)})"
        reviews.append(f"        Review(\n          userName: '{rname}',\n          rating: {rrating},\n          comment: '{rcomment}',\n          date: {rdate},\n        )")
    
    reviews_str = ",\n".join(reviews)
    
    flags = []
    if is_featured: flags.append("isFeatured: true")
    if is_trending: flags.append("isTrending: true")
    if is_flash_sale: flags.append("isFlashSale: true")
    flags_str = ", ".join(flags) + "," if flags else ""
    
    return f"""    Product(
      id: '{pid}',
      name: '{name}',
      brand: '{brand}',
      category: '{category}',
      description:
          '{description}',
      price: {price},
      originalPrice: {original_price},
      images: [
        {imgs_str},
      ],
      rating: {rating},
      reviewCount: {review_count},
      reviews: [
{reviews_str},
      ],
{variants_str}      {flags_str}
    ),"""

new_products = []

# Electronics: 9 products (p117-p125)
electronics = [
    ("p117", "Smartphone 128GB", "TechPro", "Electronics", "Powerful smartphone with 6.5-inch AMOLED display, 128GB storage and 48MP camera. All-day battery life.", 45000, 55000, ["photo-1511707171634-5f897ff02aa9", "photo-1592899677977-794a8ba59cbd"], 4.5, 892, [{"name": "Color", "options": ["Black", "Blue", "Silver"]}], True, True, False),
    ("p118", "Laptop 15.6-inch i5", "TechPro", "Electronics", "15.6-inch FHD laptop with Intel i5, 8GB RAM, 512GB SSD. Perfect for work and study.", 85000, 95000, ["photo-1496181133206-80ce9b88a853", "photo-1588872657578-7efd1f1555ed"], 4.6, 654, [{"name": "Color", "options": ["Silver", "Grey"]}], True, False, False),
    ("p119", "Wireless Earbuds Pro", "SoundMax", "Electronics", "True wireless earbuds with ANC, 30-hour battery and IPX5 water resistance.", 8000, 12000, ["photo-1590658268037-6bf12f032f55", "photo-1572569511254-d8f925fe2cbb"], 4.7, 1234, [{"name": "Color", "options": ["White", "Black", "Green"]}], False, True, True),
    ("p120", "Bluetooth Speaker Mini", "SoundMax", "Electronics", "Pocket-sized Bluetooth speaker with 360-degree sound and 12-hour playtime.", 3500, 5000, ["photo-1608043152269-423dbba4e7e1", "photo-1589003077984-894e133dabab"], 4.4, 567, [], False, False, True),
    ("p121", "Smart Watch Band", "PulseTech", "Electronics", "Replacement sport band for smart watches. Silicone, adjustable and breathable.", 1500, 2500, ["photo-1523275335684-37898b6baf30", "photo-1579586337278-3befd40fd17a"], 4.3, 345, [{"name": "Color", "options": ["Black", "Blue", "Pink"]}], False, False, False),
    ("p122", "USB-C Hub 7-in-1", "TechPro", "Electronics", "Compact USB-C hub with HDMI, USB 3.0, SD card reader and PD charging.", 4500, 7000, ["photo-1625842268584-8f3296236761", "photo-1595225476474-87563907a212"], 4.5, 789, [], False, True, False),
    ("p123", "Portable SSD 1TB", "TechPro", "Electronics", "1TB portable SSD with 1050MB/s read speed. Shock-resistant and compact.", 22000, 28000, ["photo-1597872200967-794a8ba59c22", "photo-1531492746076-161d9a5ea8e4"], 4.8, 456, [], True, False, False),
    ("p124", "Wireless Charger Pad", "TechPro", "Electronics", "15W fast wireless charger pad. Compatible with all Qi-enabled devices.", 2500, 4000, ["photo-1586953208448-b95a79798f07", "photo-1609091839311-d5365f9ff1c5"], 4.4, 678, [], False, False, True),
    ("p125", "Noise Cancelling Earbuds", "SoundMax", "Electronics", "Compact earbuds with hybrid ANC, transparency mode and wireless charging case.", 15000, 20000, ["photo-1590658268037-6bf12f032f55", "photo-1487215078519-e21cc028cb29"], 4.6, 890, [{"name": "Color", "options": ["White", "Black"]}], True, True, True),
]
for p in electronics:
    new_products.append(make_product(*p))

# Fashion: 4 products (p126-p129)
fashion = [
    ("p126", "Linen Blend Shirt", "UrbanWear", "Fashion", "Relaxed-fit linen blend shirt. Breathable, wrinkle-resistant and perfect for summer.", 4500, 7000, ["photo-1596755094514-f87e34085b2c", "photo-1602810318383-e386cc2a3ccf"], 4.5, 432, [{"name": "Color", "options": ["White", "Beige", "Sky"]}, {"name": "Size", "options": ["S", "M", "L", "XL"]}], False, False, True),
    ("p127", "Slim Fit Chinos", "UrbanWear", "Fashion", "Stretch cotton chinos with a modern slim fit. Versatile for office or weekend.", 5000, 8000, ["photo-1473966968600-fa801b869a1a", "photo-1542272617-08f086302d28"], 4.4, 567, [{"name": "Color", "options": ["Navy", "Khaki", "Olive"]}, {"name": "Size", "options": ["30", "32", "34", "36"]}], False, True, False),
    ("p128", "Knit Polo Shirt", "UrbanWear", "Fashion", "Classic pique knit polo with a modern cut. Breathable and easy to care for.", 3500, 5500, ["photo-1625910513413-5fc02b009c6c", "photo-1581655353564-df123a1eb820"], 4.3, 234, [{"name": "Color", "options": ["Black", "White", "Navy"]}, {"name": "Size", "options": ["S", "M", "L", "XL"]}], False, False, False),
    ("p129", "Leather Crossbody Bag", "UrbanWear", "Fashion", "Genuine leather crossbody bag with adjustable strap and multiple compartments.", 7000, 11000, ["photo-1548036328-c9fa89d128fa", "photo-1590874103328-eac38a683ce7"], 4.7, 890, [{"name": "Color", "options": ["Black", "Brown", "Tan"]}], True, False, False),
]
for p in fashion:
    new_products.append(make_product(*p))

# Home: 2 products (p130-p131)
home = [
    ("p130", "Stainless Steel Lunch Box", "HydraLife", "Home", "Triple-compartment stainless steel lunch box. Leak-proof and BPA-free.", 2000, 3500, ["photo-1585515345066-4dd6a79e7e2c", "photo-1607344646369-ad1679f300a0"], 4.6, 1234, [{"name": "Color", "options": ["Steel", "Black"]}], False, True, False),
    ("p131", "Bamboo Toothbrush Set", "EcoBrush", "Home", "Pack of 4 biodegradable bamboo toothbrushes with soft bristles.", 800, 1500, ["photo-1559598467-f8b76c8155d0", "photo-1607613009820-a30b5b4f15c0"], 4.4, 567, [], False, False, True),
]
for p in home:
    new_products.append(make_product(*p))

# Beauty: 11 products (p132-p142)
beauty = [
    ("p132", "Rose Water Toner", "GlowLab", "Beauty", "Alcohol-free rose water toner that hydrates and balances skin pH.", 1200, 2000, ["photo-1608248543803-ba4f8c70ae0b", "photo-1596755389378-c31d21fd1273"], 4.5, 890, [{"name": "Size", "options": ["100ml", "200ml"]}], False, True, False),
    ("p133", "Argan Hair Oil", "LushTress", "Beauty", "Pure argan oil for dry and damaged hair. Adds shine and reduces frizz.", 2500, 4000, ["photo-1526947425960-945c6e72858f", "photo-1556228720-195a672e8a03"], 4.6, 1234, [{"name": "Size", "options": ["50ml", "100ml"]}], True, False, False),
    ("p134", "Charcoal Face Mask", "GlowLab", "Beauty", "Activated charcoal mask that deep cleans pores and removes impurities.", 1500, 2500, ["photo-1596755389378-c31d21fd1273", "photo-1608248543803-ba4f8c70ae0b"], 4.4, 678, [], False, False, True),
    ("p135", "Lip Balm Set", "Velvette", "Beauty", "Set of 4 natural lip balms with shea butter and vitamin E.", 800, 1500, ["photo-1586495777744-4413f21062fa", "photo-1596462502278-27bfdc403348"], 4.5, 234, [], False, False, False),
    ("p136", "Eye Cream", "GlowLab", "Beauty", "Hydrating eye cream with caffeine and peptides. Reduces puffiness and dark circles.", 3000, 5000, ["photo-1620916566398-39f1143ab7be", "photo-1600951265741-542cebd17ae7"], 4.7, 890, [{"name": "Size", "options": ["15ml", "30ml"]}], True, True, False),
    ("p137", "Body Lotion", "LushTress", "Beauty", "Rich body lotion with shea butter and coconut oil. 24-hour hydration.", 1800, 3000, ["photo-1556228578-0d85b1a4d571", "photo-1571781926291-c477ebfd024b"], 4.4, 567, [{"name": "Size", "options": ["200ml", "400ml"]}], False, False, False),
    ("p138", "Makeup Remover", "GlowLab", "Beauty", "Gentle makeup remover wipes. Fragrance-free and suitable for sensitive skin.", 1200, 2000, ["photo-1556228720-195a672e8a03", "photo-1611930022073-b7a4ba5fcccd"], 4.3, 456, [], False, False, True),
    ("p139", "Hair Serum", "LushTress", "Beauty", "Anti-frizz hair serum with argan oil. Adds shine and controls flyaways.", 2200, 3500, ["photo-1526947425960-945c6e72858f", "photo-1556228578-0d85b1a4d571"], 4.5, 789, [{"name": "Size", "options": ["50ml", "100ml"]}], False, True, False),
    ("p140", "Face Roller", "GlowLab", "Beauty", "Jade face roller for facial massage. Reduces puffiness and improves circulation.", 1500, 2500, ["photo-1596755389378-c31d21fd1273", "photo-1608248543803-ba4f8c70ae0b"], 4.4, 345, [], False, False, False),
    ("p141", "Hand Cream Set", "Velvette", "Beauty", "Set of 3 nourishing hand creams with natural extracts.", 1000, 1800, ["photo-1586495777744-4413f21062fa", "photo-1596462502278-27bfdc403348"], 4.5, 678, [], False, False, False),
    ("p142", "Perfume Gift Set", "Aromatica", "Beauty", "Set of 3 mini perfumes in floral and fruity scents. Perfect for gifting.", 4000, 6000, ["photo-1541643600914-78b084683601", "photo-1588405748880-12d1d2a59f75"], 4.8, 1234, [{"name": "Size", "options": ["30ml", "50ml", "100ml"]}], True, False, False),
]
for p in beauty:
    new_products.append(make_product(*p))

# Sports: 9 products (p143-p151)
sports = [
    ("p143", "Yoga Block Set", "FlexFlow", "Sports", "Set of 2 high-density EVA yoga blocks. Non-slip surface for support.", 1200, 2000, ["photo-1601925260368-ae2f83cf8b7f", "photo-1592432678016-e910b452f9a2"], 4.5, 890, [{"name": "Color", "options": ["Purple", "Blue", "Grey"]}], False, True, False),
    ("p144", "Jump Rope Speed", "PowerCore", "Sports", "Ball-bearing speed rope with adjustable cable and foam handles.", 1500, 2500, ["photo-1434608519344-49d77a699e1d", "photo-1517344368193-41552b6ad3f5"], 4.6, 567, [], False, False, True),
    ("p145", "Gym Gloves", "PowerCore", "Sports", "Full-finger gym gloves with wrist support and anti-slip palm.", 2000, 3500, ["photo-1517963879433-6ad2b056d712", "photo-1534438327276-14e5300c3a48"], 4.4, 345, [{"name": "Size", "options": ["S", "M", "L", "XL"]}], False, False, False),
    ("p146", "Resistance Tube", "FlexFlow", "Sports", "Heavy-duty resistance tube with handles. Full-body workout anywhere.", 1800, 3000, ["photo-1598289431512-b97b0917affc", "photo-1571019614242-c5c5dee9f50b"], 4.5, 678, [{"name": "Resistance", "options": ["Light", "Medium", "Heavy"]}], False, False, False),
    ("p147", "Water Bottle Insulated", "HydraLife", "Sports", "750ml insulated water bottle. Keeps drinks cold 24h or hot 12h.", 2500, 4000, ["photo-1602143407151-7111542de6e8", "photo-1603988363607-e1e4a66962c6"], 4.7, 1234, [{"name": "Color", "options": ["Steel", "Black", "Teal", "Pink"]}], True, True, False),
    ("p148", "Sports Headband", "FlexFlow", "Sports", "Moisture-wicking headband. Keeps hair and sweat out of your eyes.", 800, 1500, ["photo-1571019613454-1cb2f99b2d8b", "photo-1599058945522-28d584b6f0ff"], 4.3, 234, [{"name": "Color", "options": ["Black", "Blue", "Pink"]}], False, False, False),
    ("p149", "Ankle Weights", "PowerCore", "Sports", "Pair of 1kg ankle weights. Adjustable strap for running and yoga.", 2000, 3500, ["photo-1517963879433-6ad2b056d712", "photo-1534438327276-14e5300c3a48"], 4.5, 456, [], False, False, True),
    ("p150", "Yoga Mat Carry Strap", "FlexFlow", "Sports", "Adjustable carry strap for yoga mats. Easy to carry and store.", 800, 1500, ["photo-1601925260368-ae2f83cf8b7f", "photo-1544367567-0f2fcb009e0b"], 4.2, 123, [], False, False, False),
    ("p151", "Gym Towel", "FlexFlow", "Sports", "Quick-dry gym towel with anti-slip corners. Compact and lightweight.", 1000, 1800, ["photo-1584100936595-c0654b55a2e2", "photo-1616627561950-9f746e330187"], 4.4, 567, [{"name": "Color", "options": ["Blue", "Grey", "Black"]}], False, False, False),
]
for p in sports:
    new_products.append(make_product(*p))

# Toys: 12 products (p152-p163)
toys = [
    ("p152", "Building Bricks 200pc", "PlayNest", "Toys", "200-piece building bricks set with base plate. Compatible with major brands.", 3000, 5000, ["photo-1587654780291-39c9404d7dd0", "photo-1566576912321-d58ddd7a6088"], 4.8, 1567, [{"name": "Theme", "options": ["Classic", "Space", "City"]}], True, True, False),
    ("p153", "Dollhouse 3-Story", "PlayNest", "Toys", "3-story dollhouse with furniture and accessories. Hours of imaginative play.", 8000, 12000, ["photo-1555459858-0f68d766b9ff", "photo-1503454537195-1dcabb73ffb9"], 4.7, 456, [], False, False, False),
    ("p154", "RC Monster Truck", "TurboKids", "Toys", "1:24 scale RC monster truck with big wheels and suspension. All-terrain.", 5000, 8000, ["photo-1594787318286-3b835c1d207f", "photo-1581235707262-8a0176c53d26"], 4.5, 823, [{"name": "Color", "options": ["Red", "Blue", "Green"]}], False, True, True),
    ("p155", "Board Game Strategy", "BrainBox", "Toys", "Strategy board game for 2-4 players. Build your civilization and conquer.", 3500, 5500, ["photo-1611371805429-8b5c1b2c34ba", "photo-1569025690938-a00729c9e1f9"], 4.8, 1120, [], True, False, False),
    ("p156", "Puzzle 500pc", "BrainBox", "Toys", "500-piece jigsaw puzzle with vibrant artwork. Great for family fun.", 2000, 3500, ["photo-1606503153255-59d8b8b82176", "photo-1609865042691-a485b2dc5c6b"], 4.6, 689, [{"name": "Design", "options": ["Landscape", "City", "Ocean"]}], False, False, False),
    ("p157", "Action Figure Hero", "HeroForge", "Toys", "12-inch action figure with multiple joints and accessories.", 2500, 4000, ["photo-1608889335941-32ac5f405744", "photo-1612544448445-b823006c5838"], 4.5, 754, [{"name": "Character", "options": ["Blaze", "Vortex", "Steelheart"]}], False, True, False),
    ("p158", "Toy Train Set", "TurboKids", "Toys", "Electric train set with track, bridge and station. Batteries included.", 6000, 9000, ["photo-1591637333184-19aa84b3e01f", "photo-1566576782887-0f8b0e79bed1"], 4.7, 613, [], False, False, False),
    ("p159", "Stuffed Animal Cat", "SnuggleSoft", "Toys", "Super soft plush cat with embroidered details. 12 inches tall.", 1500, 2500, ["photo-1559715541-e53c572073aa", "photo-1562040506-a9b33da1e4ec"], 4.9, 2345, [{"name": "Color", "options": ["Brown", "White", "Grey"]}], False, False, False),
    ("p160", "Science Kit", "BrainBox", "Toys", "STEM science kit with 50+ experiments. Safe and educational for ages 8+.", 4000, 6000, ["photo-1565688534245-45d6dbf1a5e8", "photo-1581091226825-a6a2a5aee158"], 4.6, 567, [], False, True, True),
    ("p161", "Art Supplies Kit", "PlayNest", "Toys", "Complete art kit with crayons, markers, colored pencils and paper.", 2500, 4000, ["photo-1513364776144-60967b0f800f", "photo-1579783902614-a3fb3927b6a5"], 4.5, 890, [], False, False, False),
    ("p162", "Musical Xylophone", "MelodyMates", "Toys", "8-note wooden xylophone with mallets. Musical fun for toddlers.", 1500, 2500, ["photo-1520523839897-bd0b52f945a0", "photo-1513883049090-d0b7439799bf"], 4.3, 345, [], False, False, False),
    ("p163", "Toy Kitchen", "PlayNest", "Toys", "Wooden play kitchen with stove, sink and accessories. Ages 3+.", 7000, 10000, ["photo-1555459858-0f68d766b9ff", "photo-1503454537195-1dcabb73ffb9"], 4.8, 456, [], True, False, False),
]
for p in toys:
    new_products.append(make_product(*p))

# Books: 14 products (p164-p177)
books = [
    ("p164", "Mystery Novel", "WordHaven", "Books", "Bestselling mystery novel with twists and turns. 320 pages.", 800, 1500, ["photo-1544947950-fa07a98d237f", "photo-1495446815901-aad7bd1973d7"], 4.6, 1234, [], False, True, False),
    ("p165", "Cookbook Pakistani", "WordHaven", "Books", "Authentic Pakistani recipes with step-by-step photos. 200+ recipes.", 1500, 2500, ["photo-1586985289682-c7853cce2e0b", "photo-1495521821757-a1efb6729352"], 4.8, 890, [], True, False, False),
    ("p166", "Children Storybook", "WordHaven", "Books", "Beautifully illustrated children's storybook. Ages 4-8.", 600, 1200, ["photo-1512820790803-83ca734da794", "photo-1481627834876-b7833e8f5578"], 4.7, 567, [], False, False, False),
    ("p167", "Self-Help Book", "WordHaven", "Books", "Guide to personal growth and productivity. Bestselling author.", 900, 1500, ["photo-1543002588-bfa74001baf5", "photo-1524578271613-e72b0e6e0b4b"], 4.4, 345, [], False, False, True),
    ("p168", "History Book", "WordHaven", "Books", "Comprehensive history of Pakistan. Well-researched and engaging.", 1200, 2000, ["photo-1461360370896-922624d12aa1", "photo-1509021436666-7f6f6d5f5c3e"], 4.5, 678, [], False, False, False),
    ("p169", "Poetry Collection", "WordHaven", "Books", "Collection of Urdu and English poetry. Beautiful hardcover edition.", 1000, 1800, ["photo-1476275466078-4007374efbbe", "photo-1519682337058-a94d519337bc"], 4.6, 456, [], False, False, False),
    ("p170", "Science Fiction Novel", "WordHaven", "Books", "Epic sci-fi adventure across galaxies. 400 pages.", 900, 1500, ["photo-1535905557558-afc4877a26fc", "photo-1446776811953-b23d57bd21ee"], 4.3, 234, [], False, False, False),
    ("p171", "Comic Book Collection", "WordHaven", "Books", "Collection of 5 popular comic books. Full color.", 2000, 3500, ["photo-1612036782180-6f0b6f2b5c5e", "photo-1560167016-022b78a0258c"], 4.7, 890, [], True, True, False),
    ("p172", "Language Learning Book", "WordHaven", "Books", "Learn English fast with this comprehensive guide. Includes exercises.", 800, 1500, ["photo-1456513080510-7bf3a84b82f8", "photo-1544716278-ca5e3f4abd8c"], 4.4, 567, [], False, False, False),
    ("p173", "Biography", "WordHaven", "Books", "Inspiring biography of a great leader. 280 pages.", 1000, 1800, ["photo-1512820790803-83ca734da794", "photo-1544947950-fa07a98d237f"], 4.5, 345, [], False, False, False),
    ("p174", "Children Activity Book", "WordHaven", "Books", "Activity book with puzzles, mazes and coloring pages. Ages 5-10.", 500, 1000, ["photo-1566576912321-d58ddd7a6088", "photo-1596462502278-27bfdc403348"], 4.6, 890, [], False, False, True),
    ("p175", "Travel Guide", "WordHaven", "Books", "Complete travel guide to Pakistan. Maps, tips and hidden gems.", 1500, 2500, ["photo-1476514525535-07fb3b4ae5f1", "photo-1523906834658-6e24ef2386f8"], 4.4, 456, [], False, False, False),
    ("p176", "Art Book", "WordHaven", "Books", "Coffee table art book featuring Pakistani artists. 150+ pages.", 3000, 5000, ["photo-1513364776144-60967b0f800f", "photo-1579783902614-a3fb3927b6a5"], 4.8, 234, [], True, False, False),
    ("p177", "Gardening Book", "WordHaven", "Books", "Guide to home gardening in Pakistan. Plants, tips and techniques.", 1200, 2000, ["photo-1416879595882-3373a0480b5b", "photo-1523348837708-15d4a09cfac2"], 4.5, 678, [], False, False, False),
]
for p in books:
    new_products.append(make_product(*p))

# Grocery: 11 products (p178-p188)
grocery = [
    ("p178", "Olive Oil 1L", "OlivePure", "Grocery", "Extra virgin olive oil. Cold pressed, perfect for cooking and salads.", 3500, 5000, ["photo-1474979266404-7eaacdbcd88d", "photo-1509440159596-0249088772ff"], 4.7, 1234, [], True, False, False),
    ("p179", "Honey 500g", "BeeBest", "Grocery", "Pure natural honey. No additives, rich in antioxidants.", 800, 1500, ["photo-1587049352846-4a222e784d38", "photo-1559598467-f8b76c8155d0"], 4.8, 890, [], False, True, False),
    ("p180", "Green Tea 100 bags", "NatureLeaf", "Grocery", "Premium green tea bags. Refreshing and healthy.", 600, 1000, ["photo-1556679343-c7306c1976bc", "photo-1576092768241-dec231879fc3"], 4.5, 2345, [], False, False, False),
    ("p181", "Dates Medjool 500g", "DateKing", "Grocery", "Premium Medjool dates. Naturally sweet and energy-boosting.", 1500, 2500, ["photo-1607344646369-ad1679f300a0", "photo-1563295592-53f257a4a215"], 4.9, 1567, [], True, True, False),
    ("p182", "Mixed Nuts 250g", "NutCraft", "Grocery", "Premium mixed nuts with almonds, cashews and walnuts. Roasted and salted.", 1200, 2000, ["photo-1599599810709-80c0505974bd", "photo-1604068549290-de79c2f9c44e"], 4.6, 890, [], False, False, True),
    ("p183", "Pasta 500g", "PastaMaster", "Grocery", "Premium durum wheat pasta. Perfect for Italian recipes.", 300, 600, ["photo-1551462147-ff29053bfc14", "photo-1589829085413-56de8ae18c73"], 4.4, 1234, [], False, False, False),
    ("p184", "Rice Basmati 5kg", "RiceKing", "Grocery", "Premium aged basmati rice. Long grain, fragrant and fluffy.", 2000, 3500, ["photo-1586201375761-8385f4ea6d2c", "photo-1596040032929-7a20838e5c7c"], 4.7, 2345, [], True, False, False),
    ("p185", "Spice Mix Pack", "SpiceKing", "Grocery", "Pack of 5 authentic Pakistani spice mixes. Ready to use.", 1000, 1800, ["photo-1532336410466-1c0b1eb23315", "photo-1584990347449-a5d9d800c77d"], 4.5, 678, [], False, False, False),
    ("p186", "Chocolate Bars Pack", "ChocoDelight", "Grocery", "Pack of 6 premium chocolate bars. Dark, milk and white.", 1500, 2500, ["photo-1549007994-cb92caebd54b", "photo-1571781926291-c477ebfd024b"], 4.6, 1234, [], False, True, True),
    ("p187", "Biscuits Pack", "Crunchy", "Grocery", "Pack of 12 assorted biscuits. Perfect with tea.", 500, 900, ["photo-1558961363-fa8fdf82db35", "photo-1587314168485-4f885de1b374"], 4.3, 2345, [], False, False, False),
    ("p188", "Juice Pack 1L", "FreshPress", "Grocery", "100% natural fruit juice. No added sugar or preservatives.", 400, 700, ["photo-1600271886742-f049cd451bba", "photo-1546173159-315724a31696"], 4.4, 890, [], False, False, False),
]
for p in grocery:
    new_products.append(make_product(*p))

products_code = "\n".join(new_products)

# Insert BEFORE the ]; line at insert_line
new_lines = lines[:insert_line] + [products_code + "\n"] + lines[insert_line:]

with open(file_path, 'w', encoding='utf-8') as f:
    f.writelines(new_lines)

print(f"Added {len(new_products)} new products")
print("Electronics: 16 -> 25")
print("Fashion: 21 -> 25")
print("Home: 23 -> 25")
print("Beauty: 14 -> 25")
print("Sports: 16 -> 25")
print("Toys: 13 -> 25")
print("Books: 11 -> 25")
print("Grocery: 14 -> 25")
print("Total products: 116 -> 188")
