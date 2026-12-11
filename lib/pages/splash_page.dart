import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'onboarding_page.dart';

const Color PRIMARY_COLOR = Color(0xFF007A68);
const Color LOGO_BG_COLOR = Color(0xFF0F5C66);
const Color BACKGROUND_COLOR = Color(0xFFFFFFFF);
const Color TEXT_DARK_COLOR = Color(0xFF0F172A);
const Color TEXT_MUTED_COLOR = Color(0xFF64748B);
const Color DOT_INACTIVE_COLOR = Color(0xFF99CFC6);

const String LOGO_ASSET_PATH = 'assets/images/logo.png';
const String APP_NAME = 'VibeSpot';
const String APP_TAGLINE = 'Find Kathmandu cafes by your mood';
const String EDITION_LABEL = 'KATHMANDU VALLEY EDITION • V1.0';

const int SPLASH_DURATION_SECONDS = 3;
const int DOT_ANIMATION_MS = 450;
const int LOADING_DOT_COUNT = 3;

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? redirectTimer;
  Timer? dotTimer;
  int activeDotIndex = 0;

  @override
  void initState() {
    super.initState();
    _startDotAnimation();
    _startRedirectTimer();
  }

  void _startDotAnimation([int intervalMs = DOT_ANIMATION_MS]) {
    dotTimer = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      if (!mounted) return;
      setState(() {
        activeDotIndex = (activeDotIndex + 1) % LOADING_DOT_COUNT;
      });
    });
  }

  void _startRedirectTimer([int delaySeconds = SPLASH_DURATION_SECONDS]) {
    redirectTimer = Timer(Duration(seconds: delaySeconds), _navigateNext);
  }

  void _navigateNext() {
    if (!mounted) return;
    dotTimer?.cancel();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OnboardingPage()),
    );
  }

  @override
  void dispose() {
    redirectTimer?.cancel();
    dotTimer?.cancel();
    super.dispose();
  }

  Widget _buildLogo([double size = 54.0]) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.0),
      child: Image.asset(
        LOGO_ASSET_PATH,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: size,
            height: size,
            color: LOGO_BG_COLOR,
            alignment: Alignment.center,
            child: Icon(
              Icons.location_on_outlined,
              color: Colors.white,
              size: size * 0.58,
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoadingDot({required bool isActive}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 5.0),
      width: 8.0,
      height: 8.0,
      decoration: BoxDecoration(
        color: isActive ? PRIMARY_COLOR : DOT_INACTIVE_COLOR,
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BACKGROUND_COLOR,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              const Spacer(),
              _buildLogo(),
              const SizedBox(height: 36.0),
              const Text(
                APP_NAME,
                style: TextStyle(
                  fontSize: 28.0,
                  fontWeight: FontWeight.w700,
                  color: TEXT_DARK_COLOR,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 10.0),
              const Text(
                APP_TAGLINE,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.w400,
                  color: TEXT_MUTED_COLOR,
                ),
              ),
              const SizedBox(height: 28.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  LOADING_DOT_COUNT,
                  (index) =>
                      _buildLoadingDot(isActive: index == activeDotIndex),
                ),
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.only(bottom: 24.0),
                child: Text(
                  EDITION_LABEL,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: TEXT_MUTED_COLOR,
                    letterSpacing: 0.9,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}