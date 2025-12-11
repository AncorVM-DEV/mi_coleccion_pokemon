import 'package:flutter/material.dart';
import '../models/pokemon_card.dart';
import '../data/firestore_service.dart'; // <--- 1. Importante: Importar el servicio

class DetailScreen extends StatelessWidget {
  final PokemonCard card;

  const DetailScreen({super.key, required this.card});

  // Función para borrar
  void _deleteCard(BuildContext context) async {
    // Verificamos que tenga ID (por seguridad)
    if (card.id == null || card.id!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error: No se puede borrar una carta sin ID'),
        ),
      );
      return;
    }

    // Llamamos a Firebase para borrar
    await FirestoreService().deleteCard(card.id!);

    // Volvemos atrás
    if (context.mounted) {
      Navigator.pop(context); // Cierra el diálogo
      Navigator.pop(
        context,
      ); // Cierra la pantalla de detalle y vuelve a la lista

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Carta eliminada de la nube')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(card.name),
        backgroundColor: Colors.redAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('¿Borrar carta?'),
                  content: Text(
                    'Vas a borrar a ${card.name} de Firebase para siempre.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Cancelar'),
                    ),
                    TextButton(
                      onPressed: () => _deleteCard(
                        ctx,
                      ), // <--- 2. Llamamos a la nueva función
                      child: const Text(
                        'Borrar',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      // ... El resto del body sigue igual (foto, textos, etc.)
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Aquí pon tu diseño bonito con la imagen si la tienes
            if (card.imageUrl != null)
              Image.network(card.imageUrl!, height: 200),
            Text(
              card.name,
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text('${card.expansion} - ${card.rarity}'),
          ],
        ),
      ),
    );
  }
}
