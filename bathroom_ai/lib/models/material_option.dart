import 'package:flutter/material.dart';

class MaterialOption {
  final String id;
  final String name;
  final String description;
  final Color color;
  final String? textureUrl;

  const MaterialOption({
    required this.id,
    required this.name,
    required this.description,
    required this.color,
    this.textureUrl,
  });
}
