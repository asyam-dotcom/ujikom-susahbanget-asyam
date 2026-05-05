import 'package:flutter/material.dart';
import '../models/pokemon.dart';

class DetailScreen extends StatelessWidget {
  final Pokemon pokemon;

  const DetailScreen({Key? key, required this.pokemon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pokemon.color,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Header Gambar
          Expanded(
            flex: 2,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 0,
                  child: Text(
                    pokemon.name.toUpperCase(),
                    style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.w900,
                      color: Colors.white.withOpacity(0.2),
                    ),
                  ),
                ),
                Hero(
                  tag: pokemon.name,
                  child: Image.asset(
                    pokemon.imagePath,
                    height: 250,
                    fit: BoxFit.contain,
                    errorBuilder: (ctx, err, stack) => const Icon(Icons.error, size: 100, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          // Body Detail Putih melengkung di atas
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Info Utama
                    Text(pokemon.name, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(pokemon.type, style: TextStyle(fontSize: 18, color: pokemon.color, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    
                    // Deskripsi
                    Text(pokemon.description, style: const TextStyle(fontSize: 16, color: Colors.black87, height: 1.5)),
                    const SizedBox(height: 24),

                    // Stats Bar UI Bagus
                    const Text("Base Stats", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ...pokemon.stats.entries.map((stat) => _buildStatBar(stat.key, stat.value, pokemon.color)).toList(),
                    
                    const SizedBox(height: 24),
                    
                    // Informasi Tambahan
                    _buildInfoCard("Ability", pokemon.ability),
                    _buildInfoCard("Role", pokemon.role),
                    _buildInfoCard("Weakness", pokemon.weakness),
                    
                    const SizedBox(height: 20),
                    const Text("Partner Cocok", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: pokemon.partners.map((partner) => Chip(
                        label: Text(partner, style: const TextStyle(color: Colors.white)),
                        backgroundColor: pokemon.color,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      )).toList(),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  // Widget untuk Stats Bar
  Widget _buildStatBar(String title, int value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          SizedBox(width: 70, child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))),
          SizedBox(width: 40, child: Text(value.toString(), style: const TextStyle(fontWeight: FontWeight.bold))),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: value / 150, // asumsi max stat 150
                backgroundColor: Colors.grey[200],
                color: color,
                minHeight: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget untuk Card Info
  Widget _buildInfoCard(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }
}