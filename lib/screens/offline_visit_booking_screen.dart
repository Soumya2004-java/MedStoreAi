import 'package:flutter/material.dart';

import '../data/demo_doctors.dart';
import '../models/doctor.dart';
import '../widgets/common_widgets.dart';

class OfflineVisitBookingScreen extends StatefulWidget {
  const OfflineVisitBookingScreen({super.key});

  @override
  State<OfflineVisitBookingScreen> createState() =>
      _OfflineVisitBookingScreenState();
}

class _OfflineVisitBookingScreenState extends State<OfflineVisitBookingScreen> {
  static const List<String> _cities = ['Bengaluru', 'Mumbai', 'Delhi', 'Pune'];
  static const List<String> _specialties = [
    'General Medicine',
    'Dermatology',
    'Pediatrics',
    'ENT',
  ];
  static const List<String> _slots = [
    '09:00 AM - 10:00 AM',
    '11:00 AM - 12:00 PM',
    '02:00 PM - 03:00 PM',
    '06:00 PM - 07:00 PM',
  ];

  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _diseaseController = TextEditingController();
  final TextEditingController _patientNameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  String _selectedCity = _cities.first;
  String _selectedSpecialty = _specialties.first;
  String _selectedSlot = _slots.first;
  String _selectedGender = 'Male';
  DateTime _visitDate = DateTime.now().add(const Duration(days: 1));

  @override
  void dispose() {
    _areaController.dispose();
    _diseaseController.dispose();
    _patientNameController.dispose();
    _ageController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  List<Doctor> get _availableDoctorsInArea {
    final area = _areaController.text.trim().toLowerCase();
    final specialtyMatch = demoDoctors
        .where((doctor) => doctor.specialty == _selectedSpecialty)
        .toList();
    if (area.isEmpty) {
      return specialtyMatch;
    }
    return specialtyMatch.where((doctor) {
      final mappedArea = _doctorClinicArea(doctor).toLowerCase();
      return mappedArea.contains(area);
    }).toList();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _visitDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 45)),
    );
    if (picked != null) {
      setState(() {
        _visitDate = picked;
        final firstAvailable = _slots.firstWhere(
          _isSlotAvailableForDate,
          orElse: () => _selectedSlot,
        );
        _selectedSlot = firstAvailable;
      });
    }
  }

  bool _isSlotAvailableForDate(String slot) {
    final today = DateTime.now();
    final isToday =
        _visitDate.year == today.year &&
        _visitDate.month == today.month &&
        _visitDate.day == today.day;
    if (!isToday) return true;

    final startLabel = slot.split('-').first.trim();
    final parts = startLabel.split(' ');
    if (parts.length != 2) return true;
    final timeParts = parts[0].split(':');
    if (timeParts.length != 2) return true;

    var hour = int.tryParse(timeParts[0]) ?? 0;
    final minute = int.tryParse(timeParts[1]) ?? 0;
    final meridiem = parts[1].toUpperCase();
    if (meridiem == 'PM' && hour != 12) hour += 12;
    if (meridiem == 'AM' && hour == 12) hour = 0;

    final slotStart = DateTime(
      _visitDate.year,
      _visitDate.month,
      _visitDate.day,
      hour,
      minute,
    );
    return slotStart.isAfter(DateTime.now());
  }

  void _bookVisit(Doctor doctor) {
    if (_patientNameController.text.trim().isEmpty ||
        _phoneController.text.trim().isEmpty ||
        _diseaseController.text.trim().isEmpty ||
        _areaController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please fill patient, location and disease details before booking.',
          ),
        ),
      );
      return;
    }
    if (!_isSlotAvailableForDate(_selectedSlot)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Selected slot is no longer available. Pick a new slot.',
          ),
        ),
      );
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Offline visit booked',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text('Doctor: ${doctor.name}'),
              Text('Specialty: ${doctor.specialty}'),
              Text('City: $_selectedCity'),
              Text('Area: ${_areaController.text.trim()}'),
              Text('Disease/Symptoms: ${_diseaseController.text.trim()}'),
              Text('Date: ${_formatDate(_visitDate)}'),
              Text('Slot: $_selectedSlot'),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final doctors = _availableDoctorsInArea;
    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.blush),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 4),
                    Text('Book Offline Visit', style: textTheme.titleLarge),
                  ],
                ),
                const SizedBox(height: 10),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Location details', style: textTheme.titleLarge),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: _selectedCity,
                        decoration: const InputDecoration(labelText: 'City'),
                        items: _cities
                            .map(
                              (city) => DropdownMenuItem(
                                value: city,
                                child: Text(city),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() => _selectedCity = value);
                        },
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _areaController,
                        decoration: const InputDecoration(
                          labelText: 'Area / Pincode',
                          hintText: 'e.g. Koramangala, 560034',
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Disease and visit preferences',
                        style: textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _diseaseController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Disease / Symptoms',
                          hintText:
                              'Describe symptoms, duration, current medicines, allergies',
                        ),
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        initialValue: _selectedSpecialty,
                        decoration: const InputDecoration(
                          labelText: 'Required specialty',
                        ),
                        items: _specialties
                            .map(
                              (specialty) => DropdownMenuItem(
                                value: specialty,
                                child: Text(specialty),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() => _selectedSpecialty = value);
                        },
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _pickDate,
                              icon: const Icon(Icons.calendar_today_outlined),
                              label: Text(_formatDate(_visitDate)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text('Time slot', style: textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _slots.map((slot) {
                          final isAvailable = _isSlotAvailableForDate(slot);
                          final isSelected = slot == _selectedSlot;
                          return ChoiceChip(
                            label: Text(slot),
                            selected: isSelected,
                            onSelected: isAvailable
                                ? (_) => setState(() => _selectedSlot = slot)
                                : null,
                            avatar: isSelected
                                ? const Icon(Icons.check, size: 16)
                                : null,
                            selectedColor: const Color(
                              0xFF0E7A6B,
                            ).withValues(alpha: 0.18),
                            side: BorderSide(
                              color: isSelected
                                  ? const Color(0xFF0E7A6B)
                                  : (isAvailable
                                        ? Theme.of(
                                            context,
                                          ).colorScheme.outlineVariant
                                        : Theme.of(context)
                                              .colorScheme
                                              .outlineVariant
                                              .withValues(alpha: 0.5)),
                            ),
                            labelStyle: textTheme.bodySmall?.copyWith(
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          );
                        }).toList(),
                      ),
                      if (!_slots.any(_isSlotAvailableForDate)) ...[
                        const SizedBox(height: 8),
                        Text(
                          'No slots available for this date. Please choose another date.',
                          style: textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Patient details', style: textTheme.titleLarge),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _patientNameController,
                        decoration: const InputDecoration(
                          labelText: 'Full name',
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _ageController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Age',
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: _selectedGender,
                              decoration: const InputDecoration(
                                labelText: 'Gender',
                              ),
                              items: const ['Male', 'Female', 'Other']
                                  .map(
                                    (gender) => DropdownMenuItem(
                                      value: gender,
                                      child: Text(gender),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                if (value == null) return;
                                setState(() => _selectedGender = value);
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Contact number',
                          hintText: '+91 XXXXX XXXXX',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Available doctors in your area',
                        style: textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Matching specialty: $_selectedSpecialty',
                        style: textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      if (doctors.isEmpty)
                        Text(
                          'No doctor found for this area and specialty. Try a nearby area.',
                          style: textTheme.bodyMedium,
                        ),
                      ...doctors.map(
                        (doctor) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        doctor.name,
                                        style: textTheme.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '₹${doctor.fee.toStringAsFixed(0)}',
                                      style: textTheme.bodyMedium?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${doctor.specialty} • ${doctor.experienceYears} yrs exp • ${_doctorClinicArea(doctor)}',
                                  style: textTheme.bodySmall,
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: () {},
                                        child: const Text('View clinic'),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: FilledButton(
                                        onPressed: () => _bookVisit(doctor),
                                        child: const Text('Book visit'),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _doctorClinicArea(Doctor doctor) {
  switch (doctor.id) {
    case 'dr-1':
      return 'Koramangala';
    case 'dr-2':
      return 'HSR Layout';
    case 'dr-3':
      return 'Indiranagar';
    case 'dr-4':
      return 'BTM Layout';
    default:
      return 'City Center';
  }
}

String _formatDate(DateTime date) {
  final monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${date.day} ${monthNames[date.month - 1]} ${date.year}';
}
