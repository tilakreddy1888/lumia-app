import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/theme.dart';
import 'screens/main_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: LumiaColors.background,
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const LumiaApp());
}

class LumiaApp extends StatelessWidget {
  const LumiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LUMIA',
      debugShowCheckedModeBanner: false,
      theme: LumiaTheme.darkTheme,
      home: const MainShell(),
    );
  }
}
