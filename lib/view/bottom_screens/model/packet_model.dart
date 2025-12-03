class PackageModel {
  final String name;
  final String subtitle;
  final String priceText;
  final String imagePath;
  final String? discountText;

  PackageModel({
    required this.name,
    required this.subtitle,
    required this.priceText,
    required this.imagePath,
    this.discountText,
  });
}