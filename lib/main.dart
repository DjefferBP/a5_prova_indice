import 'package:c1_djeffer/app_state.dart';
import 'package:c1_djeffer/pages/splash_page.dart';
import 'package:c1_djeffer/theme/theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final state = AppState();
  await state.load();

  runApp(AppScope(state: state, child: const AstroExplorerApp()));
}

class AstroExplorerApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: state.themeMode,
      theme: buildThemeData(Brightness.light),
      darkTheme: buildThemeData(Brightness.dark),
      home: const SplashPage(),
    );
  }
}
