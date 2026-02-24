import 'package:flutter/material.dart';
import '../models/spa_style.dart';
import '../models/material_option.dart';
import '../models/fixture_finish.dart';

class MockData {
  static const List<SpaStyle> spaStyles = [
    SpaStyle(
      id: 'style_modern_stone',
      name: 'Modern Stone Spa',
      description: 'Clean lines with organic stone textures.',
      previewImageUrl: 'https://images.unsplash.com/photo-1552321554-5fefe8c9ef14?q=80&w=600&auto=format&fit=crop',
    ),
    SpaStyle(
      id: 'style_japanese_onsen',
      name: 'Japanese Onsen',
      description: 'Minimalist wood and stone harmony.',
      previewImageUrl: 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?q=80&w=600&auto=format&fit=crop',
    ),
    SpaStyle(
      id: 'style_scandi_clean',
      name: 'Scandinavian Clean',
      description: 'Bright, airy, and functional minimalism.',
      previewImageUrl: 'https://images.unsplash.com/photo-1595515106969-1ce29566ff1c?q=80&w=600&auto=format&fit=crop',
    ),
    SpaStyle(
      id: 'style_warm_wood',
      name: 'Warm Wood Minimal',
      description: 'Cozy warmth with natural timber accents.',
      previewImageUrl: 'https://images.unsplash.com/photo-1507652313519-d4e9174996dd?q=80&w=600&auto=format&fit=crop',
    ),
    SpaStyle(
      id: 'style_marble_serenity',
      name: 'Marble Serenity',
      description: 'Luxurious white marble with soft light.',
      previewImageUrl: 'https://images.unsplash.com/photo-1585541332984-6ef2073995f7?q=80&w=600&auto=format&fit=crop',
    ),
  ];

  static const List<MaterialOption> materials = [
    MaterialOption(
      id: 'mat_natural_stone',
      name: 'Natural Stone',
      description: 'Rough-hewn organic texture',
      color: Color(0xFF8D8A83),
    ),
    MaterialOption(
      id: 'mat_marble_white',
      name: 'Marble White',
      description: 'Elegant polished surface',
      color: Color(0xFFF0F0F0),
    ),
    MaterialOption(
      id: 'mat_warm_wood',
      name: 'Warm Wood',
      description: 'Rich timber grain',
      color: Color(0xFF8D6E63),
    ),
    MaterialOption(
      id: 'mat_concrete_calm',
      name: 'Concrete Calm',
      description: 'Smooth industrial grey',
      color: Color(0xFF9E9E9E),
    ),
    MaterialOption(
      id: 'mat_beige_ceramic',
      name: 'Soft Beige Ceramic',
      description: 'Warm matte finish',
      color: Color(0xFFD7CCC8),
    ),
  ];

  static const List<FixtureFinish> fixtures = [
    FixtureFinish(
      id: 'fix_matte_black',
      name: 'Matte Black',
      color: Color(0xFF212121),
    ),
    FixtureFinish(
      id: 'fix_brushed_nickel',
      name: 'Brushed Nickel',
      color: Color(0xFFBDBDBD),
    ),
    FixtureFinish(
      id: 'fix_warm_gold',
      name: 'Warm Gold',
      color: Color(0xFFFFD54F),
    ),
    FixtureFinish(
      id: 'fix_soft_white',
      name: 'Soft White',
      color: Color(0xFFF5F5F5),
    ),
  ];
}
