class HomeCategory {
  const HomeCategory({required this.id, required this.name, required this.icon});

  final String id;
  final String name;
  final String icon;

  factory HomeCategory.fromJson(Map<String, dynamic> json) => HomeCategory(
        id: json['id'] as String,
        name: json['name'] as String,
        icon: json['icon'] as String,
      );

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'icon': icon};
}

class PromoBanner {
  const PromoBanner({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.colorSeed,
    this.actionLabel,
  });

  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final int colorSeed;
  final String? actionLabel;

  factory PromoBanner.fromJson(Map<String, dynamic> json) => PromoBanner(
        id: json['id'] as String,
        title: json['title'] as String,
        subtitle: json['subtitle'] as String,
        imageUrl: json['imageUrl'] as String,
        colorSeed: json['colorSeed'] as int,
        actionLabel: json['actionLabel'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'imageUrl': imageUrl,
        'colorSeed': colorSeed,
        'actionLabel': actionLabel,
      };
}
