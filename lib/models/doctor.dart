import 'package:flutter/material.dart';

class Doctor {
  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.reviews,
    required this.experienceYears,
    required this.fee,
    required this.avatarColor,
    required this.about,
    required this.languages,
    required this.nextAvailable,
  });

  final String id;
  final String name;
  final String specialty;
  final double rating;
  final int reviews;
  final int experienceYears;
  final double fee;
  final Color avatarColor;
  final String about;
  final List<String> languages;
  final String nextAvailable;

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? 'Doctor').toString(),
      specialty: (json['specialty'] ?? 'General Medicine').toString(),
      rating: _toDouble(json['rating'], fallback: 0),
      reviews: _toInt(json['reviews'], fallback: 0),
      experienceYears: _toInt(json['experienceYears'], fallback: 0),
      fee: _toDouble(json['fee'], fallback: 0),
      avatarColor: _parseColor(json['avatarColor']),
      about: (json['about'] ?? '').toString(),
      languages: _toStringList(json['languages']),
      nextAvailable: (json['nextAvailable'] ?? 'Today').toString(),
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
