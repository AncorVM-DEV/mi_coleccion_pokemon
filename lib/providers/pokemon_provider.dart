import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/pokemon_card.dart';

class PokemonProvider extends ChangeNotifier {
  List<PokemonCard> _cards = [];

  List<PokemonCard> get cards => _cards;

  PokemonProvider() {
    loadCards();
  }

  // Cargar cartas guardadas
  Future<void> loadCards() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cardsString = prefs.getString('pokemon_cards');

    if (cardsString != null) {
      final List<dynamic> cardsJson = jsonDecode(cardsString);
      // Aquí el modelo ya debe tener imageUrl para que no falle
      _cards = cardsJson.map((json) => PokemonCard.fromJson(json)).toList();
      notifyListeners();
    }
  }

  // Guardar cartas
  Future<void> _saveCards() async {
    final prefs = await SharedPreferences.getInstance();
    final String cardsString = jsonEncode(
      _cards.map((c) => c.toJson()).toList(),
    );
    await prefs.setString('pokemon_cards', cardsString);
  }

  // Agregar carta
  void addCard(PokemonCard card) {
    _cards.add(card);
    _saveCards();
    notifyListeners();
  }

  // Eliminar carta
  void removeCard(String id) {
    _cards.removeWhere((card) => card.id == id);
    _saveCards();
    notifyListeners();
  }

  // Favorito
  void toggleWishlist(String id) {
    final index = _cards.indexWhere((card) => card.id == id);
    if (index != -1) {
      _cards[index].isWishlist = !_cards[index].isWishlist;
      _saveCards();
      notifyListeners();
    }
  }
}
