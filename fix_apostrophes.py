file_path = r'D:\ModernCommerce\lib\data\mock\mock_data.dart'
with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

# Fix unescaped apostrophes in single-quoted strings
# Replace children's with children\'s
content = content.replace("children's", "children\\'s")
content = content.replace("women's", "women\\'s")
content = content.replace("men's", "men\\'s")
content = content.replace("baby's", "baby\\'s")
content = content.replace("kid's", "kid\\'s")
content = content.replace("mom's", "mom\\'s")
content = content.replace("dad's", "dad\\'s")
content = content.replace("today's", "today\\'s")
content = content.replace("user's", "user\\'s")
content = content.replace("customer's", "customer\\'s")
content = content.replace("reader's", "reader\\'s")
content = content.replace("writer's", "writer\\'s")
content = content.replace("player's", "player\\'s")
content = content.replace("gamer's", "gamer\\'s")
content = content.replace("learner's", "learner\\'s")
content = content.replace("athlete's", "athlete\\'s")

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(content)

print("Fixed apostrophes in strings")
