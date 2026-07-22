class Channel {
  final String name;
  final String description;
  final String logo;
  final String url;
  final String category;
  final bool isFavorite;

  const Channel({
    required this.name,
    required this.description,
    required this.logo,
    required this.url,
    required this.category,
    this.isFavorite = false,
  });
}