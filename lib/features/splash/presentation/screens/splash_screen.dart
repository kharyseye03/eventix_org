import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/app_logo.dart';
import '../../../../shared/widgets/fade_slide_in.dart';

/// Splash : fond blanc, logo centré, puis passage automatique à la suite.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.onFinished});

  /// Appelé à la fin du splash : le routeur décide de la destination.
  final VoidCallback onFinished;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(AppDurations.splash, widget.onFinished);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: FadeSlideIn(
          slide: false,
          child: AppLogo(height: AppDimens.splashLogoHeight),
        ),
      ),
    );
  }
}
