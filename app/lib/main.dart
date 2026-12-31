import 'package:material_ui/material_ui.dart';

import 'home_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'GreenSage Greenhouse',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xff286746),
        primary: const Color(0xff286746),
        surface: const Color(0xfffffff9),
      ),
      scaffoldBackgroundColor: const Color(0xfff5f6ef),
    ),
    home: const GreenhouseHomePage(),
  );
}
