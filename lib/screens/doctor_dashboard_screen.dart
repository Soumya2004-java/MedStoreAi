import 'package:flutter/material.dart';

import '../data/demo_medicines.dart';
import '../models/medicine.dart';
import '../widgets/common_widgets.dart';

class DoctorDashboardScreen extends StatefulWidget {
  const DoctorDashboardScreen({super.key});

  @override
  State<DoctorDashboardScreen> createState() => _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState extends State<DoctorDashboardScreen> {
  final TextEditingController _dosageController = TextEditingController(
    text: '1 tablet after food',
  );
  final TextEditingController _durationController = TextEditingController(
    text: '5 days',
  );
  final TextEditingController _instructionsController = TextEditingController(
    text: 'Take with warm water and avoid skipping dose.',
  );

  final List<_PrescriptionEntry> _entries = [];

  Medicine _selectedMedicine = demoMedicines.first;

  static const List<_ConsultationItem> _consultationQueue = [
    _ConsultationItem(
      patient: 'Riya Sharma',
      issue: 'Fever and throat pain',
      waitTime: 'Waiting 08m',
      priority: 'High',
      vitals: 'Temp 100.4 F, SPO2 97%',
      status: 'Waiting',
    ),
    _ConsultationItem(
      patient: 'Aman Verma',
      issue: 'Follow-up on allergy meds',
      waitTime: 'In call 05m',
      priority: 'Medium',
      vitals: 'Pulse 82, BP 122/80',
      status: 'In progress',
    ),
    _ConsultationItem(
      patient: 'Neha Das',
      issue: 'Mild breathing discomfort',
      waitTime: 'Waiting 02m',
      priority: 'High',
      vitals: 'SPO2 95%, RR 20',
      status: 'Queued',
    ),
  ];

  @override
  void dispose() {
    _dosageController.dispose();
    _durationController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  void _addMedicine() {
    final dosage = _dosageController.text.trim();
    final duration = _durationController.text.trim();
    final instructions = _instructionsController.text.trim();

    if (dosage.isEmpty || duration.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Dosage and duration are required.')),
      );
      return;
    }

    setState(() {
      _entries.add(
        _PrescriptionEntry(
          medicine: _selectedMedicine,
          dosage: dosage,
          duration: duration,
          instructions: instructions,
        ),
      );
    });
  }

  void _removeMedicine(_PrescriptionEntry entry) {
    setState(() {
      _entries.remove(entry);
    });
  }

  void _sendPrescription() {
    if (_entries.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add medicines before sending.')),
      );
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Prescription sent',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Digital prescription created with ${_entries.length} medicines and shared with patient app.',
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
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
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.pearl),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Doctor Workspace', style: textTheme.titleLarge),
                          Text(
                            'Consultations, notes, and e-prescriptions',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.more_vert),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                RoundedCard(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: scheme.primary.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              Icons.medical_services_outlined,
                              color: scheme.primary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Dr. Priya Nair',
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  'General Medicine • Shift 09:00 - 17:00',
                                  style: textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          InfoChip(label: 'Online'),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Row(
                        children: [
                          Expanded(
                            child: _MetricCard(
                              label: 'Patients',
                              value: '21',
                              note: '3 waiting',
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: _MetricCard(
                              label: 'Avg consult',
                              value: '11m',
                              note: '-1m today',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Row(
                        children: [
                          Expanded(
                            child: _MetricCard(
                              label: 'Prescriptions',
                              value: '17',
                              note: '100% digital',
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: _MetricCard(
                              label: 'Follow-ups',
                              value: '6',
                              note: '2 pending',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Consultation queue',
                            style: textTheme.titleLarge,
                          ),
                          const Spacer(),
                          InfoChip(
                            label: '${_consultationQueue.length} active',
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ..._consultationQueue.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _ConsultTile(item: item),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Current patient details'),
                      SizedBox(height: 8),
                      SummaryRow(
                        label: 'Patient',
                        value: 'Riya Sharma • 29 yrs',
                      ),
                      SummaryRow(
                        label: 'Primary complaint',
                        value: 'Fever, throat irritation',
                      ),
                      SummaryRow(
                        label: 'Allergy notes',
                        value: 'Penicillin (mild rash)',
                      ),
                      SummaryRow(
                        label: 'Past medication',
                        value: 'Paracetamol 650 for 2 days',
                      ),
                      SummaryRow(
                        label: 'Recommended tests',
                        value: 'CBC if fever persists > 48h',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Prescription builder', style: textTheme.titleLarge),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<Medicine>(
                        initialValue: _selectedMedicine,
                        decoration: const InputDecoration(
                          labelText: 'Select medicine',
                        ),
                        items: demoMedicines
                            .map(
                              (medicine) => DropdownMenuItem<Medicine>(
                                value: medicine,
                                child: Text(
                                  '${medicine.name} (${medicine.strength})',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value == null) {
                            return;
                          }
                          setState(() => _selectedMedicine = value);
                        },
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _dosageController,
                        decoration: const InputDecoration(
                          labelText: 'Dosage and frequency',
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _durationController,
                        decoration: const InputDecoration(
                          labelText: 'Duration',
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _instructionsController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Special instructions',
                        ),
                      ),
                      const SizedBox(height: 10),
                      FilledButton.icon(
                        onPressed: _addMedicine,
                        icon: const Icon(Icons.add),
                        label: const Text('Add medicine'),
                      ),
                      const SizedBox(height: 10),
                      if (_entries.isEmpty)
                        Text(
                          'No medicine added yet.',
                          style: textTheme.bodySmall,
                        ),
                      ..._entries.map(
                        (entry) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _PrescriptionEntryTile(
                            entry: entry,
                            onRemove: () => _removeMedicine(entry),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Recent prescription activity'),
                      SizedBox(height: 8),
                      _ActivityRow(
                        title: 'Aman Verma',
                        detail: 'Allergy follow-up sent at 11:24 AM',
                      ),
                      SizedBox(height: 8),
                      _ActivityRow(
                        title: 'Rahul Sinha',
                        detail: 'Lab review note shared at 10:58 AM',
                      ),
                      SizedBox(height: 8),
                      _ActivityRow(
                        title: 'Anita Roy',
                        detail: 'Dose adjusted for 3 medicines at 10:11 AM',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  label: 'Send prescription to patient',
                  onPressed: _sendPrescription,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PrescriptionEntry {
  const _PrescriptionEntry({
    required this.medicine,
    required this.dosage,
    required this.duration,
    required this.instructions,
  });

  final Medicine medicine;
  final String dosage;
  final String duration;
  final String instructions;
}

class _ConsultationItem {
  const _ConsultationItem({
    required this.patient,
    required this.issue,
    required this.waitTime,
    required this.priority,
    required this.vitals,
    required this.status,
  });

  final String patient;
  final String issue;
  final String waitTime;
  final String priority;
  final String vitals;
  final String status;
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.note,
  });

  final String label;
  final String value;
  final String note;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 4),
          Text(value, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 2),
          Text(note, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _ConsultTile extends StatelessWidget {
  const _ConsultTile({required this.item});

  final _ConsultationItem item;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.person_outline),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  item.patient,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              InfoChip(label: item.status),
            ],
          ),
          const SizedBox(height: 6),
          Text(item.issue, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 3),
          Text(item.vitals, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          Row(
            children: [
              _TinyPill(label: item.waitTime),
              const SizedBox(width: 8),
              _TinyPill(label: 'Priority: ${item.priority}'),
            ],
          ),
        ],
      ),
    );
  }
}

class _TinyPill extends StatelessWidget {
  const _TinyPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      child: Text(label, style: Theme.of(context).textTheme.bodySmall),
    );
  }
}

class _PrescriptionEntryTile extends StatelessWidget {
  const _PrescriptionEntryTile({required this.entry, required this.onRemove});

  final _PrescriptionEntry entry;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  entry.medicine.name,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                visualDensity: VisualDensity.compact,
                onPressed: onRemove,
              ),
            ],
          ),
          Text('${entry.medicine.strength} • ${entry.medicine.form}'),
          const SizedBox(height: 2),
          Text('Dosage: ${entry.dosage}'),
          Text('Duration: ${entry.duration}'),
          Text('Instructions: ${entry.instructions}'),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.title, required this.detail});

  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.history_toggle_off_rounded,
          size: 18,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              Text(detail, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
