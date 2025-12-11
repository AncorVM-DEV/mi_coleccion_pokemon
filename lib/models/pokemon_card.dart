class PokemonCard {
  String id;
  String name;
  String expansion;
  String rarity;
  bool isWishlist;

  PokemonCard({
    required this.id,
    required this.name,
    required this.expansion,
    required this.rarity,
    this.isWishlist = false,
  });

  //Convertir Carta -> Mapa (para guardar como JSON)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'expansion': expansion,
      'rarity': rarity,
      'isWishlist': isWishlist,
    };
  }

  //Convertir Mapa -> Carta (para leer del disco)
  factory PokemonCard.fromJson(Map<String, dynamic> json) {
    return PokemonCard(
      id: json['id'],
      name: json['name'],
      expansion: json['expansion'],
      rarity: json['rarity'],
      isWishlist: json['isWishlist'],
    );
  }
}
