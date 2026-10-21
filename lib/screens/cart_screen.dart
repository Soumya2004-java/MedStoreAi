import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../controllers/cart_controller.dart';
import '../data/demo_medicines.dart';
import '../models/cart_item.dart';
import '../models/medicine.dart';
import 'checkout_screen.dart';
import '../widgets/common_widgets.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  static const Map<String, double> _couponRates = {
    'SAVE10': 0.10,
    'HEALTH15': 0.15,
    'FIRST20': 0.20,
  };

  static const List<String> _addresses = [
    'No. 21, Parkview Avenue, San Francisco, CA 94109',
    '14 Ocean Drive, San Jose, CA 95123',
    '90 Mission Street, Palo Alto, CA 94301',
  ];

  static const List<_DeliverySlot> _deliverySlots = [
    _DeliverySlot(label: '10-12 min', subtitle: 'Express'),
    _DeliverySlot(label: '2:00 - 3:00 PM', subtitle: 'Today'),
    _DeliverySlot(label: '7:00 - 9:00 PM', subtitle: 'Today'),
  ];

  static const List<_PaymentChoice> _paymentChoices = [
    _PaymentChoice(
      label: 'UPI',
      subtitle: 'Instant',
      icon: Icons.qr_code_scanner_rounded,
    ),
    _PaymentChoice(
      label: 'Card',
      subtitle: 'Visa •••• 4091',
      icon: Icons.credit_card_rounded,
    ),
    _PaymentChoice(
      label: 'COD',
      subtitle: 'Pay on delivery',
      icon: Icons.payments_outlined,
    ),
  ];

  int _addressIndex = 0;
  int _selectedSlot = 1;
  int _selectedPayment = 0;
  String? _appliedCoupon;
  bool _expressDelivery = false;
  bool _contactlessDelivery = true;
  bool _giftWrap = false;
  late final TextEditingController _noteController;
  final List<String> _savedForLaterIds = ['viro-003', 'res-006'];

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController();
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _saveForLater(CartController cart, CartItem item) {
    setState(() {
      if (!_savedForLaterIds.contains(item.medicine.id)) {
        _savedForLaterIds.add(item.medicine.id);
      }
    });
    cart.remove(item.medicine);
    _showSnack('${item.medicine.name} moved to saved for later');
  }

  void _moveSavedItemToCart(CartController cart, Medicine medicine) {
    cart.add(medicine);
    setState(() => _savedForLaterIds.remove(medicine.id));
    _showSnack('${medicine.name} moved to cart');
  }

  void _removeSavedItem(Medicine medicine) {
    setState(() => _savedForLaterIds.remove(medicine.id));
    _showSnack('${medicine.name} removed from saved items');
  }

  Future<void> _changeAddress() async {
    final selectedIndex = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < _addresses.length; i++)
                ListTile(
                  title: Text(_addresses[i]),
                  trailing: Icon(
                    _addressIndex == i
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                  ),
                  selected: _addressIndex == i,
                  onTap: () => Navigator.pop(context, i),
                ),
            ],
          ),
        );
      },
    );

    if (!mounted || selectedIndex == null || selectedIndex == _addressIndex) {
      return;
    }
    setState(() => _addressIndex = selectedIndex);
  }

  Future<void> _toggleCoupon() async {
    if (_appliedCoupon != null) {
      setState(() => _appliedCoupon = null);
      return;
    }

    final code = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final entry in _couponRates.entries)
                ListTile(
                  leading: const Icon(Icons.local_offer_outlined),
                  title: Text(entry.key),
                  subtitle: Text(
                    '${(entry.value * 100).toInt()}% off on medicines',
                  ),
                  onTap: () => Navigator.pop(context, entry.key),
                ),
            ],
          ),
        );
      },
    );

    if (!mounted || code == null) return;
    setState(() => _appliedCoupon = code);
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    return AnimatedBuilder(
      animation: cart,
      builder: (context, child) {
        final couponRate = _appliedCoupon == null
            ? 0.0
            : _couponRates[_appliedCoupon]!;
        final subtotal = cart.subtotal;
        final discount = subtotal * couponRate;
        final baseDelivery = subtotal >= 30 ? 0.0 : 3.50;
        final expressFee = _expressDelivery && subtotal > 0 ? 2.49 : 0.0;
        final handling = _giftWrap && subtotal > 0 ? 1.25 : 0.0;
        final delivery = baseDelivery + expressFee;
        final taxableAmount = (subtotal - discount + handling).clamp(0.0, 1e9);
        final tax = taxableAmount * 0.06;
        final total = subtotal - discount + delivery + handling + tax;
        final estimatedSavings = subtotal * (0.12 + couponRate);
        final savedForLater = demoMedicines
            .where((medicine) => _savedForLaterIds.contains(medicine.id))
            .where(
              (medicine) =>
                  !cart.items.any((item) => item.medicine.id == medicine.id),
            )
            .toList();
        final selectedSlot = _deliverySlots[_selectedSlot];
        final selectedPayment = _paymentChoices[_selectedPayment];

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text('My cart (${cart.itemCount})'),
            surfaceTintColor: Colors.transparent,
            actions: [
              if (cart.itemCount > 0)
                TextButton(
                  onPressed: cart.clear,
                  child: const Text('Clear all'),
                ),
              const SizedBox(width: 8),
            ],
          ),
          bottomNavigationBar: cart.items.isEmpty
              ? null
              : SafeArea(
                  top: false,
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.07),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Total payable',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.3,
                                    ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                formatPrice(total),
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      height: 1.1,
                                    ),
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  _CheckoutInfoChip(
                                    icon: Icons.savings_outlined,
                                    label:
                                        'Save ${formatPrice(estimatedSavings)}',
                                  ),
                                  _CheckoutInfoChip(
                                    icon: Icons.schedule_outlined,
                                    label: selectedSlot.label,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 48,
                            child: FilledButton(
                              onPressed: () => Navigator.pushNamed(
                                context,
                                RoutePaths.checkout,
                                arguments: CheckoutArgs(
                                  jumpToPayment: false,
                                  couponRate: couponRate,
                                  couponCode: _appliedCoupon,
                                ),
                              ),
                              child: const Text(
                                'Checkout',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
          body: cart.items.isEmpty
              ? const EmptyCartState()
              : ListView(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 112),
                  children: [
                    _CartHeroCard(
                      itemCount: cart.itemCount,
                      total: total,
                      slot: selectedSlot,
                      paymentLabel: selectedPayment.label,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _QuickCartAction(
                            icon: Icons.favorite_border,
                            title: 'Wishlist',
                            subtitle: 'Saved items',
                            onTap: () => Navigator.pushNamed(
                              context,
                              RoutePaths.wishlist,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _QuickCartAction(
                            icon: Icons.inventory_2_outlined,
                            title: 'Orders',
                            subtitle: 'Track & reorder',
                            onTap: () =>
                                Navigator.pushNamed(context, RoutePaths.orders),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    DeliveryProgressCard(
                      subtotal: subtotal,
                      itemCount: cart.itemCount,
                      threshold: 30,
                    ),
                    const SizedBox(height: 16),
                    RoundedCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Delivery address',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const Spacer(),
                              Icon(
                                Icons.verified_user_outlined,
                                size: 18,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Secure',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _addresses[_addressIndex],
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              OutlinedButton.icon(
                                onPressed: _changeAddress,
                                icon: const Icon(Icons.edit_location_alt),
                                label: const Text('Change'),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => setState(
                                  () => _contactlessDelivery =
                                      !_contactlessDelivery,
                                ),
                                icon: Icon(
                                  _contactlessDelivery
                                      ? Icons.check_circle_outline
                                      : Icons.radio_button_unchecked,
                                ),
                                label: const Text('Contactless'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Delivery slot',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 74,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _deliverySlots.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final slot = _deliverySlots[index];
                          final isSelected = index == _selectedSlot;
                          return _SelectableTile(
                            isSelected: isSelected,
                            icon: Icons.schedule_outlined,
                            title: slot.label,
                            subtitle: slot.subtitle,
                            onTap: () => setState(() => _selectedSlot = index),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Payment',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 74,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _paymentChoices.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final payment = _paymentChoices[index];
                          final isSelected = index == _selectedPayment;
                          return _SelectableTile(
                            isSelected: isSelected,
                            icon: payment.icon,
                            title: payment.label,
                            subtitle: payment.subtitle,
                            onTap: () =>
                                setState(() => _selectedPayment = index),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Cart items',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          '${cart.items.length} products',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ...cart.items.map(
                      (item) => CartItemTile(
                        item: item,
                        onChanged: (qty) => cart.update(item.medicine, qty),
                        onRemove: () => cart.remove(item.medicine),
                        onSaveForLater: () => _saveForLater(cart, item),
                      ),
                    ),
                    const SizedBox(height: 12),
                    RoundedCard(
                      child: Row(
                        children: [
                          Icon(
                            Icons.local_offer_outlined,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _appliedCoupon == null
                                  ? 'Apply coupon to save more on this order'
                                  : 'Coupon $_appliedCoupon applied',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                          TextButton(
                            onPressed: _toggleCoupon,
                            child: Text(
                              _appliedCoupon == null ? 'Apply' : 'Remove',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    RoundedCard(
                      child: Column(
                        children: [
                          SummaryRow(
                            label: 'Subtotal',
                            value: formatPrice(subtotal),
                          ),
                          if (discount > 0)
                            SummaryRow(
                              label: 'Coupon discount',
                              value: '-${formatPrice(discount)}',
                            ),
                          SummaryRow(
                            label: 'Delivery',
                            value: delivery == 0
                                ? 'Free'
                                : formatPrice(delivery),
                          ),
                          if (handling > 0)
                            SummaryRow(
                              label: 'Packaging',
                              value: formatPrice(handling),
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
                    const SizedBox(height: 16),
                    RoundedCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order preferences',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 10),
                          Material(
                            color: Colors.transparent,
                            child: SwitchListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              title: const Text('Express delivery (+₹2.49)'),
                              value: _expressDelivery,
                              onChanged: (value) =>
                                  setState(() => _expressDelivery = value),
                            ),
                          ),
                          Material(
                            color: Colors.transparent,
                            child: SwitchListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              title: const Text('Gift wrap (+₹1.25)'),
                              value: _giftWrap,
                              onChanged: (value) =>
                                  setState(() => _giftWrap = value),
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _noteController,
                            maxLines: 2,
                            decoration: const InputDecoration(
                              hintText:
                                  'Add note for delivery partner (optional)',
                              prefixIcon: Icon(Icons.edit_note_rounded),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (savedForLater.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Text(
                        'Saved for later',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 10),
                      ...savedForLater.map(
                        (medicine) => _SavedForLaterTile(
                          medicine: medicine,
                          onMoveToCart: () =>
                              _moveSavedItemToCart(cart, medicine),
                          onRemove: () => _removeSavedItem(medicine),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Text(
                      'Recommended for you',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 236,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: demoMedicines.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final medicine = demoMedicines[index];
                          return SizedBox(
                            width: 170,
                            child: MedicineTile(
                              medicine: medicine,
                              compact: true,
                              onTap: () => Navigator.pushNamed(
                                context,
                                RoutePaths.detail,
                                arguments: medicine,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
        );
      },
    );
  }
}

class _CartHeroCard extends StatelessWidget {
  const _CartHeroCard({
    required this.itemCount,
    required this.total,
    required this.slot,
    required this.paymentLabel,
  });

  final int itemCount;
  final double total;
  final _DeliverySlot slot;
  final String paymentLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            scheme.primary.withValues(alpha: 0.18),
            scheme.surface.withValues(alpha: 0.94),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your smart cart',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Text(
            '$itemCount items • ${formatPrice(total)}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _MetaBadge(icon: Icons.schedule_outlined, label: slot.label),
              const SizedBox(width: 8),
              _MetaBadge(icon: Icons.wallet_outlined, label: paymentLabel),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaBadge extends StatelessWidget {
  const _MetaBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surface.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: scheme.primary),
          const SizedBox(width: 6),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _SelectableTile extends StatelessWidget {
  const _SelectableTile({
    required this.isSelected,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final bool isSelected;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          width: 166,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? scheme.primary.withValues(alpha: 0.12)
                : scheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? scheme.primary : scheme.outlineVariant,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, color: isSelected ? scheme.primary : scheme.onSurface),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(
                isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                size: 18,
                color: isSelected ? scheme.primary : scheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SavedForLaterTile extends StatelessWidget {
  const _SavedForLaterTile({
    required this.medicine,
    required this.onMoveToCart,
    required this.onRemove,
  });

  final Medicine medicine;
  final VoidCallback onMoveToCart;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: RoundedCard(
        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: medicine.color.withValues(alpha: 0.55),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.medication_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    medicine.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${medicine.brand} • ${medicine.pack}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatPrice(medicine.price),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextButton(
                      onPressed: onRemove,
                      child: const Text('Remove'),
                    ),
                    FilledButton.tonal(
                      onPressed: onMoveToCart,
                      child: const Text('Add'),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DeliverySlot {
  const _DeliverySlot({required this.label, required this.subtitle});

  final String label;
  final String subtitle;
}

class _PaymentChoice {
  const _PaymentChoice({
    required this.label,
    required this.subtitle,
    required this.icon,
  });

  final String label;
  final String subtitle;
  final IconData icon;
}

class _CheckoutInfoChip extends StatelessWidget {
  const _CheckoutInfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: scheme.primary),
          const SizedBox(width: 4),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _QuickCartAction extends StatelessWidget {
  const _QuickCartAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: scheme.primary),
              const SizedBox(height: 10),
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}
