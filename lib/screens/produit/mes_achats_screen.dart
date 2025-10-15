import 'package:flutter/material.dart';

class MesAchatsScreen extends StatelessWidget {
  final Function(Widget?)? showPageCallback;
  final List<dynamic> achats;

  const MesAchatsScreen({Key? key, this.showPageCallback, required this.achats}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Achats'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: achats.isEmpty
          ? const Center(child: Text("Aucun achat pour l'instant."))
          : ListView.builder(
              itemCount: achats.length,
              itemBuilder: (context, index) {
                final produit = achats[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: produit['photo'] != null
                        ? Image.network(produit['photo'], width: 50, height: 50, fit: BoxFit.cover)
                        : const Icon(Icons.shopping_bag),
                    title: Text(produit['type'] ?? 'Produit'),
                    subtitle: Text(produit['description'] ?? ''),
                  ),
                );
              },
            ),
    );
  }
}