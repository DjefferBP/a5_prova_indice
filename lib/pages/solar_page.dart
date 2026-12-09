import 'dart:math' as math;

import 'package:c1_djeffer/app_state.dart';
import 'package:c1_djeffer/pages/details_page.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/utils/fade_route.dart';
import 'package:c1_djeffer/widgets/app_card.dart';
import 'package:c1_djeffer/widgets/orbit_painter.dart';
import 'package:c1_djeffer/widgets/page_header.dart';
import 'package:c1_djeffer/widgets/pill_button.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

const _sizes = [0.07, 0.09, 0.10, 0.08, 0.16, 0.22, 0.11, 0.11];

class SolarPage extends StatefulWidget {
  const SolarPage({super.key});

  @override
  State<SolarPage> createState() => _SolarPageState();
}

class _SolarPageState extends State<SolarPage>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final _time = ValueNotifier<double>(0);
  Duration _base = Duration.zero;
  bool _running = true;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((elapsed) {
      _time.value = (_base + elapsed).inMicroseconds / 1e6;
    });
  }

  @override
  void dispose() {
    _ticker.dispose();
    _time.dispose();
    super.dispose();
  }

  void _pause() {
    _base = Duration(microseconds: (_time.value * 1e6).round());
    _ticker.stop();
    setState(() => _running = false);
  }

  void _resume() {
    setState(() => _running = true);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final c = AppColors.of(context);
    final planets = state.planets;
    final selIdx = state.indexOf(state.solarSelected);
    final sel = planets[selIdx];

    return Column(
      children: [
        const PageHeader(title: 'Sistema Solar'),
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) {
              final w = box.maxWidth, h = box.maxHeight;
              final maxRx = w / 2 - 20;
              final ratio = math.min(0.45, (h / 2 - 20) / maxRx);
              final sunSize = maxRx * 0.26;
              final minRx = sunSize / 2 + maxRx * 0.1;
              final rxs = [
                for (var i = 0; i < planets.length; i++)
                  minRx + (maxRx - minRx) * i / (planets.length - 1),
              ];
              final center = Offset(w / 2, h / 2);

              return ValueListenableBuilder<double>(
                valueListenable: _time,
                builder: (_, t, _) {
                  final children = <Widget>[
                    Positioned.fill(
                      child: CustomPaint(
                        painter: OrbitPainter(
                          rxs: rxs,
                          ratio: ratio,
                          selected: selIdx,
                          color: c.border,
                          highlight: c.accent,
                        ),
                      ),
                    ),
                    Positioned(
                      left: center.dx - sunSize / 2,
                      top: center.dy - sunSize / 2,
                      child: Image.asset(
                        'assets/planetas/sol.png',
                        width: sunSize,
                        height: sunSize,
                      ),
                    ),
                  ];
                  for (var i = 0; i < planets.length; i++) {
                    final p = planets[i];
                    final angle = 2 * math.pi * t / p.orbitSeconds + i * 0.8;
                    final pos =
                        center +
                        Offset(
                          rxs[i] * math.cos(angle),
                          rxs[i] * ratio * math.sin(angle),
                        );
                    final size = maxRx * _sizes[i];
                    final hit = math.max(size + 8, 36.0);
                    children.add(
                      Positioned(
                        left: pos.dx - hit / 2,
                        top: pos.dy - hit / 2,
                        width: hit,
                        height: hit,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => state.selectSolar(p.id),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: i == selIdx
                                  ? BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: c.accent,
                                        width: 2,
                                      ),
                                    )
                                  : null,
                              child: Image.asset(
                                p.thumb,
                                width: size,
                                height: size,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                  return Stack(clipBehavior: Clip.none, children: children);
                },
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: PillButton(
                  label: 'Pausar',
                  icon: 'pausar',
                  filled: _running,
                  onTap: _running ? _pause : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: PillButton(
                  label: 'Retomar',
                  icon: 'retomar',
                  filled: !_running,
                  onTap: _running ? null : _resume,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: AppCard(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Row(
                key: ValueKey(sel.id),
                children: [
                  Image.asset(sel.thumb, width: 72, height: 72),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sel.name,
                          style: TextStyle(
                            color: c.text,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          sel.description,
                          style: TextStyle(color: c.sub, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: PillButton(
                            label: 'Ver detalhes',
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            onTap: () => Navigator.of(context).push(
                              fadeRoute(DetailsPage(initialIndex: selIdx)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
