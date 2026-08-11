import re

file_path = r'D:\ModernCommerce\lib\data\mock\mock_data.dart'
with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

ids = re.findall(r"id: 'p(\d+)'", content)
nums = [int(x) for x in ids]
print(f'Total products: {len(nums)}')
print(f'Highest ID: p{max(nums)}')
print(f'Lowest ID: p{min(nums)}')
