import 'package:flutter/material.dart';

class Pokemon {
  final String name;
  final String type;
  final String imagePath;
  final Map<String, int> stats;
  final String ability;
  final String weakness;
  final String description;
  final String role;
  final List<String> partners;
  final Color color;

  Pokemon({
    required this.name,
    required this.type,
    required this.imagePath,
    required this.stats,
    required this.ability,
    required this.weakness,
    required this.description,
    required this.role,
    required this.partners,
    required this.color,
  });
}