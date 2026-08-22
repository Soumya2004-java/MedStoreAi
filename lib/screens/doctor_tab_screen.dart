import 'package:flutter/material.dart';

import '../app/route_paths.dart';

class DoctorTabScreen extends StatelessWidget {
  const DoctorTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          children: [
            _PageHeader(
              onNotifications: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications.')),
              ),
            ),
            const SizedBox(height: 24),
            _DoctorHeroCard(
              onBrowseDoctors: () =>
                  Navigator.pushNamed(context, RoutePaths.doctorList),
            ),
            const SizedBox(height: 28),
            Text('Quick Access', style: theme.textTheme.titleLarge),
            const SizedBox(height: 14),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.88,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _QuickAccessCard(
                  icon: Icons.medical_services_outlined,
                  title: 'Available Doctors',
                  subtitle: 'View and consult online doctors',
                  tint: colors.primary,
                  onTap: () =>
                      Navigator.pushNamed(context, RoutePaths.doctorList),
                ),
                _QuickAccessCard(
                  icon: Icons.workspace_premium_outlined,
                  title: 'Specialists',
                  subtitle: 'Browse by specialty and expertise',
                  tint: const Color(0xFF6674B8),
                  onTap: () =>
                      Navigator.pushNamed(context, RoutePaths.doctorList),
                ),
                _QuickAccessCard(
                  icon: Icons.chat_bubble_outline_rounded,
                  title: 'Chats',
                  subtitle: 'Continue your conversations',
                  tint: const Color(0xFFB06B86),
                  onTap: () =>
                      Navigator.pushNamed(context, RoutePaths.doctorChats),
                ),
                _QuickAccessCard(
                  icon: Icons.location_on_outlined,
                  title: 'Offline Visit',
                  subtitle: 'Book an in-person clinic appointment',
                  tint: const Color(0xFFB57A43),
                  onTap: () =>
                      Navigator.pushNamed(context, RoutePaths.offlineVisit),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recent Consultations', style: theme.textTheme.titleLarge),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, RoutePaths.doctorChats),
                  child: const Text('View all'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            _ConsultationCard(
              doctorName: 'Dr. Rahul Mehta',
              specialty: 'General Physician',
              duration: '5 min',
              scheduledAt: 'Today, 10:30 AM',
              initials: 'RM',
              avatarColor: const Color(0xFFC4D9EA),
              status: 'Completed',
              statusColor: const Color(0xFF2F8A61),
              onTap: () => Navigator.pushNamed(context, RoutePaths.doctorChats),
            ),
            const SizedBox(height: 12),
            _ConsultationCard(
              doctorName: 'Dr. Priya Sharma',
              specialty: 'Dermatologist',
              duration: '12 min',
              scheduledAt: 'Yesterday, 6:15 PM',
              initials: 'PS',
              avatarColor: const Color(0xFFE9CDD7),
              status: 'Cancelled',
              statusColor: const Color(0xFFC06666),
              onTap: () => Navigator.pushNamed(context, RoutePaths.doctorChats),
            ),
          ],
        ),
      ),
    );
  }
}

class _PageHeader extends StatelessWidget {
  const _PageHeader({required this.onNotifications});

  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Doctor Care', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 5),
              Text(
                'Your health, our priority',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        Semantics(
          button: true,
          label: 'Notifications, 2 unread',
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Material(
                color: colors.surface,
                shape: const CircleBorder(),
                child: IconButton(
                  tooltip: 'Notifications',
                  onPressed: onNotifications,
                  icon: const Icon(Icons.notifications_none_rounded),
                ),
              ),
              Positioned(
                top: 8,
                right: 9,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD65B5B),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DoctorHeroCard extends StatelessWidget {
  const _DoctorHeroCard({required this.onBrowseDoctors});

  final VoidCallback onBrowseDoctors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      height: 222,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [colors.primary, colors.primary.withValues(alpha: 0.76)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.22),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -34,
            top: -50,
            child: Container(
              width: 225,
              height: 225,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: -4,
            bottom: -8,
            child: SizedBox(
              height: 216,
              width: 166,
              child: Image.asset(
                'assets/Images/img.png',
                fit: BoxFit.contain,
                alignment: Alignment.bottomCenter,
                semanticLabel: 'Doctor ready to help',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 24, 126, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Consult a doctor\nin under 5 minutes',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colors.onPrimary,
                    fontSize: 22,
                    height: 1.14,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Connect with verified doctors\nanytime, anywhere.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onPrimary.withValues(alpha: 0.84),
                    height: 1.4,
                  ),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: onBrowseDoctors,
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.surface,
                    foregroundColor: colors.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 11,
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                  child: const Text('Browse Doctors'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  const _QuickAccessCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tint,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color tint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: colors.outlineVariant.withValues(alpha: 0.7),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.035),
                blurRadius: 14,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: tint.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: tint, size: 22),
              ),
              const Spacer(),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: colors.surfaceContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: 16,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ConsultationCard extends StatelessWidget {
  const _ConsultationCard({
    required this.doctorName,
    required this.specialty,
    required this.duration,
    required this.scheduledAt,
    required this.initials,
    required this.avatarColor,
    required this.status,
    required this.statusColor,
    required this.onTap,
  });

  final String doctorName;
  final String specialty;
  final String duration;
  final String scheduledAt;
  final String initials;
  final Color avatarColor;
  final String status;
  final Color statusColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: colors.outlineVariant.withValues(alpha: 0.7),
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 27,
                backgroundColor: avatarColor,
                child: Text(
                  initials,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(doctorName, style: theme.textTheme.titleSmall),
                    const SizedBox(height: 3),
                    Text(
                      '$specialty · $duration',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      scheduledAt,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _StatusPill(label: status, color: statusColor),
                  const SizedBox(height: 15),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ],
          ),
        ),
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: 11,
        ),
      ),
    );
  }
}
