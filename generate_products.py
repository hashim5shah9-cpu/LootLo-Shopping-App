import re
import random

file_path = r'D:\ModernCommerce\lib\data\mock\mock_data.dart'

with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

# Product templates for each category
electronics_products = [
    ("Smartphone 128GB", "TechPro", "Powerful smartphone with 6.5\" AMOLED display, 128GB storage and 48MP camera. All-day battery life.", 45000, 55000, ["photo-1511707171634-5f897ff02aa9", "photo-1592899677977-9c10ca588bbd"]),
    ("Laptop 15.6\" i5", "TechPro", "15.6\" FHD laptop with Intel i5, 8GB RAM, 512GB SSD. Perfect for work and study.", 85000, 95000, ["photo-1496181133206-80ce9b88a853", "photo-1588872657578-7efd1f1555ed"]),
    ("Wireless Earbuds", "SoundMax", "True wireless earbuds with ANC, 30h battery and IPX5 water resistance.", 8000, 12000, ["photo-1590658268037-6bf12f032f55", "photo-1572569511254-d8f925fe2cbb"]),
    ("Bluetooth Speaker Mini", "SoundMax", "Pocket-sized Bluetooth speaker with 360° sound and 12h playtime.", 3500, 5000, ["photo-1608043152269-423dbba4e7e1", "photo-1589003077984-894e133dabab"]),
    ("Smart Watch Band", "PulseTech", "Replacement sport band for smart watches. Silicone, adjustable, breathable.", 1500, 2500, ["photo-1523275335684-37898b6baf30", "photo-1579586337278-3befd40fd17a"]),
    ("USB-C Hub 7-in-1", "TechPro", "Compact USB-C hub with HDMI, USB 3.0, SD card and PD charging.", 4500, 7000, ["photo-1625842268584-8f3296236761", "photo-1595225476474-87563907a212"]),
    ("Portable SSD 1TB", "TechPro", "1TB portable SSD with 1050MB/s read speed. Shock-resistant and compact.", 22000, 28000, ["photo-1597872200967-794a8ba59c22", "photo-1531492746076-161d9a5ea8e4"]),
    ("Wireless Charger Pad", "TechPro", "15W fast wireless charger pad compatible with all Qi devices. Slim and lightweight.", 2500, 4000, ["photo-1586953208448-b95a79798f07", "photo-1609091839311-d5365f9ff1c5"]),
    ("Noise Cancelling Earbuds", "SoundMax", "Compact earbuds with hybrid ANC, transparency mode and wireless charging case.", 15000, 20000, ["photo-1590658268037-6bf12f032f55", "photo-1487215078519-e21cc028cb29"]),
]

fashion_products = [
    ("Linen Blend Shirt", "UrbanWear", "Relaxed-fit linen blend shirt. Breathable, wrinkle-resistant and perfect for summer.", 4500, 7000, ["photo-1596755094514-f87e34085b2c", "photo-1602810318383-e386cc2a3ccf"]),
    ("Slim Fit Chinos", "UrbanWear", "Stretch cotton chinos with a modern slim fit. Versatile enough for office or weekend.", 5000, 8000, ["photo-1473966968600-fa801b869a1a", "photo-1542272617-08f086302d28"]),
    ("Knit Polo Shirt", "UrbanWear", "Classic pique knit polo with a modern cut. Breathable and easy to care for.", 3500, 5500, ["photo-1625910513413-5fc02b009c6c", "photo-1581655353564-df123a1eb820"]),
    ("Leather Crossbody Bag", "UrbanWear", "Genuine leather crossbody bag with adjustable strap and multiple compartments.", 7000, 11000, ["photo-1548036328-c9fa89d128fa", "photo-1590874103328-eac38a683ce7"]),
    ("Wool Blend Scarf", "UrbanWear", "Soft wool blend scarf in classic patterns. Warm without being bulky.", 2000, 3500, ["photo-1520903920243-00d872a2d1c9", "photo-1601924994987-69e26d50dc26"]),
    ("Canvas Sneakers", "UrbanWear", "Low-top canvas sneakers with cushioned insoles and durable rubber soles.", 4000, 6500, ["photo-1542291026-7eec264c27ff", "photo-1460353581641-37baddab0fa2"]),
    ("Denim Jeans Slim", "UrbanWear", "Classic slim-fit jeans in mid-wash denim. Comfortable stretch fabric.", 4500, 7000, ["photo-1542272604-787c3835535d", "photo-1584917865442-de89df76afd3"]),
    ("Puffer Jacket Light", "UrbanWear", "Lightweight puffer jacket with down-like insulation. Packs into its own pocket.", 8000, 12000, ["photo-1551028719-00167b16eac5", "photo-1548624149-f321c5e8dada"]),
]

home_products = [
    ("Stainless Steel Lunch Box", "HydraLife", "Triple-compartment stainless steel lunch box. Leak-proof and BPA-free.", 2000, 3500, ["photo-1585515345066-4dd6a79e7e2c", "photo-1608855238293-a0862bb8d98d"]),
    ("Bamboo Toothbrush Set", "EcoBrush", "Pack of 4 biodegradable bamboo toothbrushes with soft bristles.", 800, 1500, ["photo-1559598467-f8b76c8155d0", "photo-1607613009820-a30b5b4f15c0"]),
    (" microfiber Towel Set", "HearthHome", "Set of 3 ultra-absorbent microfiber towels. Quick-drying and soft.", 2500, 4000, ["photo-1584100936595-c0654b55a2e2", "photo-1616627561950-9f746e330187"]),
    ("Kitchen Shears", "HearthHome", "Multi-purpose kitchen shears with stainless steel blades and soft-grip handles.", 1800, 3000, ["photo-1593618998160-ea14d5e8c8e4", "photo-1583394838336-acd977736f90"]),
    ("Silicone Baking Mat", "HearthHome", "Non-stick silicone baking mat. Replaces parchment paper. Heat resistant up to 230°C.", 1500, 2500, ["photo-1586985289682-c7853cce2e0b", "photo-1603252109303-2751441dd157"]),
    ("Drawer Organizer Set", "HearthHome", "Set of 6 expandable drawer organizers in multiple sizes. Perfect for kitchen or bedroom.", 3000, 5000, ["photo-1584568694244-14fbdf83bd30", "photo-1595428774223-ef5261fe1bc6"]),
]

beauty_products = [
    ("Rose Water Toner", "GlowLab", "Alcohol-free rose water toner that hydrates and balances skin pH.", 1200, 2000, ["photo-1608248543803-ba4f8c70ae0b", "photo-1596755389378-c31d21fd1273"]),
    ("Argan Hair Oil", "LushTress", "Pure argan oil for dry and damaged hair. Adds shine and reduces frizz.", 2500, 4000, ["photo-1526947425960-945c6e72858f", "photo-1556228720-195a672e8a03"]),
    ("Charcoal Face Mask", "GlowLab", "Activated charcoal mask that deep cleans pores and removes impurities.", 1500, 2500, ["photo-1596755389378-c31d21fd1273", "photo-1608248543803-ba4f8c70ae0b"]),
    ("Lip Balm Set", "Velvette", "Set of 4 natural lip balms with shea butter and vitamin E.", 800, 1500, ["photo-1586495777744-4413f21062fa", "photo-1596462502278-27bfdc403348"]),
    ("Eye Cream", "GlowLab", "Hydrating eye cream with caffeine and peptides. Reduces puffiness and dark circles.", 3000, 5000, ["photo-1620916566398-39f1143ab7be", "photo-1600951265741-542cebd17ae7"]),
    ("Body Lotion", "LushTress", "Rich body lotion with shea butter and coconut oil. 24h hydration.", 1800, 3000, ["photo-1556228578-0d85b1a4d571", "photo-1571781926291-c477ebfd024b"]),
    ("Makeup Remover", "GlowLab", "Gentle makeup remover wipes. Fragrance-free and suitable for sensitive skin.", 1200, 2000, ["photo-1556228720-195a672e8a03", "photo-1611930022073-b7a4ba5fcccd"]),
    ("Hair Serum", "LushTress", "Anti-frizz hair serum with argan oil. Adds shine and controls flyaways.", 2200, 3500, ["photo-1526947425960-945c6e72858f", "photo-1556228578-0d85b1a4d571"]),
    ("Face Roller", "GlowLab", "Jade face roller for facial massage. Reduces puffiness and improves circulation.", 1500, 2500, ["photo-1596755389378-c31d21fd1273", "photo-1608248543803-ba4f8c70ae0b"]),
    ("Hand Cream Set", "Velvette", "Set of 3 nourishing hand creams with natural extracts.", 1000, 1800, ["photo-1586495777744-4413f21062fa", "photo-1596462502278-27bfdc403348"]),
    ("Perfume Gift Set", "Aromatica", "Set of 3 mini perfumes in floral and fruity scents. Perfect for gifting.", 4000, 6000, ["photo-1541643600914-78b084683601", "photo-1588405748880-12d1d2a59f75"]),
]

sports_products = [
    ("Yoga Block Set", "FlexFlow", "Set of 2 high-density EVA yoga blocks. Non-slip surface for support.", 1200, 2000, ["photo-1601925260368-ae2f83cf8b7f", "photo-1592432678016-e910b452f9a2"]),
    ("Jump Rope Speed", "PowerCore", "Ball-bearing speed rope with adjustable cable and foam handles.", 1500, 2500, ["photo-1434608519344-49d77a699e1d", "photo-1517344368193-41552b6ad3f5"]),
    ("Gym Gloves", "PowerCore", "Full-finger gym gloves with wrist support and anti-slip palm.", 2000, 3500, ["photo-1517963879433-6ad2b056d712", "photo-1534438327276-14e5300c3a48"]),
    ("Resistance Tube", "FlexFlow", "Heavy-duty resistance tube with handles. Full-body workout anywhere.", 1800, 3000, ["photo-1598289431512-b97b0917affc", "photo-1571019614242-c5c5dee9f50b"]),
    ("Water Bottle Insulated", "HydraLife", "750ml insulated water bottle. Keeps drinks cold 24h or hot 12h.", 2500, 4000, ["photo-1602143407151-7111542de6e8", "photo-1603988363607-e1e4a66962c6"]),
    ("Sports Headband", "FlexFlow", "Moisture-wicking headband. Keeps hair and sweat out of your eyes.", 800, 1500, ["photo-1571019613454-1cb2f99b2d8b", "photo-1599058945522-28d584b6f0ff"]),
    ("Ankle Weights", "PowerCore", "Pair of 1kg ankle weights. Adjustable strap for running and yoga.", 2000, 3500, ["photo-1517963879433-6ad2b056d712", "photo-1534438327276-14e5300c3a48"]),
    ("Yoga Mat Carry Strap", "FlexFlow", "Adjustable carry strap for yoga mats. Easy to carry and store.", 800, 1500, ["photo-1601925260368-ae2f83cf8b7f", "photo-1544367567-0f2fcb009e0b"]),
    ("Gym Towel", "FlexFlow", "Quick-dry gym towel with anti-slip corners. Compact and lightweight.", 1000, 1800, ["photo-1584100936595-c0654b55a2e2", "photo-1616627561950-9f746e330187"]),
]

toys_products = [
    ("Building Bricks 200pc", "PlayNest", "200-piece building bricks set with base plate. Compatible with major brands.", 3000, 5000, ["photo-1587654780291-39c9404d7dd0", "photo-1566576912321-d58ddd7a6088"]),
    ("Dollhouse 3-Story", "PlayNest", "3-story dollhouse with furniture and accessories. Hours of imaginative play.", 8000, 12000, ["photo-1555459858-0f68d766b9ff", "photo-1503454537195-1dcabb73ffb9"]),
    ("RC Monster Truck", "TurboKids", "1:24 scale RC monster truck with big wheels and suspension. All-terrain.", 5000, 8000, ["photo-1594787318286-3b835c1d207f", "photo-1581235707262-8a0176c53d26"]),
    ("Board Game Strategy", "BrainBox", "Strategy board game for 2-4 players. Build your civilization and conquer.", 3500, 5500, ["photo-1611371805429-8b5c1b2c34ba", "photo-1569025690938-a00729c9e1f9"]),
    ("Puzzle 500pc", "BrainBox", "500-piece jigsaw puzzle with vibrant artwork. Great for family fun.", 2000, 3500, ["photo-1606503153255-59d8b8b82176", "photo-1609865042691-a485b2dc5c6b"]),
    ("Action Figure Hero", "HeroForge", "12-inch action figure with multiple joints and accessories.", 2500, 4000, ["photo-1608889335941-32ac5f405744", "photo-1612544448445-b823006c5838"]),
    ("Toy Train Set", "TurboKids", "Electric train set with track, bridge and station. Batteries included.", 6000, 9000, ["photo-1591637333184-19aa84b3e01f", "photo-1566576782887-0f8b0e79bed1"]),
    ("Stuffed Animal Cat", "SnuggleSoft", "Super soft plush cat with embroidered details. 12 inches tall.", 1500, 2500, ["photo-1559715541-e53c572073aa", "photo-1562040506-a9b33da1e4ec"]),
    ("Science Kit", "BrainBox", "STEM science kit with 50+ experiments. Safe and educational for ages 8+.", 4000, 6000, ["photo-1565688534245-45d6dbf1a5e8", "photo-1581091226825-a6a2a5aee158"]),
    ("Art Supplies Kit", "PlayNest", "Complete art kit with crayons, markers, colored pencils and paper.", 2500, 4000, ["photo-1513364776144-60967b0f800f", "photo-1579783902614-a3fb3927b6a5"]),
    ("Musical Xylophone", "MelodyMates", "8-note wooden xylophone with mallets. Musical fun for toddlers.", 1500, 2500, ["photo-1520523839897-bd0b52f945a0", "photo-1513883049090-d0b7439799bf"]),
    ("Toy Kitchen", "PlayNest", "Wooden play kitchen with stove, sink and accessories. Ages 3+.", 7000, 10000, ["photo-1555459858-0f68d766b9ff", "photo-1503454537195-1dcabb73ffb9"]),
]

books_products = [
    ("Mystery Novel", "WordHaven", "Bestselling mystery novel with twists and turns. 320 pages.", 800, 1500, ["photo-1544947950-fa07a98d237f", "photo-1495446815901-aad7bd1973d7"]),
    ("Cookbook Pakistani", "WordHaven", "Authentic Pakistani recipes with step-by-step photos. 200+ recipes.", 1500, 2500, ["photo-1586985289682-c7853cce2e0b", "photo-1495521821757-a1efb6729352"]),
    ("Children's Storybook", "WordHaven", "Beautifully illustrated children's storybook. Ages 4-8.", 600, 1200, ["photo-1512820790803-83ca734da794", "photo-1481627834876-b7833e8f5578"]),
    ("Self-Help Book", "WordHaven", "Guide to personal growth and productivity. Bestselling author.", 900, 1500, ["photo-1543002588-bfa74001baf5", "photo-1524578271613-e72b0e6e0b4b"]),
    ("History Book", "WordHaven", "Comprehensive history of Pakistan. Well-researched and engaging.", 1200, 2000, ["photo-1461360370896-922624d12aa1", "photo-1509021436666-7f6f6d5f5c3e"]),
    ("Poetry Collection", "WordHaven", "Collection of Urdu and English poetry. Beautiful hardcover edition.", 1000, 1800, ["photo-1476275466078-4007374efbbe", "photo-1519682337058-a94d519337bc"]),
    ("Science Fiction Novel", "WordHaven", "Epic sci-fi adventure across galaxies. 400 pages.", 900, 1500, ["photo-1535905557558-afc4877a26fc", "photo-1446776811953-b23d57bd21ee"]),
    ("Comic Book Collection", "WordHaven", "Collection of 5 popular comic books. Full color.", 2000, 3500, ["photo-1612036782180-6f0b6f2b5c5e", "photo-1560167016-022b78a0258c"]),
    ("Language Learning Book", "WordHaven", "Learn English fast with this comprehensive guide. Includes exercises.", 800, 1500, ["photo-1456513080510-7bf3a84b82f8", "photo-1544716278-ca5e3f4abd8c"]),
    ("Biography", "WordHaven", "Inspiring biography of a great leader. 280 pages.", 1000, 1800, ["photo-1512820790803-83ca734da794", "photo-1544947950-fa07a98d237f"]),
    ("Children's Activity Book", "WordHaven", "Activity book with puzzles, mazes and coloring pages. Ages 5-10.", 500, 1000, ["photo-1566576912321-d58ddd7a6088", "photo-1596462502278-27bfdc403348"]),
    ("Travel Guide", "WordHaven", "Complete travel guide to Pakistan. Maps, tips and hidden gems.", 1500, 2500, ["photo-1476514525535-07fb3b4ae5f1", "photo-1523906834658-6e24ef2386f8"]),
    ("Art Book", "WordHaven", "Coffee table art book featuring Pakistani artists. 150+ pages.", 3000, 5000, ["photo-1513364776144-60967b0f800f", "photo-1579783902614-a3fb3927b6a5"]),
    ("Gardening Book", "WordHaven", "Guide to home gardening in Pakistan. Plants, tips and techniques.", 1200, 2000, ["photo-1416879595882-3373a0480b5b", "photo-1523348837708-15d4a09cfac2"]),
]

grocery_products = [
    ("Olive Oil 1L", "OlivePure", "Extra virgin olive oil. Cold pressed, perfect for cooking and salads.", 3500, 5000, ["photo-1474979266404-7eaacdbcd88d", "photo-1509440159596-0249088772ff"]),
    ("Honey 500g", "BeeBest", "Pure natural honey. No additives, rich in antioxidants.", 800, 1500, ["photo-1587049352846-4a222e784d38", "photo-1559598467-f8b76c8155d0"]),
    ("Green Tea 100 bags", "NatureLeaf", "Premium green tea bags. Refreshing and healthy.", 600, 1000, ["photo-1556679343-c7306c1976bc", "photo-1576092768241-dec231879fc3"]),
    ("Dates Medjool 500g", "DateKing", "Premium Medjool dates. Naturally sweet and energy-boosting.", 1500, 2500, ["photo-1607344646369-ad1679f300a0", "photo-1563295592-53f257a4a215"]),
    ("Mixed Nuts 250g", "NutCraft", "Premium mixed nuts with almonds, cashews and walnuts. Roasted and salted.", 1200, 2000, ["photo-1599599810709-80c0505974bd", "photo-1604068549290-de79c2f9c44e"]),
    ("Pasta 500g", "PastaMaster", "Premium durum wheat pasta. Perfect for Italian recipes.", 300, 600, ["photo-1551462147-ff29053bfc14", "photo-1589829085413-56de8ae18c73"]),
    ("Rice Basmati 5kg", "RiceKing", "Premium aged basmati rice. Long grain, fragrant and fluffy.", 2000, 3500, ["photo-1586201375761-8385f4ea6d2c", "photo-1596040032929-7a20838e5c7c"]),
    ("Spice Mix Pack", "SpiceKing", "Pack of 5 authentic Pakistani spice mixes. Ready to use.", 1000, 1800, ["photo-1532336410466-1c0b1eb23315", "photo-1584990347449-a5d9d800c77d"]),
    ("Chocolate Bars Pack", "ChocoDelight", "Pack of 6 premium chocolate bars. Dark, milk and white.", 1500, 2500, ["photo-1549007994-cb92caebd54b", "photo-1571781926291-c477ebfd024b"]),
    ("Biscuits Pack", "Crunchy", "Pack of 12 assorted biscuits. Perfect with tea.", 500, 900, ["photo-1558961363-fa8fdf82db35", "photo-1587314168485-4f885de1b374"]),
    ("Juice Pack 1L", "FreshPress", "100% natural fruit juice. No added sugar or preservatives.", 400, 700, ["photo-1600271886742-f049cd451bba", "photo-1546173159-315724a31696"]),
]

# Count needed per category
needed = {
    'Electronics': 25 - 16,
    'Fashion': 25 - 21,
    'Home': 25 - 23,
    'Beauty': 25 - 14,
    'Sports': 25 - 16,
    'Toys': 25 - 13,
    'Books': 25 - 11,
    'Grocery': 25 - 14,
}

print("Products needed per category:")
for cat, count in needed.items():
    print(f"  {cat}: {count}")

# Generate products
all_new_products = []

# Electronics: need 9
for i, (name, brand, desc, price, orig, imgs) in enumerate(electronics_products):
    pid = 117 + i
    all_new_products.append({
        'id': f'p{pid}',
        'name': name,
        'brand': brand,
        'category': 'Electronics',
        'description': desc,
        'price': price,
        'originalPrice': orig,
        'images': [f'https://images.unsplash.com/{imgs[0]}?w=800&h=800&fit=crop', f'https://images.unsplash.com/{imgs[1]}?w=800&h=800&fit=crop'],
        'rating': round(random.uniform(4.0, 4.9), 1),
        'reviewCount': random.randint(50, 2000),
        'variants': [{"name": "Color", "options": ["Black", "White", "Silver"]}],
        'isFeatured': random.choice([True, False]),
        'isTrending': random.choice([True, False]),
        'isFlashSale': random.choice([True, False]),
    })

# Fashion: need 4
for i, (name, brand, desc, price, orig, imgs) in enumerate(fashion_products):
    pid = 126 + i
    all_new_products.append({
        'id': f'p{pid}',
        'name': name,
        'brand': brand,
        'category': 'Fashion',
        'description': desc,
        'price': price,
        'originalPrice': orig,
        'images': [f'https://images.unsplash.com/{imgs[0]}?w=800&h=800&fit=crop', f'https://images.unsplash.com/{imgs[1]}?w=800&h=800&fit=crop'],
        'rating': round(random.uniform(4.0, 4.9), 1),
        'reviewCount': random.randint(50, 2000),
        'variants': [{"name": "Color", "options": ["Black", "Navy", "Grey"]}, {"name": "Size", "options": ["S", "M", "L", "XL"]}],
        'isFeatured': random.choice([True, False]),
        'isTrending': random.choice([True, False]),
        'isFlashSale': random.choice([True, False]),
    })

# Home: need 2
for i, (name, brand, desc, price, orig, imgs) in enumerate(home_products):
    pid = 130 + i
    all_new_products.append({
        'id': f'p{pid}',
        'name': name,
        'brand': brand,
        'category': 'Home',
        'description': desc,
        'price': price,
        'originalPrice': orig,
        'images': [f'https://images.unsplash.com/{imgs[0]}?w=800&h=800&fit=crop', f'https://images.unsplash.com/{imgs[1]}?w=800&h=800&fit=crop'],
        'rating': round(random.uniform(4.0, 4.9), 1),
        'reviewCount': random.randint(50, 2000),
        'variants': [],
        'isFeatured': random.choice([True, False]),
        'isTrending': random.choice([True, False]),
        'isFlashSale': random.choice([True, False]),
    })

print(f"\nTotal new products to add: {len(all_new_products)}")
print("Done generating product templates")
