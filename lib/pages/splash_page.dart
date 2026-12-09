import 'package:c1_djeffer/pages/shell_page.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/utils/fade_route.dart';
import 'package:c1_djeffer/widgets/app_background.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SplashPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late final AnimationController _logo = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  )..forward();
  late final AnimationController _progress =
      AnimationController(vsync: this, duration: const Duration(seconds: 2))
        ..addStatusListener((s) {
          if (s == AnimationStatus.completed && mounted) {
            Navigator.of(context).pushReplacement(fadeRoute(const ShellPage()));
          }
        })
        ..forward();

  @override
  void dispose() {
    _logo.dispose();
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final logoAnim = CurvedAnimation(parent: _logo, curve: Curves.easeOut);
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 3),
              FadeTransition(
                opacity: logoAnim,
                child: ScaleTransition(
                  scale: Tween(begin: 0.8, end: 1.0).animate(logoAnim),
                  child: Column(
                    children: [
                      Image.asset('assets/logo/simbolo.png', width: 170),
                      const SizedBox(height: 24),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Astro',
                              style: TextStyle(color: c.text),
                            ),
                            TextSpan(
                              text: 'Explorer',
                              style: TextStyle(color: c.primary),
                            ),
                          ],
                          style: const TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Explore além da Terra',
                        style: TextStyle(
                          color: c.sub,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(flex: 2),
              AnimatedBuilder(
                animation: _progress,
                builder: (_, _) => Column(
                  children: [
                    SizedBox(
                      width: 180,
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(4),
                        child: LinearProgressIndicator(
                          value: _progress.value,
                          minHeight: 5,
                          color: c.primary,
                          backgroundColor: c.border.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Carregando... ${(_progress.value * 100).round()}%',
                      style: TextStyle(color: c.sub, fontSize: 14),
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
