import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Fait apparaître [child] en fondu avec une légère montée.
/// [order] décale l'apparition : 0 en premier, 1 juste après, etc.
/// Rien n'est animé si le téléphone demande de réduire les animations.
class FadeSlideIn extends StatefulWidget {
  const FadeSlideIn({
    super.key,
    required this.child,
    this.order = 0,
    this.slide = true,
  });

  final Widget child;
  final int order;

  /// false : fondu seul, sans montée (logo du splash).
  final bool slide;

  @override
  State<FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<FadeSlideIn>
    with SingleTickerProviderStateMixin {
  late final Duration _delay = AppDurations.stagger * widget.order;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _delay + AppDurations.slow,
  );

  // Le délai est intégré à la courbe : pas de Timer à annuler
  late final Animation<double> _progress = CurvedAnimation(
    parent: _controller,
    curve: Interval(
      _delay.inMilliseconds / _controller.duration!.inMilliseconds,
      1,
      curve: Curves.easeOutCubic,
    ),
  );

  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final faded = FadeTransition(opacity: _progress, child: widget.child);
    if (!widget.slide) return faded;

    return AnimatedBuilder(
      animation: _progress,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, AppDimens.slideOffset * (1 - _progress.value)),
        child: child,
      ),
      child: faded,
    );
  }
}
