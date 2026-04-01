import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../models/doctor.dart';
import '../widgets/common_widgets.dart';

class DoctorVideoScreen extends StatefulWidget {
  const DoctorVideoScreen({super.key, required this.doctor});

  final Doctor doctor;

  @override
  State<DoctorVideoScreen> createState() => _DoctorVideoScreenState();
}

class _DoctorVideoScreenState extends State<DoctorVideoScreen> {
  bool _micOn = true;
  bool _cameraOn = true;
  bool _speakerOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.slate),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: ListView(
              padding: const EdgeInsets.only(bottom: 20),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.doctor.name,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            Text(
                              'Video consultation',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chat_bubble_outline),
                        onPressed: () => Navigator.pushNamed(
                          context,
                          RoutePaths.doctorChat,
                          arguments: widget.doctor,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE35D5B),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Text(
                          'LIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: SizedBox(
                    height: 480,
                    child: Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF1F2937), Color(0xFF374151)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Center(
                            child: Text(
                              _cameraOn
                                  ? 'Doctor video stream'
                                  : 'Camera paused',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(color: Colors.white70),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 16,
                          bottom: 16,
                          child: Container(
                            height: 120,
                            width: 90,
                            decoration: BoxDecoration(
                              color: Colors.black87,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.2),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                _cameraOn ? 'You' : 'Off',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: Colors.white70),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _CallControlButton(
                        icon: _micOn ? Icons.mic : Icons.mic_off,
                        label: 'Mic',
                        active: _micOn,
                        onTap: () => setState(() {
                          _micOn = !_micOn;
                        }),
                      ),
                      _CallControlButton(
                        icon: _cameraOn ? Icons.videocam : Icons.videocam_off,
                        label: 'Camera',
                        active: _cameraOn,
                        onTap: () => setState(() {
                          _cameraOn = !_cameraOn;
                        }),
                      ),
                      _CallControlButton(
                        icon: _speakerOn ? Icons.volume_up : Icons.volume_off,
                        label: 'Speaker',
                        active: _speakerOn,
                        onTap: () => setState(() {
                          _speakerOn = !_speakerOn;
                        }),
                      ),
                      _CallControlButton(
                        icon: Icons.call_end,
                        label: 'End',
                        danger: true,
                        onTap: () => Navigator.pop(context),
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

class _CallControlButton extends StatelessWidget {
  const _CallControlButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = true,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = danger
        ? const Color(0xFFE35D5B)
        : active
        ? scheme.surface
        : scheme.surfaceContainerHighest;
    final iconColor = danger
        ? Colors.white
        : active
        ? scheme.primary
        : scheme.onSurface.withValues(alpha: 0.7);
    return Column(
      children: [
        Material(
          color: background,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: SizedBox(
              height: 52,
              width: 52,
              child: Icon(icon, color: iconColor),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
