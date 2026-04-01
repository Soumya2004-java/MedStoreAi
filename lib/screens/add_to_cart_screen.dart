import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../controllers/cart_controller.dart';
import '../models/medicine.dart';
import '../widgets/common_widgets.dart';

class AddToCartScreen extends StatefulWidget {
  const AddToCartScreen({super.key, required this.medicine});

  final Medicine medicine;

  @override
  State<AddToCartScreen> createState() => _AddToCartScreenState();
}

class _AddToCartScreenState extends State<AddToCartScreen> {
  bool _uploadedPrescription = false;
  bool _symptomsAdded = false;

  void _continueToPayment() {
    if (!_uploadedPrescription) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please upload prescription before buying now.'),
        ),
      );
      return;
    }

    final cart = CartScope.of(context);
    cart.add(widget.medicine);

    Navigator.pushNamed(context, RoutePaths.checkout, arguments: true);
  }

  @override
  Widget build(BuildContext context) {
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Buy now',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const MiniStepRow(
                  steps: ['Prescription', 'Verify', 'Payment'],
                  activeIndex: 0,
                ),
                const SizedBox(height: 20),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.92, end: 1),
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOutBack,
                  builder: (context, value, child) {
                    return Transform.scale(scale: value, child: child);
                  },
                  child: MedicineSummaryCard(medicine: widget.medicine),
                ),
                const SizedBox(height: 18),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Prescription required',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Upload a valid prescription to continue directly to payment.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () =>
                                  setState(() => _uploadedPrescription = true),
                              icon: const Icon(Icons.upload_file_outlined),
                              label: Text(
                                _uploadedPrescription
                                    ? 'Prescription uploaded'
                                    : 'Upload prescription',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      CheckboxListTile(
                        value: _symptomsAdded,
                        onChanged: (value) {
                          setState(() => _symptomsAdded = value ?? false);
                        },
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Add symptoms for doctor review'),
                        subtitle: const Text(
                          'Optional note for verification before payment.',
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: ActionTile(
                              icon: Icons.verified_user_outlined,
                              title: 'Verified',
                              subtitle: 'Prescription check',
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: ActionTile(
                              icon: Icons.payment_outlined,
                              title: 'Direct',
                              subtitle: 'Payment flow',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton(
                        label: 'Cancel',
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: PrimaryButton(
                        label: 'Continue to payment',
                        onPressed: _continueToPayment,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
