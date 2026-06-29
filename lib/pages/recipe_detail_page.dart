import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../services/api_service.dart';

class RecipeDetailPage extends StatefulWidget {
  final String id;
  final String title;
  final String imageUrl;

  const RecipeDetailPage({super.key, required this.id, required this.title, required this.imageUrl});

  @override
  State<RecipeDetailPage> createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {
  final ApiService apiService = ApiService();
  Map<String, dynamic>? recipeDetail;
  late Box favoritesBox;

  @override
  void initState() {
    super.initState();
    favoritesBox = Hive.box('favorites');
    loadRecipeDetail();
  }

  void loadRecipeDetail() async {
    final detail = await apiService.fetchRecipeDetail(widget.id);
    setState(() => recipeDetail = detail);
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = favoritesBox.containsKey(widget.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            stretch: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(widget.title,
                  style: GoogleFonts.orbitron(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: "recipe_${widget.id}",
                    child: Image.network(widget.imageUrl, fit: BoxFit.cover),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xFF0A0A0A)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: const Color(0xFFFF3131)),
                onPressed: () {
                  setState(() {
                    if (isFavorite) {
                      favoritesBox.delete(widget.id);
                    } else {
                      favoritesBox.put(widget.id, {"id": widget.id, "title": widget.title, "imageUrl": widget.imageUrl});
                    }
                  });
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: recipeDetail == null
                  ? const Center(child: CircularProgressIndicator(color: Color(0xFFFF3131)))
                  : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle("Ingrédients"),
                  const SizedBox(height: 10),
                  ..._buildIngredientsList(),
                  const SizedBox(height: 30),
                  _buildSectionTitle("Instructions"),
                  const SizedBox(height: 10),
                  Text(
                    recipeDetail!["strInstructions"] ?? "",
                    style: GoogleFonts.poppins(fontSize: 16, height: 1.6, color: Colors.white70),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Container(width: 4, height: 24, decoration: BoxDecoration(color: const Color(0xFFFF3131), borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 10),
        Text(title, style: GoogleFonts.orbitron(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
      ],
    );
  }

  List<Widget> _buildIngredientsList() {
    List<Widget> widgets = [];
    for (int i = 1; i <= 20; i++) {
      final ing = recipeDetail!["strIngredient$i"];
      final measure = recipeDetail!["strMeasure$i"];
      if (ing != null && ing.isNotEmpty) {
        widgets.add(Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(15)),
          child: Row(
            children: [
              const Icon(Icons.radio_button_checked, color: Color(0xFFFF3131), size: 16),
              const SizedBox(width: 12),
              Expanded(child: Text("$ing - $measure", style: GoogleFonts.poppins(color: Colors.white))),
            ],
          ),
        ));
      }
    }
    return widgets;
  }
}