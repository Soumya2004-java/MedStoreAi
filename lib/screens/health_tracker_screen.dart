import 'package:flutter/material.dart';

class HealthTrackerScreen extends StatelessWidget {
  const HealthTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Health report'),
        actions: [
          IconButton(
            tooltip: 'Share health report',
            icon: const Icon(Icons.ios_share_outlined),
            onPressed: () =>
                _showMessage(context, 'Health report ready to share.'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Text('Your health, in one place', style: textTheme.headlineMedium),
          const SizedBox(height: 5),
          Text(
            'Updated today at 9:41 AM',
            style: textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          _HealthScoreCard(
            onViewInsights: () =>
                _showMessage(context, 'Your health insights are up to date.'),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Text('This week', style: textTheme.titleLarge),
              const Spacer(),
              TextButton.icon(
                onPressed: () =>
                    _showMessage(context, 'Weekly history will appear here.'),
                icon: const Icon(Icons.calendar_month_outlined, size: 18),
                label: const Text('7 days'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const _WeeklyActivityChart(),
          const SizedBox(height: 24),
          Text('Today’s progress', style: textTheme.titleLarge),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 1.24,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              _ProgressTile(
                icon: Icons.directions_walk_rounded,
                label: 'Steps',
                value: '6,842',
                target: 'of 8,000',
                progress: .86,
                color: Color(0xFF258A72),
              ),
              _ProgressTile(
                icon: Icons.water_drop_outlined,
                label: 'Hydration',
                value: '6',
                target: 'of 8 glasses',
                progress: .75,
                color: Color(0xFF287CB8),
              ),
              _ProgressTile(
                icon: Icons.bedtime_outlined,
                label: 'Sleep',
                value: '7h 20m',
                target: 'of 8h goal',
                progress: .92,
                color: Color(0xFF7760B8),
              ),
              _ProgressTile(
                icon: Icons.local_fire_department_outlined,
                label: 'Active calories',
                value: '342',
                target: 'of 450 kcal',
                progress: .76,
                color: Color(0xFFD0782A),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('Vitals & measurements', style: textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(
            'Latest readings from your health log',
            style: textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          _MeasurementCard(
            icon: Icons.favorite_outline,
            title: 'Blood pressure',
            reading: '118 / 76',
            unit: 'mmHg',
            status: 'Normal',
            statusColor: Colors.green,
            updated: 'Today, 8:30 AM',
          ),
          const SizedBox(height: 10),
          _MeasurementCard(
            icon: Icons.monitor_weight_outlined,
            title: 'Weight',
            reading: '68.4',
            unit: 'kg',
            status: '−0.6 kg this month',
            statusColor: colors.primary,
            updated: 'Yesterday',
          ),
          const SizedBox(height: 10),
          _MeasurementCard(
            icon: Icons.bloodtype_outlined,
            title: 'Blood sugar',
            reading: '96',
            unit: 'mg/dL',
            status: 'In range',
            statusColor: Colors.green,
            updated: 'Aug 19',
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: () =>
                _showMessage(context, 'Choose a measurement to add.'),
            icon: const Icon(Icons.add),
            label: const Text('Add measurement'),
          ),
          const SizedBox(height: 24),
          Text('Medication adherence', style: textTheme.titleLarge),
          const SizedBox(height: 12),
          _MedicationCard(
            onViewSchedule: () => _showMessage(
              context,
              'Your medication schedule is up to date.',
            ),
          ),
          const SizedBox(height: 24),
          Text('Health insights', style: textTheme.titleLarge),
          const SizedBox(height: 12),
          _InsightCard(
            icon: Icons.trending_up_rounded,
            title: 'You are building momentum',
            message: 'Your daily step average is 18% higher than last week.',
            color: colors.primary,
          ),
          const SizedBox(height: 10),
          const _InsightCard(
            icon: Icons.nightlight_round,
            title: 'A little more rest helps',
            message:
                'Aim for 40 more minutes of sleep to meet your weekly target.',
            color: Color(0xFF7760B8),
          ),
        ],
      ),
    );
  }

  void _showMessage(BuildContext context, String message) =>
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
}

class _HealthScoreCard extends StatelessWidget {
  const _HealthScoreCard({required this.onViewInsights});
  final VoidCallback onViewInsights;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [colors.primary, colors.secondary]),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 96,
            height: 96,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: .82,
                  strokeWidth: 9,
                  backgroundColor: Colors.white.withValues(alpha: .25),
                  valueColor: const AlwaysStoppedAnimation(Colors.white),
                ),
                const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '82',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'score',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Good health score',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'You are on track. Keep up your activity and sleep routine.',
                  style: TextStyle(color: Colors.white, height: 1.3),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: onViewInsights,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.zero,
                  ),
                  child: const Text('View insights  →'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WeeklyActivityChart extends StatelessWidget {
  const _WeeklyActivityChart();
  @override
  Widget build(BuildContext context) {
    const values = [.54, .72, .43, .86, .64, .78, .92];
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final colors = Theme.of(context).colorScheme;
    return Container(
      height: 156,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(
          values.length,
          (index) => Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FractionallySizedBox(
                        heightFactor: values[index],
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: index == values.length - 1
                                ? colors.primary
                                : colors.primaryContainer,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    days[index],
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressTile extends StatelessWidget {
  const _ProgressTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.target,
    required this.progress,
    required this.color,
  });
  final IconData icon;
  final String label;
  final String value;
  final String target;
  final double progress;
  final Color color;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const Spacer(),
          Text(value, style: Theme.of(context).textTheme.titleLarge),
          Text(target, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 9),
          LinearProgressIndicator(
            value: progress,
            color: color,
            backgroundColor: color.withValues(alpha: .15),
            borderRadius: BorderRadius.circular(8),
          ),
        ],
      ),
    );
  }
}

class _MeasurementCard extends StatelessWidget {
  const _MeasurementCard({
    required this.icon,
    required this.title,
    required this.reading,
    required this.unit,
    required this.status,
    required this.statusColor,
    required this.updated,
  });
  final IconData icon;
  final String title;
  final String reading;
  final String unit;
  final String status;
  final Color statusColor;
  final String updated;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: colors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 3),
                Text(updated, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(reading, style: Theme.of(context).textTheme.titleMedium),
              Text(unit, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 5),
              Text(
                status,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: statusColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MedicationCard extends StatelessWidget {
  const _MedicationCard({required this.onViewSchedule});
  final VoidCallback onViewSchedule;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: colors.primaryContainer,
            foregroundColor: colors.primary,
            child: const Icon(Icons.medication_outlined),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '92% taken on time',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 4),
                Text('11 of 12 doses completed this week.'),
              ],
            ),
          ),
          IconButton(
            tooltip: 'View schedule',
            onPressed: onViewSchedule,
            icon: const Icon(Icons.arrow_forward_ios, size: 17),
          ),
        ],
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.icon,
    required this.title,
    required this.message,
    required this.color,
  });
  final IconData icon;
  final String title;
  final String message;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .10),
      borderRadius: BorderRadius.circular(18),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(message, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    ),
  );
}
