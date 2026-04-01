import 'package:flutter/material.dart';

import '../widgets/common_widgets.dart';

class DoctorPrescriptionsScreen extends StatelessWidget {
  const DoctorPrescriptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                    const SizedBox(width: 4),
                    Text(
                      'Prescription PDFs',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...List.generate(_prescriptions.length, (index) {
                  final prescription = _prescriptions[index];
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index == _prescriptions.length - 1 ? 0 : 10,
                    ),
                    child: _PrescriptionPdfTile(prescription: prescription),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

const List<_PrescriptionPdf> _prescriptions = [
  _PrescriptionPdf(
    fileName: 'rx-dr-ananya-2026-03-18.pdf',
    doctorName: 'Dr. Ananya Rao',
    dateLabel: '18 Mar 2026',
  ),
  _PrescriptionPdf(
    fileName: 'rx-dr-vikram-2026-03-10.pdf',
    doctorName: 'Dr. Vikram Shah',
    dateLabel: '10 Mar 2026',
  ),
  _PrescriptionPdf(
    fileName: 'rx-dr-mira-2026-02-27.pdf',
    doctorName: 'Dr. Mira Kapoor',
    dateLabel: '27 Feb 2026',
  ),
];

class _PrescriptionPdf {
  const _PrescriptionPdf({
    required this.fileName,
    required this.doctorName,
    required this.dateLabel,
  });

  final String fileName;
  final String doctorName;
  final String dateLabel;
}

class _PrescriptionPdfTile extends StatelessWidget {
  const _PrescriptionPdfTile({required this.prescription});

  final _PrescriptionPdf prescription;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Prescription PDF'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('File: ${prescription.fileName}'),
                const SizedBox(height: 6),
                Text('Doctor: ${prescription.doctorName}'),
                const SizedBox(height: 6),
                Text('Date: ${prescription.dateLabel}'),
                const SizedBox(height: 10),
                const Text('PDF preview opened successfully.'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              const Icon(Icons.picture_as_pdf, color: Color(0xFFD32F2F)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      prescription.fileName,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${prescription.doctorName} • ${prescription.dateLabel}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.open_in_new, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
