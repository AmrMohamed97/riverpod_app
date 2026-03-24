import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/my_colors.dart';

/// Toast type matching the previous MotionToastType API
enum AppToastType { success, error, warning, info, custom }

class AppToast {
  static OverlayEntry? _currentEntry;

  static void show({
    required BuildContext context,
    required String message,
    required AppToastType type,
    Duration duration = const Duration(seconds: 3),
  }) {
    // Dismiss any existing toast first
    _currentEntry?.remove();
    _currentEntry = null;

    final config = _ToastConfig.from(type);

    final overlay =
        Navigator.of(context, rootNavigator: true).overlay ??
        Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (_) => _AppToastWidget(
        message: message,
        config: config,
        duration: duration,
        onDismiss: () {
          entry.remove();
          if (_currentEntry == entry) _currentEntry = null;
        },
      ),
    );

    _currentEntry = entry;
    overlay.insert(entry);
  }
}

// ── Config ────────────────────────────────────────────────────────────────────

class _ToastConfig {
  final IconData icon;
  final Color accentColor;
  final List<Color> gradientColors;

  const _ToastConfig({
    required this.icon,
    required this.accentColor,
    required this.gradientColors,
  });

  factory _ToastConfig.from(AppToastType type) {
    switch (type) {
      case AppToastType.success:
        return const _ToastConfig(
          icon: Icons.check_circle_rounded,
          accentColor: MyColors.greenNormal,
          gradientColors: [Color(0xFF1A3D28), Color(0xFF102B1A)],
        );
      case AppToastType.error:
        return const _ToastConfig(
          icon: Icons.cancel_rounded,
          accentColor: MyColors.pinkNormal,
          gradientColors: [Color(0xFF3D1A2B), Color(0xFF2B1018)],
        );
      case AppToastType.warning:
        return const _ToastConfig(
          icon: Icons.warning_rounded,
          accentColor: MyColors.orangeNormal,
          gradientColors: [Color(0xFF3D2810), Color(0xFF2B1C0A)],
        );
      case AppToastType.info:
        return const _ToastConfig(
          icon: Icons.info_rounded,
          accentColor: MyColors.purpleLight,
          gradientColors: [Color(0xFF221A3D), Color(0xFF16102B)],
        );
      case AppToastType.custom:
        return const _ToastConfig(
          icon: Icons.notifications_rounded,
          accentColor: MyColors.purpleNormal,
          gradientColors: [Color(0xFF1E1A3D), Color(0xFF14102B)],
        );
    }
  }
}

// ── Widget ────────────────────────────────────────────────────────────────────

class _AppToastWidget extends StatefulWidget {
  final String message;
  final _ToastConfig config;
  final Duration duration;
  final VoidCallback onDismiss;

  const _AppToastWidget({
    required this.message,
    required this.config,
    required this.duration,
    required this.onDismiss,
  });

  @override
  State<_AppToastWidget> createState() => _AppToastWidgetState();
}

class _AppToastWidgetState extends State<_AppToastWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _slideProgress;
  late Animation<double> _opacity;
  late Animation<double> _iconScale;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _slideProgress = CurvedAnimation(
      parent: _ctrl,
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeInCubic,
    );

    _opacity = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      reverseCurve: Curves.easeIn,
    );

    _iconScale = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.3, 1.0, curve: Curves.elasticOut),
      ),
    );

    _ctrl.forward();

    Future.delayed(widget.duration, _dismiss);
  }

  void _dismiss() async {
    if (!mounted) return;
    await _ctrl.reverse();
    widget.onDismiss();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use MediaQuery instead of flutter_screenutil so this widget works
    // inside an OverlayEntry whose context may be outside ScreenUtilInit.
    final mq = MediaQuery.of(context);
    final sw = mq.size.width;

    return Positioned(
      top: mq.padding.top + 16,
      left: sw * 0.04,
      right: sw * 0.04,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => Transform.translate(
          offset: Offset(0, -60 * (1 - _slideProgress.value)),
          child: Opacity(
            opacity: _opacity.value.clamp(0.0, 1.0),
            child: _buildToast(context),
          ),
        ),
      ),
    );
  }

  Widget _buildToast(BuildContext context) {
    final config = widget.config;

    return GestureDetector(
      onTap: _dismiss,
      child: Material(
        color: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [
                config.accentColor.withValues(alpha: 0.6),
                config.accentColor.withValues(alpha: 0.15),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(1.5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(19),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(19),
                  gradient: LinearGradient(
                    colors: config.gradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    // Glow icon container
                    ScaleTransition(
                      scale: _iconScale,
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: config.accentColor.withValues(alpha: 0.15),
                          boxShadow: [
                            BoxShadow(
                              color: config.accentColor.withValues(alpha: 0.4),
                              blurRadius: 14,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Icon(
                          config.icon,
                          color: config.accentColor,
                          size: 24,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Message
                    Expanded(
                      child: Text(
                        widget.message,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          height: 1.4,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Dismiss X
                    GestureDetector(
                      onTap: _dismiss,
                      child: Icon(
                        Icons.close_rounded,
                        color: Colors.white.withValues(alpha: 0.5),
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
