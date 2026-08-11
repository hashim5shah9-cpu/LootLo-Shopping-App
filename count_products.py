import re

file_path = r'D:\ModernCommerce\lib\data\mock\mock_data.dart'
with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

categories = ['Electronics', 'Fashion', 'Home', 'Beauty', 'Sports', 'Toys', 'Books', 'Grocery']
for cat in categories:
    pattern = "category: '" + cat + "'"
    count = len(re.findall(re.escape(pattern), content))
    print(f'{cat}: {count} products')
