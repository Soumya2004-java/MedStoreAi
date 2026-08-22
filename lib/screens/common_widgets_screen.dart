import 'package:flutter/material.dart';

import '../controllers/cart_controller.dart';
import '../data/demo_medicines.dart';
import '../models/cart_item.dart';
import '../widgets/common_widgets.dart';

class CommonWidgetsScreen extends StatefulWidget {
  const CommonWidgetsScreen({super.key});

  @override
  State<CommonWidgetsScreen> createState() => _CommonWidgetsScreenState();
}

class _CommonWidgetsScreenState extends State<CommonWidgetsScreen> {
  late final CartController _demoCartController;
  int _quantity = 2;
  int _cartQuantity = 1;

  @override
  void initState() {
    super.initState();
    _demoCartController = CartController()
      ..add(demoMedicines.first, quantity: 3);
  }

  @override
  void dispose() {
    _demoCartController.dispose();
    super.dispose();
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
  }

  Widget _backdropPreview() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 160,
        child: Stack(
          children: [
            const DecorativeBackdrop(style: BackdropStyle.ocean),
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'DecorativeBackdrop',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tileMedicine = demoMedicines[0];
    final compactMedicine = demoMedicines[1];
    final rowMedicine = demoMedicines[2];
    final summaryMedicine = demoMedicines[3];
    final cartItem = CartItem(medicine: tileMedicine, quantity: _cartQuantity);
    final subtotal = cartItem.totalPrice;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Common Widgets'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'All widgets from common_widgets.dart in one place.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          _sectionTitle(context, 'Backdrop'),
          _backdropPreview(),
          _sectionTitle(context, 'Search'),
          const SearchBarCard(),
          const SizedBox(height: 12),
          const SearchSuggestionCard(),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              SearchTag(label: 'Pain relief'),
              SearchTag(label: 'Allergy care'),
              SearchTag(label: 'Immunity'),
            ],
          ),
          _sectionTitle(context, 'Flow & Hero'),
          HomeHeroCard(
            onSearch: () => _showSnack('Search tapped'),
            onBrowse: () => _showSnack('Browse tapped'),
          ),
          const SizedBox(height: 12),
          const FlowStrip(),
          const SizedBox(height: 12),
          const ConsultationFlowStrip(),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FlowStep(label: 'Home', icon: Icons.home),
              FlowStep(label: 'Cart', icon: Icons.shopping_bag),
            ],
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              HeroPill(label: 'Verified brands'),
              HeroPill(label: 'Dose guidance'),
              HeroPill(label: '24/7 support'),
            ],
          ),
          _sectionTitle(context, 'Quick Actions'),
          const QuickActionStrip(),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: QuickActionCard(
                  icon: Icons.alarm,
                  title: 'Refill',
                  subtitle: 'Planner',
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: QuickActionCard(
                  icon: Icons.headset_mic,
                  title: 'Support',
                  subtitle: 'Live chat',
                ),
              ),
            ],
          ),
          _sectionTitle(context, 'Medicines'),
          SizedBox(
            height: 220,
            child: Row(
              children: [
                Expanded(
                  child: MedicineTile(
                    medicine: tileMedicine,
                    onTap: () => _showSnack('Medicine tile tapped'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MedicineTile(
                    medicine: compactMedicine,
                    compact: true,
                    onTap: () => _showSnack('Compact tile tapped'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          MedicineRowTile(
            medicine: rowMedicine,
            onTap: () => _showSnack('Row tile tapped'),
          ),
          MedicineSummaryCard(medicine: summaryMedicine),
          const SizedBox(height: 12),
          Row(
            children: const [
              RatingBadge(rating: 4.8, reviews: 2140),
              SizedBox(width: 10),
              InfoChip(label: 'Fast relief'),
              SizedBox(width: 10),
              InfoPill(label: 'Doctor pick'),
            ],
          ),
          _sectionTitle(context, 'Cart'),
          CartItemTile(
            item: cartItem,
            onChanged: (next) {
              setState(() {
                _cartQuantity = next < 0 ? 0 : next;
              });
            },
            onRemove: () {
              setState(() {
                _cartQuantity = 0;
              });
              _showSnack('Item removed');
            },
          ),
          DeliveryProgressCard(
            subtotal: subtotal,
            itemCount: _cartQuantity,
            threshold: 25,
          ),
          const SizedBox(height: 12),
          QuantityStepper(
            quantity: _quantity,
            onAdd: () {
              setState(() {
                _quantity += 1;
              });
            },
            onRemove: () {
              setState(() {
                if (_quantity > 0) {
                  _quantity -= 1;
                }
              });
            },
          ),
          const SizedBox(height: 12),
          CartScope(
            controller: _demoCartController,
            child: Align(
              alignment: Alignment.centerLeft,
              child: CartIconButton(
                onPressed: () => _showSnack('Cart icon tapped'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(height: 240, child: const EmptyCartState()),
          _sectionTitle(context, 'Checkout & Summary'),
          StepHeader(
            title: 'Delivery address',
            subtitle: '221B Baker Street',
            trailing: 'Change',
            onTrailingTap: () => _showSnack('Change tapped'),
          ),
          const SizedBox(height: 12),
          const CheckoutProgress(activeIndex: 1),
          const SizedBox(height: 12),
          const MiniStepRow(
            steps: ['Cart', 'Address', 'Payment', 'Done'],
            activeIndex: 2,
          ),
          const SizedBox(height: 12),
          const OrderDetailCard(),
          const SizedBox(height: 12),
          const PriceSummaryCard(
            subtotal: 24.5,
            delivery: 0,
            tax: 1.8,
            total: 26.3,
          ),
          const SizedBox(height: 12),
          RoundedCard(
            child: Column(
              children: const [
                SummaryRow(label: 'Items', value: '3'),
                SummaryRow(label: 'Discount', value: '-₹2.00'),
                SummaryRow(label: 'Total', value: '₹24.50', isTotal: true),
              ],
            ),
          ),
          _sectionTitle(context, 'Info & Actions'),
          InfoBanner(
            title: 'Verified pharmacies',
            subtitle: 'Every order is checked for dosage accuracy.',
            actionLabel: 'Learn more',
            onPressed: () => _showSnack('Banner action tapped'),
          ),
          const SizedBox(height: 12),
          const Column(
            children: [
              BulletLine(text: 'All medicines are sealed and verified.'),
              BulletLine(text: 'Cold-chain delivery for temperature items.'),
            ],
          ),
          const SizedBox(height: 12),
          const ActionTile(
            icon: Icons.local_hospital,
            title: 'Consult a doctor',
            subtitle: 'Chat in minutes',
          ),
          const SizedBox(height: 12),
          const RoundedCard(child: Text('RoundedCard with custom content')),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  label: 'Primary',
                  onPressed: () => _showSnack('Primary tapped'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SecondaryButton(
                  label: 'Secondary',
                  onPressed: () => _showSnack('Secondary tapped'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF0F766E),
              borderRadius: BorderRadius.circular(16),
            ),
            child: SecondaryButton(
              label: 'Inverted',
              onPressed: () => _showSnack('Inverted tapped'),
              inverted: true,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: List.generate(
              3,
              (index) => StaggeredReveal(
                index: index,
                child: InfoPill(label: 'Reveal ${index + 1}'),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
