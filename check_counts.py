file_path = r'D:\ModernCommerce\lib\data\mock\mock_data.dart'
with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

insertion_marker = '  static const List<Address> addresses = ['
pos = content.find(insertion_marker)
print('Insertion point found:', pos != -1, 'at position', pos)

categories = ['Electronics', 'Fashion', 'Home', 'Beauty', 'Sports', 'Toys', 'Books', 'Grocery']
for cat in categories:
    pattern = "category: '" + cat + "'"
    count = content.count(pattern)
    needed = 25 - count
    print(f'{cat}: {count} (need {needed} more)')
