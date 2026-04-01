import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../data/demo_doctors.dart';
import '../models/doctor.dart';
import '../widgets/common_widgets.dart';

class DoctorChatsOverviewScreen extends StatefulWidget {
  const DoctorChatsOverviewScreen({super.key});

  @override
  State<DoctorChatsOverviewScreen> createState() =>
      _DoctorChatsOverviewScreenState();
}

class _DoctorChatsOverviewScreenState extends State<DoctorChatsOverviewScreen> {
  final TextEditingController _searchController = TextEditingController();

  static final List<_ChatThread> _threads = [
    _ChatThread(
      doctorId: 'dr-1',
      lastMessage: 'Please update me after dinner medicine.',
      timeLabel: '2:15 PM',
      unreadCount: 2,
      isOnline: true,
      isPinned: true,
    ),
    _ChatThread(
      doctorId: 'dr-2',
      lastMessage: 'Follow-up review tomorrow morning.',
      timeLabel: '11:03 AM',
      unreadCount: 1,
      isOnline: false,
      isPinned: false,
    ),
    _ChatThread(
      doctorId: 'dr-3',
      lastMessage: 'Prescription PDF shared. Please check once.',
      timeLabel: 'Yesterday',
      unreadCount: 0,
      isOnline: true,
      isPinned: false,
    ),
    _ChatThread(
      doctorId: 'dr-4',
      lastMessage: 'Your symptoms look stable. Keep hydrating.',
      timeLabel: 'Mon',
      unreadCount: 0,
      isOnline: false,
      isPinned: false,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_ThreadViewModel> get _filteredThreads {
    final query = _searchController.text.trim().toLowerCase();
    final doctorsById = {for (final d in demoDoctors) d.id: d};
    final mapped = _threads
        .map((thread) {
          final doctor = doctorsById[thread.doctorId];
          if (doctor == null) return null;
          return _ThreadViewModel(thread: thread, doctor: doctor);
        })
        .whereType<_ThreadViewModel>()
        .toList();

    if (query.isEmpty) {
      return mapped;
    }

    return mapped.where((item) {
      return item.doctor.name.toLowerCase().contains(query) ||
          item.doctor.specialty.toLowerCase().contains(query) ||
          item.thread.lastMessage.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final threads = _filteredThreads;

    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.pearl),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 16),
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 4),
                    Expanded(child: Text('Chats', style: textTheme.titleLarge)),
                    IconButton(
                      icon: const Icon(Icons.mark_chat_unread_outlined),
                      onPressed: () {},
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Search doctor chats',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: scheme.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: scheme.outlineVariant),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: scheme.outlineVariant),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: scheme.primary),
                      ),
                    ),
                  ),
                ),
                if (threads.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: Center(
                      child: Text(
                        'No chats found for this search.',
                        style: textTheme.bodyMedium,
                      ),
                    ),
                  )
                else
                  ...List.generate(threads.length, (index) {
                    final item = threads[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == threads.length - 1 ? 0 : 10,
                      ),
                      child: _ChatThreadTile(
                        item: item,
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.doctorChat,
                          arguments: item.doctor,
                        ),
                      ),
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

class _ChatThread {
  const _ChatThread({
    required this.doctorId,
    required this.lastMessage,
    required this.timeLabel,
    required this.unreadCount,
    required this.isOnline,
    required this.isPinned,
  });

  final String doctorId;
  final String lastMessage;
  final String timeLabel;
  final int unreadCount;
  final bool isOnline;
  final bool isPinned;
}

class _ThreadViewModel {
  const _ThreadViewModel({required this.thread, required this.doctor});

  final _ChatThread thread;
  final Doctor doctor;
}

class _ChatThreadTile extends StatelessWidget {
  const _ChatThreadTile({required this.item, required this.onTap});

  final _ThreadViewModel item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 23,
                    backgroundColor: item.doctor.avatarColor,
                    child: Text(
                      _initials(item.doctor.name),
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF263238),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      height: 11,
                      width: 11,
                      decoration: BoxDecoration(
                        color: item.thread.isOnline
                            ? const Color(0xFF1FA97A)
                            : scheme.outline,
                        shape: BoxShape.circle,
                        border: Border.all(color: scheme.surface, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.doctor.name,
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(item.thread.timeLabel, style: textTheme.bodySmall),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (item.thread.isPinned) ...[
                          Icon(Icons.push_pin, size: 14, color: scheme.primary),
                          const SizedBox(width: 4),
                        ],
                        Expanded(
                          child: Text(
                            item.thread.lastMessage,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodySmall,
                          ),
                        ),
                        if (item.thread.unreadCount > 0) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: scheme.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${item.thread.unreadCount}',
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.onPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _initials(String name) {
  final parts = name.replaceAll('Dr.', '').trim().split(' ');
  if (parts.isEmpty) {
    return '';
  }
  final first = parts.first.isNotEmpty ? parts.first[0] : '';
  final last = parts.length > 1 ? parts.last[0] : '';
  return (first + last).toUpperCase();
}
