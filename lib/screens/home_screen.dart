import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <--- ARREGLA EL ERROR DE PROVIDER
import 'dart:math'; // <--- ARREGLA EL ERROR DE RANDOM
import '../providers/pokemon_provider.dart'; // <--- ARREGLA ERROR DE POKEMONPROVIDER
import '../models/pokemon_card.dart'; // <--- ARREGLA ERROR DE POKEMONCARD

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos listen: true (por defecto) aquí porque queremos que se redibuje la lista
    final pokemonProvider = Provider.of<PokemonProvider>(context);
    final cards = pokemonProvider.cards;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Colección Pokémon'),
        backgroundColor: Colors.redAccent,
      ),
      body: cards.isEmpty
          ? const Center(child: Text("No tienes cartas aún. ¡Agrega una!"))
          : ListView.builder(
              itemCount: cards.length,
              itemBuilder: (context, index) {
                final card = cards[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    // Si tiene imagen, la mostramos. Si no, mostramos la letra Rarity
                    leading: card.imageUrl != null
                        ? Image.network(card.imageUrl!, width: 50)
                        : CircleAvatar(
                            backgroundColor: Colors.amber,
                            child: Text(card.rarity[0].toUpperCase()),
                          ),
                    title: Text(
                      card.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("${card.expansion} - ${card.rarity}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            card.isWishlist
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: card.isWishlist ? Colors.red : Colors.grey,
                          ),
                          onPressed: () {
                            pokemonProvider.toggleWishlist(card.id);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.grey),
                          onPressed: () {
                            pokemonProvider.removeCard(card.id);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.redAccent,
        onPressed: () {
          // Generamos ID aleatorio
          final randomId = Random().nextInt(1000).toString();

          final newCard = PokemonCard(
            id: randomId,
            name: "Charizard #$randomId",
            expansion: "Obsidian Flames",
            rarity: "Rare",
            // URL de prueba
            imageUrl: "https://images.pokemontcg.io/sv3/125_hires.png",
          );

          // Usamos listen: false porque estamos dentro de un evento (onPressed)
          Provider.of<PokemonProvider>(context, listen: false).addCard(newCard);

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("¡Carta agregada!")));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
