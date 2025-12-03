class MenuItem {
  final String image;
  final String name;
  final double rating;
  final double price;

  MenuItem(this.image, this.name, this.rating, this.price);
}

List<MenuItem> sampleItems = [
  MenuItem("assets/images/gold_package.jpg", "Milk Shake", 4.8, 150,),
  MenuItem("assets/images/gold_package.jpg", "Thick Shake", 4.8, 150),
  MenuItem("assets/images/gold_package.jpg", "Orange Mocktail", 4.8, 150),
  MenuItem("assets/images/gold_package.jpg", "Strawberry Juice", 4.8, 150),
  MenuItem("assets/images/gold_package.jpg", "Chocolate Shake", 4.8, 150),
  MenuItem("assets/images/gold_package.jpg", "Watermelon Juice", 4.8, 150),
];