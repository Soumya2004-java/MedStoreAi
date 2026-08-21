import 'package:flutter/material.dart';

class Medicine {
  const Medicine({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.strength,
    required this.form,
    required this.pack,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.tag,
    required this.description,
    required this.highlights,
    required this.directions,
    required this.color,
    this.imageUrl,
    this.imageAsset,
  });

  final String id;
  final String name;
  final String brand;
  final String category;
  final String strength;
  final String form;
  final String pack;
  final double price;
  final double rating;
  final int reviews;
  final String tag;
  final String description;
  final List<String> highlights;
  final List<String> directions;
  final Color color;

  /// Optional backend or CDN image. The UI falls back gracefully when absent.
  final String? imageUrl;

  /// Optional packaged product image for offline catalogues.
  final String? imageAsset;

  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? 'Unknown medicine').toString(),
      brand: (json['brand'] ?? 'Unknown brand').toString(),
      category: (json['category'] ?? 'General').toString(),
      strength: (json['strength'] ?? '').toString(),
      form: (json['form'] ?? '').toString(),
      pack: (json['pack'] ?? '').toString(),
      price: _toDouble(json['price'], fallback: 0),
      rating: _toDouble(json['rating'], fallback: 0),
      reviews: _toInt(json['reviews'], fallback: 0),
      tag: (json['tag'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      highlights: _toStringList(json['highlights']),
      directions: _toStringList(json['directions']),
      color: _parseColor(json['color']),
      imageUrl: (json['imageUrl'] ?? json['image_url'])?.toString(),
      imageAsset: (json['imageAsset'] ?? json['image_asset'])?.toString(),
    );
  }

  static double _toDouble(dynamic value, {required double fallback}) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? fallback;
    return fallback;
  }

  static int _toInt(dynamic value, {required int fallback}) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? fallback;
    return fallback;
  }

  static List<String> _toStringList(dynamic value) {
    if (value is List) {
      return value.map((e) => e.toString()).toList(growable: false);
    }
    return const [];
  }

  static Color _parseColor(dynamic value) {
    if (value is int) {
      return Color(value);
    }
    if (value is String) {
      final normalized = value.replaceFirst('#', '');
      final parsed = int.tryParse(
        normalized.length == 6 ? 'FF$normalized' : normalized,
        radix: 16,
      );
      if (parsed != null) {
        return Color(parsed);
      }
    }
    return const Color(0xFFBFD7EA);
  }
}
