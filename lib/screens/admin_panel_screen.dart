import 'package:flutter/material.dart';

import '../widgets/common_widgets.dart';

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const List<_AdminOrder> _orders = [
    _AdminOrder(
      id: 'MSA-48329',
      patient: 'Riya Sharma',
      amount: 'Rs 1,240',
      payment: 'Prepaid UPI',
      eta: '12 mins',
      status: 'Out for delivery',
      statusColor: Color(0xFF2F7F64),
    ),
    _AdminOrder(
      id: 'MSA-48330',
      patient: 'Aman Verma',
      amount: 'Rs 780',
      payment: 'Cash on delivery',
      eta: '24 mins',
      status: 'Packing',
      statusColor: Color(0xFFCC8C2F),
    ),
    _AdminOrder(
      id: 'MSA-48331',
      patient: 'Mira Das',
      amount: 'Rs 2,070',
      payment: 'Card',
      eta: 'Delivered',
      status: 'Completed',
      statusColor: Color(0xFF4B6B63),
    ),
  ];

  static const List<_InventoryItem> _inventory = [
    _InventoryItem(
      name: 'RespiraMax Inhaler',
      sku: 'SKU-RX-234',
      location: 'Rack B2',
      stock: 7,
      reorderAt: 12,
      trend: -18,
      status: 'Low stock',
    ),
    _InventoryItem(
      name: 'Femora Flex Tablets',
      sku: 'SKU-FM-992',
      location: 'Rack C1',
      stock: 46,
      reorderAt: 15,
      trend: 6,
      status: 'Healthy',
    ),
    _InventoryItem(
      name: 'Zolixa 250',
      sku: 'SKU-ZX-128',
      location: 'Rack A4',
      stock: 23,
      reorderAt: 10,
      trend: 2,
      status: 'Monitor',
    ),
  ];

  static const List<_DoctorOps> _doctorOps = [
    _DoctorOps(
      name: 'Dr. Ananya Rao',
      specialty: 'General Physician',
      liveConsults: 5,
      completedToday: 18,
      avgRating: '4.8',
      status: 'Active',
    ),
    _DoctorOps(
      name: 'Dr. Vikram Shah',
      specialty: 'Pulmonologist',
      liveConsults: 3,
      completedToday: 11,
      avgRating: '4.7',
      status: 'In consultation',
    ),
    _DoctorOps(
      name: 'Dr. Mira Kapoor',
      specialty: 'Pediatrician',
      liveConsults: 0,
      completedToday: 0,
      avgRating: '--',
      status: 'Documents pending',
    ),
  ];

  static const List<_UserOps> _users = [
    _UserOps(
      title: 'New users today',
      value: '38',
      subtitle: '12% vs yesterday',
    ),
    _UserOps(
      title: 'KYC pending',
      value: '6',
      subtitle: '4 needs manual check',
    ),
    _UserOps(
      title: 'Support tickets',
      value: '14',
      subtitle: '9 resolved, 5 open',
    ),
    _UserOps(
      title: 'Flagged accounts',
      value: '1',
      subtitle: 'Payment mismatch detected',
    ),
  ];

  static const List<_WorkflowStep> _workflow = [
    _WorkflowStep(
      title: 'Receive order',
      owner: 'Order intake desk',
      sla: '0-2 mins',
      note: 'Prescription and payment checks auto-run.',
    ),
    _WorkflowStep(
      title: 'Clinical validation',
      owner: 'Pharmacist review',
      sla: '2-5 mins',
      note: 'Substitution alert triggers on unavailable brands.',
    ),
    _WorkflowStep(
      title: 'Pick and pack',
      owner: 'Warehouse counter',
      sla: '5-11 mins',
      note: 'Temperature-sensitive items are packed separately.',
    ),
    _WorkflowStep(
      title: 'Dispatch and tracking',
      owner: 'Delivery hub',
      sla: '11-15 mins',
      note: 'Live route ETA syncs with patient app every minute.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.blush),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                  child: Row(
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
                            Text(
                              'Admin Control Center',
                              style: textTheme.titleLarge,
                            ),
                            Text(
                              'Operations and pharmacy overview',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.notifications_none_rounded),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(14, 6, 14, 16),
                    children: [
                      RoundedCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: scheme.primary.withValues(
                                      alpha: 0.14,
                                    ),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Icon(
                                    Icons.local_pharmacy_rounded,
                                    color: scheme.primary,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Live business snapshot',
                                        style: textTheme.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        'Updated every 5 minutes',
                                        style: textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                InfoChip(label: 'Today'),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const Row(
                              children: [
                                Expanded(
                                  child: _KpiCard(
                                    label: 'Orders',
                                    value: '124',
                                    delta: '+9%',
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: _KpiCard(
                                    label: 'Revenue',
                                    value: 'Rs 1.9L',
                                    delta: '+6%',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Row(
                              children: [
                                Expanded(
                                  child: _KpiCard(
                                    label: 'Live doctors',
                                    value: '18',
                                    delta: '2 offline',
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: _KpiCard(
                                    label: 'Dispatch due',
                                    value: '9',
                                    delta: '3 urgent',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: scheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: scheme.outlineVariant),
                        ),
                        child: TabBar(
                          controller: _tabController,
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          indicator: BoxDecoration(
                            color: scheme.primary.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          dividerColor: Colors.transparent,
                          labelStyle: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          tabs: const [
                            Tab(text: 'Orders'),
                            Tab(text: 'Inventory'),
                            Tab(text: 'Doctors'),
                            Tab(text: 'Users'),
                            Tab(text: 'Workflow'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 540,
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            _OrdersTab(orders: _orders),
                            _InventoryTab(items: _inventory),
                            _DoctorOpsTab(doctors: _doctorOps),
                            _UsersTab(items: _users),
                            _WorkflowTab(steps: _workflow),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrdersTab extends StatelessWidget {
  const _OrdersTab({required this.orders});

  final List<_AdminOrder> orders;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: orders.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) => _OrderCard(order: orders[index]),
    );
  }
}

class _InventoryTab extends StatelessWidget {
  const _InventoryTab({required this.items});

  final List<_InventoryItem> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) => _InventoryCard(item: items[index]),
    );
  }
}

class _DoctorOpsTab extends StatelessWidget {
  const _DoctorOpsTab({required this.doctors});

  final List<_DoctorOps> doctors;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: doctors.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) => _DoctorOpsCard(doctor: doctors[index]),
    );
  }
}

class _UsersTab extends StatelessWidget {
  const _UsersTab({required this.items});

  final List<_UserOps> items;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: [
        RoundedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'User growth and safety',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              ...items.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              item.subtitle,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        item.value,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const RoundedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _AlertRow(
                icon: Icons.verified_user_outlined,
                title: 'KYC queue',
                subtitle: '6 profiles require document verification.',
              ),
              SizedBox(height: 8),
              _AlertRow(
                icon: Icons.support_agent_rounded,
                title: 'Support SLA',
                subtitle: 'Avg first response: 2m 18s for the last hour.',
              ),
              SizedBox(height: 8),
              _AlertRow(
                icon: Icons.shield_outlined,
                title: 'Risk monitor',
                subtitle: '1 account auto-paused due to unusual payments.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _WorkflowTab extends StatelessWidget {
  const _WorkflowTab({required this.steps});

  final List<_WorkflowStep> steps;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: [
        RoundedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pharmacy workflow',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              ...List.generate(steps.length, (index) {
                final item = steps[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _WorkflowRow(
                    step: item,
                    isLast: index == steps.length - 1,
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const RoundedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SummaryRow(label: 'Average processing time', value: '14m 26s'),
              SummaryRow(label: 'Orders beyond SLA', value: '3'),
              SummaryRow(label: 'Pack accuracy', value: '99.2%'),
              SummaryRow(label: 'Escalations today', value: '1'),
            ],
          ),
        ),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.delta,
  });

  final String label;
  final String value;
  final String delta;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(value, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 2),
          Text(delta, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final _AdminOrder order;

  @override
  Widget build(BuildContext context) {
    return RoundedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  order.id,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              _StatusPill(label: order.status, color: order.statusColor),
            ],
          ),
          const SizedBox(height: 8),
          SummaryRow(label: 'Patient', value: order.patient),
          SummaryRow(label: 'Order value', value: order.amount),
          SummaryRow(label: 'Payment', value: order.payment),
          SummaryRow(label: 'ETA', value: order.eta),
        ],
      ),
    );
  }
}

class _InventoryCard extends StatelessWidget {
  const _InventoryCard({required this.item});

  final _InventoryItem item;

  @override
  Widget build(BuildContext context) {
    final usageRatio = item.stock / (item.reorderAt * 4);
    final progress = usageRatio.clamp(0.06, 1.0).toDouble();

    return RoundedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.name,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              InfoChip(label: item.status),
            ],
          ),
          const SizedBox(height: 8),
          SummaryRow(label: 'SKU', value: item.sku),
          SummaryRow(label: 'Storage', value: item.location),
          SummaryRow(label: 'Current stock', value: '${item.stock} units'),
          SummaryRow(
            label: 'Reorder threshold',
            value: '${item.reorderAt} units',
          ),
          SummaryRow(label: '7-day demand trend', value: '${item.trend}%'),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: progress, minHeight: 6),
        ],
      ),
    );
  }
}

class _DoctorOpsCard extends StatelessWidget {
  const _DoctorOpsCard({required this.doctor});

  final _DoctorOps doctor;

  @override
  Widget build(BuildContext context) {
    return RoundedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Theme.of(
                  context,
                ).colorScheme.surfaceContainerHighest,
                child: const Icon(Icons.person_outline),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      doctor.specialty,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              InfoChip(label: doctor.status),
            ],
          ),
          const SizedBox(height: 8),
          SummaryRow(
            label: 'Live consultations',
            value: '${doctor.liveConsults}',
          ),
          SummaryRow(
            label: 'Completed today',
            value: '${doctor.completedToday}',
          ),
          SummaryRow(label: 'Average rating', value: doctor.avgRating),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _WorkflowRow extends StatelessWidget {
  const _WorkflowRow({required this.step, required this.isLast});

  final _WorkflowStep step;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(Icons.check_circle, color: scheme.primary, size: 18),
            if (!isLast)
              Container(
                height: 30,
                width: 1.8,
                margin: const EdgeInsets.symmetric(vertical: 4),
                color: scheme.outlineVariant,
              ),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest.withValues(alpha: 0.48),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 3),
                Text(
                  'Owner: ${step.owner}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  'SLA: ${step.sla}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 2),
                Text(step.note, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AlertRow extends StatelessWidget {
  const _AlertRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18),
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
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _AdminOrder {
  const _AdminOrder({
    required this.id,
    required this.patient,
    required this.amount,
    required this.payment,
    required this.eta,
    required this.status,
    required this.statusColor,
  });

  final String id;
  final String patient;
  final String amount;
  final String payment;
  final String eta;
  final String status;
  final Color statusColor;
}

class _InventoryItem {
  const _InventoryItem({
    required this.name,
    required this.sku,
    required this.location,
    required this.stock,
    required this.reorderAt,
    required this.trend,
    required this.status,
  });

  final String name;
  final String sku;
  final String location;
  final int stock;
  final int reorderAt;
  final int trend;
  final String status;
}

class _DoctorOps {
  const _DoctorOps({
    required this.name,
    required this.specialty,
    required this.liveConsults,
    required this.completedToday,
    required this.avgRating,
    required this.status,
  });

  final String name;
  final String specialty;
  final int liveConsults;
  final int completedToday;
  final String avgRating;
  final String status;
}

class _UserOps {
  const _UserOps({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  final String title;
  final String value;
  final String subtitle;
}

class _WorkflowStep {
  const _WorkflowStep({
    required this.title,
    required this.owner,
    required this.sla,
    required this.note,
  });

  final String title;
  final String owner;
  final String sla;
  final String note;
}
