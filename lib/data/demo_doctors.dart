import 'package:flutter/material.dart';

import '../models/doctor.dart';

const demoDoctors = [
  Doctor(
    id: 'dr-1',
    name: 'Dr. Aisha Khan',
    specialty: 'General Medicine',
    rating: 4.9,
    reviews: 1240,
    experienceYears: 12,
    fee: 299,
    avatarColor: Color(0xFFBFD7EA),
    about:
        'Focuses on preventive care, lifestyle guidance, and quick triage for everyday symptoms.',
    languages: ['English', 'Hindi'],
    nextAvailable: 'Today, 2:30 PM',
  ),
  Doctor(
    id: 'dr-2',
    name: 'Dr. Rohan Patel',
    specialty: 'Dermatology',
    rating: 4.8,
    reviews: 860,
    experienceYears: 9,
    fee: 349,
    avatarColor: Color(0xFFF4B6C2),
    about:
        'Skin, hair, and allergy specialist offering fast treatment plans and follow-ups.',
    languages: ['English', 'Hindi', 'Gujarati'],
    nextAvailable: 'Today, 5:10 PM',
  ),
  Doctor(
    id: 'dr-3',
    name: 'Dr. Maya Singh',
    specialty: 'Pediatrics',
    rating: 4.9,
    reviews: 1420,
    experienceYears: 11,
    fee: 319,
    avatarColor: Color(0xFFD9F0A3),
    about:
        'Child health specialist with focus on immunity, nutrition, and growth milestones.',
    languages: ['English', 'Hindi', 'Punjabi'],
    nextAvailable: 'Tomorrow, 9:00 AM',
  ),
  Doctor(
    id: 'dr-4',
    name: 'Dr. Neel Desai',
    specialty: 'ENT',
    rating: 4.7,
    reviews: 690,
    experienceYears: 8,
    fee: 289,
    avatarColor: Color(0xFFFFD6A5),
    about:
        'Treats sinus, ear infections, and throat concerns with quick digital consults.',
    languages: ['English', 'Hindi', 'Marathi'],
    nextAvailable: 'Today, 7:45 PM',
  ),
];
