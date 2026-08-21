import 'package:flutter/material.dart';

import '../../models/medicine.dart';

class MedicineImage extends StatelessWidget {
  const MedicineImage({
    super.key,
    required this.medicine,
    this.size,
    this.hero = false,
  });

  final Medicine medicine;
  final double? size;
  final bool hero;

  @override
  Widget build(BuildContext context) {
    final content = _ImageContent(medicine: medicine, size: size);
    return hero
        ? Hero(tag: 'medicine-${medicine.id}', child: content)
        : content;
  }
}

class _ImageContent extends StatelessWidget {
  const _ImageContent({required this.medicine, this.size});

  final Medicine medicine;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final dimension = size;
    final fallback = _MedicineImageFallback(
      medicine: medicine,
      size: dimension,
    );

    if (medicine.imageAsset?.isNotEmpty == true) {
      return Image.asset(
        medicine.imageAsset!,
        width: dimension,
        height: dimension,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => fallback,
      );
    }
    if (medicine.imageUrl?.isNotEmpty == true) {
      return Image.network(
        medicine.imageUrl!,
        width: dimension,
        height: dimension,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : SizedBox(
                width: dimension,
                height: dimension,
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: colors.primary,
                  ),
                ),
              ),
        errorBuilder: (_, _, _) => fallback,
      );
    }
    return fallback;
  }
}

class _MedicineImageFallback extends StatelessWidget {
  const _MedicineImageFallback({required this.medicine, this.size});

  final Medicine medicine;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      constraints: size == null ? const BoxConstraints.expand() : null,
      decoration: BoxDecoration(
        color: medicine.color.withValues(alpha: .24),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.medication_rounded,
        size: size == null ? 36 : size! * .42,
        color: colors.primary,
      ),
    );
  }
}
