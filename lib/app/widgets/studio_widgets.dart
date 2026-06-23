import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:musifyy/app/theme/app_theme.dart';

class StudioBackground extends StatelessWidget {
  const StudioBackground({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: Theme.of(context).scaffoldBackgroundColor,
      gradient: Theme.of(context).brightness == Brightness.dark
          ? const RadialGradient(
              center: Alignment(-0.8, -1),
              radius: 1.2,
              colors: [Color(0x332F0060), MusifyyColors.background],
            )
          : null,
    ),
    child: child,
  );
}

class GlassCard extends StatelessWidget {
  const GlassCard({
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.onTap,
    super.key,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final content = ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: dark
                ? Colors.white.withValues(alpha: 0.055)
                : Colors.white.withValues(alpha: 0.8),
            border: Border.all(
              color: Colors.white.withValues(alpha: dark ? 0.11 : 0.7),
            ),
          ),
          child: child,
        ),
      ),
    );
    return onTap == null
        ? content
        : InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: onTap,
            child: content,
          );
  }
}

class GradientButton extends StatelessWidget {
  const GradientButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.busy = false,
    super.key,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool busy;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: onPressed == null ? 0.5 : 1,
    child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [MusifyyColors.primary, MusifyyColors.magenta],
        ),
        boxShadow: const [
          BoxShadow(color: Color(0x449D00FF), blurRadius: 24, spreadRadius: -8),
        ],
      ),
      child: FilledButton.icon(
        onPressed: busy ? null : onPressed,
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          backgroundColor: Colors.transparent,
          disabledBackgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        icon: busy
            ? const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Icon(icon ?? Icons.auto_awesome_rounded, color: Colors.white),
        label: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    ),
  );
}

class StudioWaveform extends StatefulWidget {
  const StudioWaveform({this.active = false, this.height = 54, super.key});
  final bool active;
  final double height;

  @override
  State<StudioWaveform> createState() => _StudioWaveformState();
}

class _StudioWaveformState extends State<StudioWaveform>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );

  @override
  void initState() {
    super.initState();
    if (widget.active) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant StudioWaveform oldWidget) {
    super.didUpdateWidget(oldWidget);
    widget.active ? _controller.repeat() : _controller.stop();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: widget.height,
    child: AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(32, (index) {
          final base = (math.sin(index * 1.7) + 1) / 2;
          final pulse = widget.active
              ? (math.sin(index * 0.75 + _controller.value * math.pi * 2) + 1) /
                    2
              : base;
          return Container(
            width: 3,
            height: 8 + pulse * (widget.height - 12),
            decoration: BoxDecoration(
              color: Color.lerp(
                MusifyyColors.primarySoft,
                MusifyyColors.cyan,
                index / 31,
              ),
              borderRadius: BorderRadius.circular(99),
            ),
          );
        }),
      ),
    ),
  );
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.icon,
    required this.title,
    required this.message,
    super.key,
  });
  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 54, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 16),
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}

class StudioMenuButton extends StatelessWidget {
  const StudioMenuButton({super.key});

  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
    tooltip: 'Open navigation menu',
    icon: const Icon(Icons.menu_rounded),
    onSelected: context.go,
    itemBuilder: (context) => const [
      PopupMenuItem(
        value: '/',
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.auto_awesome),
          title: Text('Create Music'),
        ),
      ),
      PopupMenuItem(
        value: '/library',
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.library_music),
          title: Text('Library'),
        ),
      ),
      PopupMenuItem(
        value: '/lyrics',
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.edit_note),
          title: Text('Lyrics Studio'),
        ),
      ),
      PopupMenuItem(
        value: '/settings',
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.settings),
          title: Text('Settings'),
        ),
      ),
    ],
  );
}
