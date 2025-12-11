import 'package:flutter/material.dart';
import '../models/pokemon_card.dart'; // Necesitamos el modelo para crear la carta
import '../data/firestore_service.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  // 1. Clave para validar el formulario
  final _formKey = GlobalKey<FormState>();

  // 2. Controladores (capturan lo que escribes)
  final _nameController = TextEditingController();
  final _expansionController = TextEditingController();

  // Variables para los selectores
  String _rarity = 'Común';
  bool _isWishlist = false;

  void _saveCard() {
    if (_formKey.currentState!.validate()) {
      // Creamos la carta (El ID lo ponemos null o vacío, Firebase lo decidirá)
      final newCard = PokemonCard(
        id: '', // Lo dejamos vacío, no importa
        name: _nameController.text,
        expansion: _expansionController.text,
        rarity: _rarity,
        isWishlist: _isWishlist,
      );

      // GUARDAMOS EN FIREBASE
      FirestoreService().addCard(newCard);

      // Cerramos la pantalla
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva Carta')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // Asignamos la "llave"
          child: Column(
            children: [
              // CAMPO NOMBRE
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del Pokémon',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '¡El nombre es obligatorio!';
                  }
                  return null;
                },
              ),

              // CAMPO EXPANSIÓN
              TextFormField(
                controller: _expansionController,
                decoration: const InputDecoration(
                  labelText: 'Expansión (Ej: 151)',
                ),
              ),

              const SizedBox(height: 20),

              // SELECTOR DE RAREZA
              DropdownButtonFormField<String>(
                value: _rarity,
                items: ['Común', 'Rara', 'Holo', 'Ultra Rara', 'Secreta']
                    .map(
                      (label) =>
                          DropdownMenuItem(value: label, child: Text(label)),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _rarity = value!),
                decoration: const InputDecoration(labelText: 'Rareza'),
              ),

              // SWITCH WISHLIST
              SwitchListTile(
                title: const Text('¿Está en tu Wishlist?'),
                value: _isWishlist,
                onChanged: (value) => setState(() => _isWishlist = value),
              ),

              const SizedBox(height: 20),

              // BOTÓN GUARDAR
              SizedBox(
                width: double.infinity, // Que ocupe todo el ancho
                child: ElevatedButton(
                  onPressed: _saveCard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Guardar Carta'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
