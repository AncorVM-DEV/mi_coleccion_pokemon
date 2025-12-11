class PokemonCard {
  String id;
  String name;
  String expansion;
  String rarity;
  String? imageUrl; // <--- ESTO ES LO QUE TE FALTA
  bool isWishlist;

  PokemonCard({
    required this.id,
    required this.name,
    required this.expansion,
    required this.rarity,
    this.imageUrl,
    this.isWishlist = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'expansion': expansion,
      'rarity': rarity,
      'imageUrl': imageUrl,
      'isWishlist': isWishlist,
    };
  }

  factory PokemonCard.fromJson(Map<String, dynamic> json) {
    return PokemonCard(
      id: json['id'],
      name: json['name'],
      expansion: json['expansion'],
      rarity: json['rarity'],
      imageUrl: json['imageUrl'],
      isWishlist: json['isWishlist'] ?? false,
    );
  }
}
