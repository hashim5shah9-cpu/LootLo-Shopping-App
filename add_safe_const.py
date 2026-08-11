import re
import os

def add_safe_const(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    original = content
    
    # Add const to SizedBox()
    content = re.sub(r'(?<!: )(?<!const )(?<!\w)SizedBox\(\)', r'const SizedBox()', content)
    
    # Add const to Icon() with constant icons (no dynamic color/size)
    # Only when it's a simple Icon(Icons.xxx) without color parameter
    content = re.sub(r'(?<!: )(?<!const )Icon\(Icons\.([a-zA-Z_]+)\)', r'const Icon(Icons.\1)', content)
    
    # Add const to CircularProgressIndicator()
    content = re.sub(r'(?<!: )(?<!const )CircularProgressIndicator\(', r'const CircularProgressIndicator(', content)
    
    # Add const to Text() with constant strings
    content = re.sub(r"Text\('([^']*)'\)", lambda m: f"const Text('{m.group(1)}')" if '$' not in m.group(1) and '{' not in m.group(1) else m.group(0), content)
    
    if content != original:
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(content)
        return True
    return False

# Process key feature files
feature_files = []
for root, dirs, files in os.walk(r'D:\ModernCommerce\lib\features'):
    for file in files:
        if file.endswith('.dart'):
            feature_files.append(os.path.join(root, file))

changed = 0
for filepath in feature_files:
    if add_safe_const(filepath):
        changed += 1
        print(f'Updated: {filepath}')

print(f'\nTotal files updated: {changed}')
