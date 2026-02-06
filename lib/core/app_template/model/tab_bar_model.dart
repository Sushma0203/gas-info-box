class TabBarModel {
  final String title;
  final String slug;
  final int rank;
  final String? count;
  final String? svgActiveIcon;
  final String? svgInactiveIcon;

  // Normal constructor
  TabBarModel({
    required this.title,
    required this.slug,
    required this.rank,
    this.count,
    this.svgActiveIcon,
    this.svgInactiveIcon,
  });

  // Factory constructor for creating TabBarModel from a Map (deserialization)
  factory TabBarModel.fromJson(Map<String, dynamic> json) {
    return TabBarModel(
      title: json['title'] ?? '',
      slug: json['slug'] ?? '',
      rank: json['rank'] ?? 0,
      count: json['count'],
      svgActiveIcon: json['svgActiveIcon'],
      svgInactiveIcon: json['svgInactiveIcon'],
    );
  }

  // Method to convert TabBarModel to a Map (serialization)
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'slug': slug,
      'rank': rank,
      'count': count,
      'svgActiveIcon': svgActiveIcon,
      'svgInactiveIcon': svgInactiveIcon,
    };
  }

  // CopyWith method to create a copy of the current instance with modified fields
  TabBarModel copyWith({
    String? title,
    String? slug,
    int? rank,
    String? slugStatusCode,
    String? count,
    String? svgActiveIcon,
    String? svgInactiveIcon,
  }) {
    return TabBarModel(
      title: title ?? this.title,
      slug: slug ?? this.slug,
      rank: rank ?? this.rank,
      count: count ?? this.count,
      svgActiveIcon: svgActiveIcon ?? this.svgActiveIcon,
      svgInactiveIcon: svgInactiveIcon ?? this.svgInactiveIcon,
    );
  }
}
