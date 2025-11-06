// Widget de prueba para verificar conexión con Firestore
// Añade este widget temporalmente a tu pantalla de juego para ver el estado

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FirestoreDebugWidget extends StatelessWidget {
  final FirebaseFirestore firestore;

  const FirestoreDebugWidget({super.key, required this.firestore});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: firestore
          .collection('matches')
          .doc('match_1')
          .collection('areas')
          .doc('area_one')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Container(
            color: Colors.red,
            padding: const EdgeInsets.all(8),
            child: Text(
              'Error: ${snapshot.error}',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          );
        }

        if (!snapshot.hasData) {
          return Container(
            color: Colors.orange,
            padding: const EdgeInsets.all(8),
            child: const Text(
              'Conectando a Firestore...',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          );
        }

        final data = snapshot.data!.data() as Map<String, dynamic>?;
        final cards = data?['cards'] as List<dynamic>? ?? [];

        return Container(
          color: Colors.green,
          padding: const EdgeInsets.all(8),
          child: Text(
            'Conectado! Area 1 tiene ${cards.length} cartas',
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        );
      },
    );
  }
}
