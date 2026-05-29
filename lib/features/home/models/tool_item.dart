class ToolItem {
  const ToolItem({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.keywords,
    required this.iconCodePoint,
    required this.route,
  });

  final String id;
  final String name;
  final String description;
  final String category;
  final List<String> keywords;
  final int iconCodePoint;
  final String route;
}
