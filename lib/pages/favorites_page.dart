import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'recipe_detail_page.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesBox = Hive.box('favorites');

    return ValueListenableBuilder(
      valueListenable: favoritesBox.listenable(),
      builder: (context, box, _) {
        if (box.isEmpty) {
          return Center(child: Text("Vos coups de cœur apparaîtront ici", style: GoogleFonts.poppins(color: Colors.white38)));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: box.length,
          itemBuilder: (context, index) {
            final recipe = box.getAt(index);
            return Card(
              color: const Color(0xFF121212),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(8),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(recipe["imageUrl"], width: 60, height: 60, fit: BoxFit.cover),
                ),
                title: Text(recipe["title"], style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white)),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFFF3131)),
                  onPressed: () => favoritesBox.deleteAt(index),
                ),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RecipeDetailPage(id: recipe["id"], title: recipe["title"], imageUrl: recipe["imageUrl"]))),
              ),
            );
          },
        );
      },
    );
  }
}