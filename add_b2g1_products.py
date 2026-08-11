import sys
sys.stdout.reconfigure(encoding='utf-8')
file_path = r'D:\ModernCommerce\lib\data\mock\mock_data.dart'
with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

# B2G1 products to add
b2g1_products = """
    Product(
      id: 'p189',
      name: 'Premium Face Wash',
      brand: 'GlowLab',
      category: 'Beauty',
      description: 'Gentle foaming face wash for all skin types. Removes dirt and excess oil.',
      price: 799,
      originalPrice: 1200,
      images: [
        'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1596755389378-c31d21fd1273?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 890,
      reviews: [
        Review(
          userName: 'Ayesha K.',
          rating: 5,
          comment: 'My skin feels so clean after using this.',
          date: DateTime(2026, 3, 12),
        ),
      ],
      isB2G1: true,
    ),
    Product(
      id: 'p190',
      name: 'Organic Honey 500g',
      brand: 'BeeBest',
      category: 'Grocery',
      description: 'Pure organic honey harvested from local farms. No additives or preservatives.',
      price: 899,
      originalPrice: 1400,
      images: [
        'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1559598467-f8b76c8155d0?w=800&h=800&fit=crop',
      ],
      rating: 4.8,
      reviewCount: 1234,
      reviews: [
        Review(
          userName: 'Hassan R.',
          rating: 5,
          comment: 'Best honey I have tasted. Pure and natural.',
          date: DateTime(2026, 4, 5),
        ),
      ],
      isB2G1: true,
    ),
    Product(
      id: 'p191',
      name: 'Cotton T-Shirt Pack',
      brand: 'UrbanWear',
      category: 'Fashion',
      description: 'Pack of 3 premium cotton t-shirts. Comfortable fit for everyday wear.',
      price: 1299,
      originalPrice: 1999,
      images: [
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1581655353564-df123a1eb820?w=800&h=800&fit=crop',
      ],
      rating: 4.4,
      reviewCount: 567,
      reviews: [
        Review(
          userName: 'Ali M.',
          rating: 4,
          comment: 'Good quality fabric and comfortable fit.',
          date: DateTime(2026, 2, 20),
        ),
      ],
      isB2G1: true,
    ),
    Product(
      id: 'p192',
      name: 'Stainless Steel Water Bottle',
      brand: 'HydraLife',
      category: 'Sports',
      description: '1L insulated water bottle. Keeps water cold for 24 hours.',
      price: 1499,
      originalPrice: 2200,
      images: [
        'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1570831739435-6601aa3fa4fb?w=800&h=800&fit=crop',
      ],
      rating: 4.7,
      reviewCount: 2345,
      reviews: [
        Review(
          userName: 'Sara J.',
          rating: 5,
          comment: 'Keeps water cold all day. Love this bottle!',
          date: DateTime(2026, 5, 15),
        ),
      ],
      isB2G1: true,
    ),
    Product(
      id: 'p193',
      name: 'Wireless Mouse',
      brand: 'TechPro',
      category: 'Electronics',
      description: 'Ergonomic wireless mouse with 2.4GHz connection. Perfect for work and gaming.',
      price: 999,
      originalPrice: 1500,
      images: [
        'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1615783233731-6c85227b7b86?w=800&h=800&fit=crop',
      ],
      rating: 4.6,
      reviewCount: 789,
      reviews: [
        Review(
          userName: 'Omar F.',
          rating: 5,
          comment: 'Smooth and responsive. Great value for money.',
          date: DateTime(2026, 1, 30),
        ),
      ],
      isB2G1: true,
    ),
    Product(
      id: 'p194',
      name: 'Kids Backpack',
      brand: 'PlayNest',
      category: 'Toys',
      description: 'Durable kids backpack with cartoon design. Perfect for school and trips.',
      price: 1199,
      originalPrice: 1800,
      images: [
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800&h=800&fit=crop',
        'https://images.unsplash.com/photo-1596473536748-5b703aed95a6?w=800&h=800&fit=crop',
      ],
      rating: 4.5,
      reviewCount: 456,
      reviews: [
        Review(
          userName: 'Fatima A.',
          rating: 5,
          comment: 'My daughter loves this backpack. Very sturdy.',
          date: DateTime(2026, 6, 10),
        ),
      ],
      isB2G1: true,
    ),
"""

# Find the last ] before deals section and insert before it
deals_start = content.find('  static final List<Deal> deals')
if deals_start == -1:
    print("ERROR: Could not find deals section")
    exit(1)

# Find the last product entry before deals
last_product_end = content.rfind('    ),\n  ];', 0, deals_start)
if last_product_end == -1:
    print("ERROR: Could not find products list end")
    exit(1)

# Insert B2G1 products before deals
new_content = content[:last_product_end] + '    ),\n' + b2g1_products + content[last_product_end + len('    ),'):]

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(new_content)

print("Added 6 B2G1 products (p189-p194)")
print("Total products: 188 -> 194")
