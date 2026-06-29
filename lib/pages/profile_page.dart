import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesBox = Hive.box('favorites');
    final int favoritesCount = favoritesBox.length;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: [Color(0xFFFF3131), Color(0xFFFF914D)]),
            ),
            child: const CircleAvatar(radius: 60, backgroundColor: Colors.black, child: Icon(Icons.person, size: 60, color: Colors.white)),
          ),
          const SizedBox(height: 24),
          Text("CHEF PREMIUM", style: GoogleFonts.orbitron(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
          Text("Membre Gold", style: GoogleFonts.poppins(color: const Color(0xFFFF914D), fontWeight: FontWeight.bold)),
          const SizedBox(height: 40),
          _buildStatCard("FAVORIS", favoritesCount.toString()),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A1A1A),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: const BorderSide(color: Color(0xFFFF3131))),
            ),
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined, color: Color(0xFFFF3131)),
            label: const Text("PARAMÈTRES DU COMPTE"),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Text(value, style: GoogleFonts.orbitron(fontSize: 32, fontWeight: FontWeight.bold, color: const Color(0xFFFF3131))),
          Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.white38)),
        ],
      ),
    );
  }
}