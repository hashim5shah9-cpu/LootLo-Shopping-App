import sys
sys.stdout.reconfigure(encoding='utf-8')
file_path = r'D:\ModernCommerce\lib\data\mock\mock_data.dart'
with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

import re
ids = re.findall(r"id: 'p(\d+)'", content)
nums = [int(x) for x in ids]
print(f'Total products: {len(nums)}')
print(f'Highest ID: p{max(nums)}')
print(f'Last 5 IDs: {sorted(set(nums))[-5:]}')

# Find where to insert - look for the last product before deals
deals_start = content.find('  static final List<Deal> deals')
if deals_start != -1:
    # Find the last ] before deals
    last_bracket = content.rfind('],', 0, deals_start)
    print(f'Deals start at position: {deals_start}')
    print(f'Last ] before deals at position: {last_bracket}')
    if last_bracket != -1:
        print(f'Context around last bracket:')
        print(repr(content[last_bracket-50:last_bracket+50]))
