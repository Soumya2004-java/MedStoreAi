import 'package:flutter/material.dart';

import '../app/app_services.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [];
  bool _isLoading = false;
  String? _conversationId;

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage([String? suggestedPrompt]) async {
    final text = (suggestedPrompt ?? _messageController.text).trim();
    if (text.isEmpty || _isLoading) return;

    // Add user message immediately
    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true));
      _isLoading = true;
    });
    _messageController.clear();
    _scrollToBottom();

    try {
      final aiRepo = AppServicesScope.of(context).aiAssistantRepository;
      final response = await aiRepo.sendMessage(
        message: text,
        conversationId: _conversationId,
      );

      if (!mounted) return;

      // Update conversation ID if this was a new conversation
      _conversationId ??= response.suggestions?.isNotEmpty == true
          ? 'new'
          : _conversationId;

      setState(() {
        _messages.add(_ChatMessage(text: response.message, isUser: false));
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _messages.add(
          _ChatMessage(
            text: 'Sorry, I encountered an error. Please try again later.',
            isUser: false,
          ),
        );
        _isLoading = false;
      });
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _clearConversation() {
    setState(() {
      _messages.clear();
      _conversationId = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? Colors.black : colorScheme.surfaceContainer,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: isDark ? Colors.black : colorScheme.surfaceContainer,
        foregroundColor: isDark ? Colors.white : colorScheme.onSurface,
        titleSpacing: 20,
        title: Row(
          children: [
            const _MedinBrandLogo(compact: true),
            const SizedBox(width: 6),
            Icon(Icons.keyboard_arrow_down_rounded, color: colorScheme.primary),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'New conversation',
            onPressed: _messages.isEmpty ? null : _clearConversation,
            icon: const Icon(Icons.edit_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: _messages.isEmpty
                  ? _WelcomeState(onPromptSelected: _sendMessage)
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      itemCount: _messages.length + (_isLoading ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (_isLoading && index == _messages.length) {
                          return const _TypingIndicator();
                        }
                        return _MessageBubble(
                          message: _messages[index],
                          assistantColor: colorScheme.primary,
                        );
                      },
                    ),
            ),
            _Composer(
              controller: _messageController,
              onSend: _sendMessage,
              isDark: isDark,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}

class _WelcomeState extends StatelessWidget {
  const _WelcomeState({required this.onPromptSelected});

  final ValueChanged<String> onPromptSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    const prompts = [
      (
        Icons.medication_outlined,
        'Medicine information',
        'What should I know about my medicine?',
      ),
      (
        Icons.calendar_month_outlined,
        'Plan a refill',
        'Help me plan my medicine refill.',
      ),
      (
        Icons.question_answer_outlined,
        'Ask a health question',
        'I have a question about a symptom.',
      ),
    ];

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            children: [
              const _MedinBrandLogo(),
              const SizedBox(height: 20),
              Text(
                'How can Medin help?',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: isDark ? Colors.white : null,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your personal guide for medicine questions and care planning.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white70 : null,
                ),
              ),
              const SizedBox(height: 28),
              ...prompts.map(
                (prompt) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _PromptCard(
                    icon: prompt.$1,
                    title: prompt.$2,
                    onTap: () => onPromptSelected(prompt.$3),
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

class _PromptCard extends StatelessWidget {
  const _PromptCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: isDark ? const Color(0xFF171717) : colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          child: Row(
            children: [
              Icon(icon, color: colors.primary),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: isDark ? Colors.white : null,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_rounded,
                color: isDark ? Colors.white70 : colors.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message, required this.assistantColor});

  final _ChatMessage message;
  final Color assistantColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isUser = message.isUser;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          if (!isUser) ...[
            _MedinMark(color: assistantColor, size: 32),
            const SizedBox(width: 10),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              decoration: BoxDecoration(
                color: isUser
                    ? colors.primary
                    : isDark
                    ? const Color(0xFF171717)
                    : colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(18).copyWith(
                  topLeft: Radius.circular(isUser ? 18 : 4),
                  topRight: Radius.circular(isUser ? 4 : 18),
                ),
              ),
              child: Text(
                message.text,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: isUser
                      ? colors.onPrimary
                      : isDark
                      ? Colors.white
                      : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _MedinMark(color: colors.primary, size: 32),
          const SizedBox(width: 10),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF171717)
                    : colors.surfaceContainerLow,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
              ),
              child: const SizedBox(
                width: 40,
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
          ),
        ],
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
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white70
              : Theme.of(context).colorScheme.onSurfaceVariant,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.onSend,
    required this.isDark,
    required this.isLoading,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final bool isDark;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      decoration: BoxDecoration(
        color: isDark ? Colors.black : colors.surface,
        border: Border(
          top: BorderSide(
            color: isDark
                ? Colors.white.withValues(alpha: 0.16)
                : colors.outlineVariant.withValues(alpha: 0.45),
          ),
        ),
      ),
      child: Column(
        children: [
          Container(
            constraints: const BoxConstraints(maxWidth: 760),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF171717) : const Color(0xFFF4F6F5),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.16)
                    : colors.outlineVariant.withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                IconButton(
                  tooltip: 'Add attachment',
                  onPressed: isLoading ? null : () {},
                  icon: Icon(
                    Icons.add_rounded,
                    color: isDark ? Colors.white : null,
                  ),
                ),
                Expanded(
                  child: TextField(
                    controller: controller,
                    minLines: 1,
                    maxLines: 5,
                    textInputAction: TextInputAction.newline,
                    onSubmitted: (_) => onSend(),
                    enabled: !isLoading,
                    style: TextStyle(color: isDark ? Colors.white : null),
                    decoration: InputDecoration(
                      hintText: 'Message Medin',
                      hintStyle: TextStyle(
                        color: isDark ? Colors.white70 : null,
                      ),
                      filled: false,
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
                IconButton.filled(
                  tooltip: 'Send message',
                  onPressed: isLoading ? null : onSend,
                  icon: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.arrow_upward_rounded),
                ),
                const SizedBox(width: 5),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MedinMark extends StatelessWidget {
  const _MedinMark({required this.color, this.size = 36});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size * .3),
      ),
      child: Icon(
        Icons.auto_awesome_rounded,
        color: Theme.of(context).colorScheme.onPrimary,
        size: size * .56,
      ),
    );
  }
}

class _MedinBrandLogo extends StatelessWidget {
  const _MedinBrandLogo({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final height = compact ? 38.0 : 146.0;
    final width = compact ? 80.0 : 220.0;
    return Semantics(
      image: true,
      label: 'Medin AI health assistant logo',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(compact ? 10 : 22),
        child: SizedBox(
          width: width,
          height: height,
          child: Image.asset(
            'assets/Images/469aa4d2-8e1f-4a81-b94d-a54416da43cb.png',
            fit: compact ? BoxFit.cover : BoxFit.contain,
            alignment: compact ? const Alignment(0.42, 0.12) : Alignment.center,
          ),
        ),
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({required this.text, required this.isUser});

  final String text;
  final bool isUser;
}
