import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../models/doctor.dart';
import '../widgets/common_widgets.dart';

class DoctorChatScreen extends StatefulWidget {
  const DoctorChatScreen({super.key, required this.doctor});

  final Doctor doctor;

  @override
  State<DoctorChatScreen> createState() => _DoctorChatScreenState();
}

class _DoctorChatScreenState extends State<DoctorChatScreen> {
  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      text: 'Hi! Tell me what symptoms you are experiencing today.',
      isDoctor: true,
      time: '2:12 PM',
      status: MessageStatus.read,
    ),
    const _ChatMessage(
      text: 'I have a sore throat and mild fever since yesterday.',
      isDoctor: false,
      time: '2:13 PM',
      status: MessageStatus.read,
    ),
    const _ChatMessage(
      text: 'Thanks. Any cough or difficulty swallowing?',
      isDoctor: true,
      time: '2:14 PM',
      status: MessageStatus.read,
    ),
  ];

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _hasInput = false;
  bool _doctorTyping = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final hasInput = _controller.text.trim().isNotEmpty;
      if (hasInput != _hasInput) {
        setState(() => _hasInput = hasInput);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      return;
    }

    setState(() {
      _messages.add(
        _ChatMessage(
          text: text,
          isDoctor: false,
          time: _timeNow(),
          status: MessageStatus.sent,
        ),
      );
      _doctorTyping = true;
    });

    _controller.clear();
    _scrollToEnd();
    _simulateDoctorReply();
  }

  void _simulateDoctorReply() {
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) {
        return;
      }
      setState(() {
        _doctorTyping = false;
        _messages.add(
          const _ChatMessage(
            text:
                'Got it. Please share your temperature readings if you have them.',
            isDoctor: true,
            time: '2:15 PM',
            status: MessageStatus.read,
          ),
        );
      });
      _scrollToEnd();
    });
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) {
        return;
      }
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 160,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.pearl),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    border: Border(
                      bottom: BorderSide(color: scheme.outlineVariant),
                    ),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => Navigator.pop(context),
                      ),
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: widget.doctor.avatarColor,
                        child: Text(
                          _initials(widget.doctor.name),
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF263238),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.doctor.name,
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              _doctorTyping ? 'typing...' : 'online',
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.videocam_outlined),
                        onPressed: () => Navigator.pushNamed(
                          context,
                          RoutePaths.doctorVideo,
                          arguments: widget.doctor,
                        ),
                      ),
                      PopupMenuButton<String>(
                        itemBuilder: (context) => const [
                          PopupMenuItem(
                            value: 'offline',
                            child: Text('Book offline visit'),
                          ),
                          PopupMenuItem(
                            value: 'prescriptions',
                            child: Text('View prescriptions'),
                          ),
                        ],
                        onSelected: (value) {
                          if (value == 'offline') {
                            Navigator.pushNamed(
                              context,
                              RoutePaths.offlineVisit,
                            );
                          } else if (value == 'prescriptions') {
                            Navigator.pushNamed(
                              context,
                              RoutePaths.doctorPrescriptions,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  alignment: Alignment.center,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Today',
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _messages.length + (_doctorTyping ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (_doctorTyping && index == _messages.length) {
                        return const _TypingBubble();
                      }
                      return _ChatBubble(message: _messages[index]);
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 12),
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    border: Border(
                      top: BorderSide(color: scheme.outlineVariant),
                    ),
                  ),
                  child: Column(
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _ActionChip(
                              icon: Icons.picture_as_pdf_outlined,
                              label: 'Prescription',
                              onTap: () => Navigator.pushNamed(
                                context,
                                RoutePaths.doctorPrescriptions,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _ActionChip(
                              icon: Icons.local_hospital_outlined,
                              label: 'Offline visit',
                              onTap: () => Navigator.pushNamed(
                                context,
                                RoutePaths.offlineVisit,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        constraints: const BoxConstraints(minHeight: 56),
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: scheme.outlineVariant),
                          boxShadow: [
                            BoxShadow(
                              color: scheme.shadow.withValues(alpha: 0.08),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.emoji_emotions_outlined),
                              color: scheme.onSurfaceVariant,
                              constraints: const BoxConstraints.tightFor(
                                width: 40,
                                height: 40,
                              ),
                              splashRadius: 20,
                              onPressed: () {},
                            ),
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                minLines: 1,
                                maxLines: 5,
                                textInputAction: TextInputAction.newline,
                                decoration: const InputDecoration(
                                  hintText: 'Message',
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 13,
                                    horizontal: 4,
                                  ),
                                  isDense: true,
                                ),
                                onSubmitted: (_) => _sendMessage(),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.attach_file),
                              color: scheme.onSurfaceVariant,
                              constraints: const BoxConstraints.tightFor(
                                width: 40,
                                height: 40,
                              ),
                              splashRadius: 20,
                              onPressed: () {},
                            ),
                            if (!_hasInput)
                              IconButton(
                                icon: const Icon(Icons.camera_alt_outlined),
                                color: scheme.onSurfaceVariant,
                                constraints: const BoxConstraints.tightFor(
                                  width: 40,
                                  height: 40,
                                ),
                                splashRadius: 20,
                                onPressed: () {},
                              ),
                            Container(
                              margin: const EdgeInsets.only(left: 2, right: 4),
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                constraints: const BoxConstraints.tightFor(
                                  width: 40,
                                  height: 40,
                                ),
                                iconSize: 20,
                                splashRadius: 20,
                                onPressed: _hasInput ? _sendMessage : () {},
                                icon: Icon(
                                  _hasInput ? Icons.send : Icons.mic,
                                  color: scheme.onPrimary,
                                ),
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
          ),
        ],
      ),
    );
  }
}

enum MessageStatus { sent, delivered, read }

class _ChatMessage {
  const _ChatMessage({
    required this.text,
    required this.isDoctor,
    required this.time,
    required this.status,
  });

  final String text;
  final bool isDoctor;
  final String time;
  final MessageStatus status;
}

class _ActionChip extends StatelessWidget {
  const _ActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: scheme.primary),
              const SizedBox(width: 6),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final alignment = message.isDoctor
        ? Alignment.centerLeft
        : Alignment.centerRight;
    final bubbleColor = message.isDoctor
        ? scheme.surfaceContainerHighest
        : scheme.primaryContainer;
    final textColor = message.isDoctor
        ? scheme.onSurface
        : scheme.onPrimaryContainer;

    final radius = message.isDoctor
        ? const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(4),
          );

    return Align(
      alignment: alignment,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.fromLTRB(12, 9, 12, 6),
        constraints: const BoxConstraints(maxWidth: 300),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message.text,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: textColor),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.time,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: textColor.withValues(alpha: 0.65),
                    fontSize: 11,
                  ),
                ),
                if (!message.isDoctor) ...[
                  const SizedBox(width: 4),
                  Icon(
                    _statusIcon(message.status),
                    size: 14,
                    color: message.status == MessageStatus.read
                        ? const Color(0xFF1DA1F2)
                        : textColor.withValues(alpha: 0.7),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
          ),
        ),
        child: const SizedBox(
          width: 38,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _TypingDot(delay: 0),
              _TypingDot(delay: 200),
              _TypingDot(delay: 400),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypingDot extends StatefulWidget {
  const _TypingDot({required this.delay});

  final int delay;

  @override
  State<_TypingDot> createState() => _TypingDotState();
}

class _TypingDotState extends State<_TypingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) {
        _controller.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 0.3, end: 1).animate(_controller),
      child: Container(
        height: 7,
        width: 7,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

IconData _statusIcon(MessageStatus status) {
  switch (status) {
    case MessageStatus.sent:
      return Icons.done;
    case MessageStatus.delivered:
    case MessageStatus.read:
      return Icons.done_all;
  }
}

String _timeNow() {
  final now = TimeOfDay.now();
  final hour = now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod;
  final minute = now.minute.toString().padLeft(2, '0');
  final period = now.period == DayPeriod.am ? 'AM' : 'PM';
  return '$hour:$minute $period';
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
