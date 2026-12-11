import 'package:material_ui/material_ui.dart';
import 'pages/splash_page.dart';

const Color PRIMARY_COLOR = Color(0xFF007A68);
const Color BACKGROUND_COLOR = Color(0xFFFFFFFF);
const String APP_TITLE = 'VibeSpot';

class VibeSpotApp extends StatelessWidget {
  const VibeSpotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: APP_TITLE,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: BACKGROUND_COLOR,
        colorScheme: ColorScheme.fromSeed(
          seedColor: PRIMARY_COLOR,
          primary: PRIMARY_COLOR,
          surface: BACKGROUND_COLOR,
        ),
      ),
      home: const SplashPage(),
    );
  }
}