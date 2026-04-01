import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../controllers/cart_controller.dart';
import '../data/demo_medicines.dart';
import '../models/medicine.dart';
import '../widgets/common_widgets.dart';

class PrescriptionScannerScreen extends StatefulWidget {
  const PrescriptionScannerScreen({super.key});

  @override
  State<PrescriptionScannerScreen> createState() =>
      _PrescriptionScannerScreenState();
}

class _PrescriptionScannerScreenState extends State<PrescriptionScannerScreen> {
  final List<_ParsedPrescriptionLine> _parsedMedicines = [
    _ParsedPrescriptionLine(
      medicine: demoMedicines[0],
      dosage: '1 capsule after breakfast',
      duration: '5 days',
      molecule: 'Ibuprofen + Paracetamol',
      confidence: 0.94,
    ),
    _ParsedPrescriptionLine(
      medicine: demoMedicines[1],
      dosage: '1 tablet at bedtime',
      duration: '3 days',
      molecule: 'Cetirizine',
      confidence: 0.91,
    ),
    _ParsedPrescriptionLine(
      medicine: demoMedicines[5],
      dosage: '10 ml before sleep',
      duration: '4 days',
      molecule: 'Dextromethorphan + Honey blend',
      confidence: 0.89,
    ),
  ];

  bool _uploaded = false;
  bool _digitalPrescriptionReady = false;

  void _uploadPrescription() {
    setState(() {
      _uploaded = true;
      _digitalPrescriptionReady = true;
    });
  }

  void _addAllToCart() {
    final cart = CartScope.of(context);
    for (final line in _parsedMedicines) {
      cart.add(line.medicine);
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Medicines extracted and added to cart successfully.'),
      ),
    );
    Navigator.pushNamed(context, RoutePaths.cart);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.sand),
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
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'AI Prescription Scanner',
                        style: textTheme.titleLarge,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Upload prescription photo',
                        style: textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Capture or upload a handwritten prescription. OCR + AI parsing will create a digital prescription.',
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: _uploadPrescription,
                              icon: const Icon(Icons.camera_alt_outlined),
                              label: const Text('Scan now'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _uploadPrescription,
                              icon: const Icon(Icons.upload_file_outlined),
                              label: const Text('Upload file'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AI pipeline', style: textTheme.titleLarge),
                      const SizedBox(height: 10),
                      _FlowStepRow(
                        label: 'Image preprocessing',
                        detail: 'Crop, enhance, deblur',
                        done: _uploaded,
                      ),
                      _FlowStepRow(
                        label: 'OCR extraction',
                        detail: 'Read handwritten text',
                        done: _uploaded,
                      ),
                      _FlowStepRow(
                        label: 'AI parsing',
                        detail: 'Medicine, strength, dosage, duration',
                        done: _uploaded,
                      ),
                      _FlowStepRow(
                        label: 'Brand to molecule mapping',
                        detail: 'Normalize with formulary',
                        done: _uploaded,
                      ),
                      _FlowStepRow(
                        label: 'Structure validation',
                        detail: 'Finalize digital prescription',
                        done: _digitalPrescriptionReady,
                        isLast: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Parsed medicines', style: textTheme.titleLarge),
                      const SizedBox(height: 10),
                      ..._parsedMedicines.map(
                        (line) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _ParsedMedicineTile(line: line),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                PrimaryButton(
                  label: _digitalPrescriptionReady
                      ? 'Auto-add medicines to cart'
                      : 'Generate digital prescription',
                  onPressed: _digitalPrescriptionReady
                      ? _addAllToCart
                      : _uploadPrescription,
                ),
                const SizedBox(height: 10),
                SecondaryButton(
                  label: 'View medicine inventory',
                  onPressed: () =>
                      Navigator.pushNamed(context, RoutePaths.list),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FlowStepRow extends StatelessWidget {
  const _FlowStepRow({
    required this.label,
    required this.detail,
    required this.done,
    this.isLast = false,
  });

  final String label;
  final String detail;
  final bool done;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              done ? Icons.check_circle : Icons.radio_button_unchecked,
              color: done ? scheme.primary : scheme.outline,
              size: 18,
            ),
            if (!isLast)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 2),
                height: 24,
                width: 1.6,
                color: scheme.outlineVariant,
              ),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(detail, style: textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ParsedPrescriptionLine {
  const _ParsedPrescriptionLine({
    required this.medicine,
    required this.dosage,
    required this.duration,
    required this.molecule,
    required this.confidence,
  });

  final Medicine medicine;
  final String dosage;
  final String duration;
  final String molecule;
  final double confidence;
}

class _ParsedMedicineTile extends StatelessWidget {
  const _ParsedMedicineTile({required this.line});

  final _ParsedPrescriptionLine line;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final confidencePct = (line.confidence * 100).round();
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
              Expanded(
                child: Text(
                  line.medicine.name,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text('$confidencePct% OCR match'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text('${line.medicine.strength} • ${line.medicine.form}'),
          const SizedBox(height: 2),
          Text('Dosage: ${line.dosage}'),
          Text('Duration: ${line.duration}'),
          Text('Molecule: ${line.molecule}'),
        ],
      ),
    );
  }
}
