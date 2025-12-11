import 'package:flutter/material.dart';
import '../data/firestore_service.dart';
import '../models/pokemon_card.dart';
import 'add_card_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Colección Cartas Pokemon'),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<List<PokemonCard>>(
        stream: FirestoreService().getCardsStream(),
        builder: (context, snapshot) {
          if (snapshot.hasError)
            return Center(child: Text('Error: ${snapshot.error}'));
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final cards = snapshot.data ?? [];

          if (cards.isEmpty)
            return const Center(child: Text('La nube está vacía'));

          return ListView.builder(
            itemCount: cards.length,
            itemBuilder: (context, index) {
              final card = cards[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: const Icon(
                    Icons.catching_pokemon,
                    color: Colors.red,
                  ),
                  title: Text(card.name),
                  subtitle: Text('${card.expansion} - ${card.rarity}'),
                  trailing: card.isWishlist
                      ? const Icon(Icons.star, color: Colors.amber)
                      : null,
                  onTap: () {
                    // <--- 2. AQUÍ ESTABA EL PROBLEMA (Estaba comentado)
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(card: card),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddCardScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
