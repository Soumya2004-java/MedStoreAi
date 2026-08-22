import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../controllers/cart_controller.dart';
import '../widgets/common_widgets.dart';

class CheckoutArgs {
  const CheckoutArgs({
    this.jumpToPayment = false,
    this.couponRate = 0,
    this.couponCode,
  });

  final bool jumpToPayment;
  final double couponRate;
  final String? couponCode;
}

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({
    super.key,
    this.jumpToPayment = false,
    this.couponRate = 0,
    this.couponCode,
  });

  final bool jumpToPayment;
  final double couponRate;
  final String? couponCode;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _deliverySlot = 'Today, 4-6 PM';
  String _payment = 'UPI';
  final GlobalKey _paymentKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    if (widget.jumpToPayment) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final context = _paymentKey.currentContext;
        if (context == null) {
          return;
        }
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic,
          alignment: 0.12,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    final subtotal = cart.subtotal;
    final discount = subtotal * widget.couponRate;
    final delivery = subtotal >= 30 ? 0.0 : 3.50;
    final tax = subtotal * 0.06;
    final total = subtotal - discount + delivery + tax;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Checkout'),
        actions: [
          CartIconButton(
            onPressed: () => Navigator.pushNamed(context, RoutePaths.cart),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.citrus),
          ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const CheckoutProgress(activeIndex: 2),
              const SizedBox(height: 20),
              StepHeader(
                title: 'Delivery address',
                subtitle: 'Confirmed location for safe delivery.',
                trailing: 'Edit',
                onTrailingTap: () =>
                    Navigator.pushNamed(context, RoutePaths.cart),
              ),
              const SizedBox(height: 8),
              RoundedCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'No. 21, Parkview Avenue',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'San Francisco, CA 94109',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        InfoPill(label: 'Ring bell'),
                        const SizedBox(width: 8),
                        InfoPill(label: 'Leave at door'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              StepHeader(
                title: 'Delivery slot',
                subtitle: 'Choose the most convenient time.',
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final slot in [
                    'Today, 4-6 PM',
                    'Today, 7-9 PM',
                    'Tomorrow, 9-11 AM',
                  ])
                    ChoiceChip(
                      label: Text(slot),
                      selected: _deliverySlot == slot,
                      onSelected: (_) => setState(() => _deliverySlot = slot),
                      selectedColor: Theme.of(context).colorScheme.primary,
                      labelStyle: TextStyle(
                        color: _deliverySlot == slot ? Colors.white : null,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                key: _paymentKey,
                child: StepHeader(
                  title: 'Payment method',
                  subtitle: 'Secure and encrypted payment flow.',
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final method in ['UPI', 'Card', 'Cash on delivery'])
                    ChoiceChip(
                      label: Text(method),
                      selected: _payment == method,
                      onSelected: (_) => setState(() => _payment = method),
                      selectedColor: Theme.of(context).colorScheme.primary,
                      labelStyle: TextStyle(
                        color: _payment == method ? Colors.white : null,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              if (widget.couponCode != null)
                RoundedCard(
                  child: SummaryRow(
                    label: 'Coupon (${widget.couponCode})',
                    value: '-${(widget.couponRate * 100).toInt()}%',
                  ),
                ),
              if (widget.couponCode != null) const SizedBox(height: 20),
              StepHeader(
                title: 'Order summary',
                subtitle: 'Review items and totals.',
              ),
              const SizedBox(height: 8),
              RoundedCard(
                child: Column(
                  children: [
                    SummaryRow(label: 'Subtotal', value: formatPrice(subtotal)),
                    if (discount > 0)
                      SummaryRow(
                        label: 'Coupon discount',
                        value: '-${formatPrice(discount)}',
                      ),
                    SummaryRow(
                      label: 'Delivery',
                      value: delivery == 0 ? 'Free' : formatPrice(delivery),
                    ),
                    SummaryRow(label: 'Tax', value: formatPrice(tax)),
                    const Divider(height: 24),
                    SummaryRow(
                      label: 'Total',
                      value: formatPrice(total),
                      isTotal: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              PrimaryButton(
                label: 'Place order',
                onPressed: () {
                  cart.clear();
                  Navigator.pushNamed(context, RoutePaths.success);
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ],
      ),
    );
  }
}
