import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SaveArtikelPage extends StatelessWidget {
  const SaveArtikelPage({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('saved_articles');

    return Scaffold(
      backgroundColor: const Color(0xFFF8F3E8),

      appBar: AppBar(
        backgroundColor: const Color(0xFF3E472D),

        title: const Text(
          'Save Artikel',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, box, _) {
          if (box.isEmpty) {
            return const Center(
              child: Text(
                'Belum ada artikel disimpan',
              ),
            );
          }

          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final data = box.getAt(index);

              return Card(
                color: const Color(0xFF83B16A),
                margin: const EdgeInsets.all(12),

                child: ListTile(
                  leading: Image.asset(
                    data['image'],
                    width: 60,
                    fit: BoxFit.cover,
                  ),

                  title: Text(
                    data['title'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  trailing: IconButton(
                    onPressed: () {
                      box.deleteAt(index);
                    },

                    icon: const Icon(
                      Icons.bookmark,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}