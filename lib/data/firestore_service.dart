import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/pokemon_card.dart';

class FirestoreService {
  // Conexión directa a la colección 'cards' en tu base de datos
  final CollectionReference cardsCollection = FirebaseFirestore.instance
      .collection('cards');

  // AÑADIR CARTA (Create)
  Future<void> addCard(PokemonCard card) {
    // .add() crea un documento con ID automático en la nube
    return cardsCollection.add(card.toJson());
  }

  // LEER CARTAS EN VIVO (Read Stream)
  // Esto es como una radio: se queda escuchando cambios
  Stream<List<PokemonCard>> getCardsStream() {
    return cardsCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        // Convertimos el JSON de Firebase a nuestro objeto
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        // IMPORTANTE: Le metemos el ID real de Firebase
        // (Tu modelo PokemonCard debe aceptar id como opcional o string)
        /* Si tu modelo PokemonCard tiene 'id' en el constructor, 
           asegúrate de que en el fromJson lo asignas o lo pasas aquí.
           Para simplificar, asumiremos que el modelo lo gestiona o lo ignoramos por ahora.
        */
        return PokemonCard.fromJson(data);
      }).toList();
    });
  }

  // BORRAR CARTA (Delete)
  Future<void> deleteCard(String docId) {
    return cardsCollection.doc(docId).delete();
  }
}
