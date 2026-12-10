class Item {
  final String id;
  final String name;
  final String desc;
  final num price;
  final String color;
  final String image;

  Item({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.color,
    required this.image,
  });

  final products = [
    Item(
      id: "hello1",
      name: "iphone duo",
      desc: "foldable phone",
      price: 300000,
      color: "#33505a",
      image: "https://media-ik.croma.com/Croma%20Assets/Communication/Mobiles/Images/324961_0_tMpMUqbNZ.png?updatedAt=1789031807110",
    ),
  ];
}
