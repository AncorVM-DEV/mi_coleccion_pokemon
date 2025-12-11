import 'dart:convert'; // Para convertir a JSON
import 'package:shared_preferences/shared_preferences.dart';
import '../models/pokemon_card.dart';

class CardService {
  // Guardamos las cartas con esta etiqueta
  static const String _key = 'mis_cartas_pokemon';

  // GUARDAR LISTA
  static Future<void> saveCards(List<PokemonCard> cards) async {
    final prefs = await SharedPreferences.getInstance();
    // 1. Convertimos cada carta a mapa y luego todo a texto (String)
    final String data = json.encode(cards.map((c) => c.toJson()).toList());
    // 2. Guardamos ese texto en el móvil
    await prefs.setString(_key, data);
  }

  // LEER LISTA
  static Future<List<PokemonCard>> getCards() async {
    final prefs = await SharedPreferences.getInstance();
    // 1. Intentamos leer el texto guardado
    final String? data = prefs.getString(_key);

    if (data == null) {
      return []; // Si no hay nada guardado, devolvemos lista vacía
    }

    // 2. Si hay datos, los convertimos de texto a Lista de Objetos
    final List<dynamic> decodedData = json.decode(data);
    return decodedData.map((item) => PokemonCard.fromJson(item)).toList();
  }
}
