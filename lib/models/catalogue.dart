class CatalogModel {
  static List<Item> items = [
    // Item(
    //   id: 1,
    //   name: "iphone duo",
    //   desc: "foldable phone",
    //   price: 999,
    //   color: "#33505a",
    //   image: "https://media-ik.croma.com/Croma%20Assets/Communication/Mobiles/Images/324961_0_tMpMUqbNZ.png?updatedAt=1789031807110",
    // ),
  ];
}

class Item {
  final num id;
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

  factory Item.fromMap(Map<String, dynamic> map) {           //factory constructor to convert a JSON map into an actual object
    // tellin to take values from map    , map se class bnaya
    return Item(
      id: map["id"],
      name: map["name"],
      desc: map["desc"],
      price: map["price"],
      color: map["color"],
      image: map["image"],
    );
  }
  toMap() => {
    // class se map  (item backto map)
    "id": id,
    "name": name,
    "desc": desc,
    "price": price,
    "color": color,
    "image": image,
  };
}
