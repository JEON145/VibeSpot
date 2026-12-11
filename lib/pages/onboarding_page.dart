import 'package:material_ui/material_ui.dart';
import 'login_page.dart';

const Color PRIMARY_COLOR = Color(0xFF007A68);
const Color LOGO_BG_COLOR = Color(0xFF0F5C66);
const Color CARD_BG_COLOR = Color(0xFFF0F9F7);
const Color BACKGROUND_COLOR = Color(0xFFFFFFFF);
const Color TEXT_DARK_COLOR = Color(0xFF0F172A);
const Color TEXT_MUTED_COLOR = Color(0xFF64748B);
const Color BADGE_BG_COLOR = Color(0xFFEAF0FA);
const Color BADGE_TEXT_COLOR = Color(0xFF334155);
const Color DOT_INACTIVE_COLOR = Color(0xFFCBD5E1);

const String LOGO_ASSET_PATH = 'assets/images/logo.png';
const double DEFAULT_PADDING = 24.0;
const double BUTTON_RADIUS = 10.0;
const double BUTTON_HEIGHT = 52.0;
const int PAGE_ANIMATION_MS = 300;

class OnboardingSlide {
  final String badge;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> highlights;

  const OnboardingSlide({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.highlights,
  });
}

const List<OnboardingSlide> ONBOARDING_SLIDES = [
  OnboardingSlide(
    badge: 'MOOD-BASED',
    title: 'Find Cafes by Your Mood',
    subtitle:
        'Pick how you feel—quiet study, cozy hangout, or a date spot—and get Kathmandu cafes that fit the vibe.',
    icon: Icons.local_cafe_outlined,
    highlights: ['Quiet Study', 'Cozy', 'Date Spot'],
  ),
  OnboardingSlide(
    badge: 'KATHMANDU VALLEY',
    title: 'Explore Local Spots Nearby',
    subtitle:
        'Browse handpicked cafes across Thamel, Lazimpat, and Durbar Marg with upfront Rs. price ranges.',
    icon: Icons.location_on_outlined,
    highlights: ['Thamel', 'Lazimpat', 'Durbar Marg'],
  ),
  OnboardingSlide(
    badge: 'SMART PICKS',
    title: 'Save Your Go-To Hangouts',
    subtitle:
        'Check free WiFi, power outlets, and ratings at a glance, then bookmark your favorite spots for later.',
    icon: Icons.bookmark_border_rounded,
    highlights: ['Free WiFi', 'Power Outlets', 'Top Rated'],
  ),
];

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController pageController = PageController();
  int currentPageIndex = 0;

  bool get isLastPage => currentPageIndex == ONBOARDING_SLIDES.length - 1;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void _animateToPage(int targetIndex, [int durationMs = PAGE_ANIMATION_MS]) {
    pageController.animateToPage(
      targetIndex,
      duration: Duration(milliseconds: durationMs),
      curve: Curves.easeInOut,
    );
  }

  void _handleNext() {
    if (isLastPage) {
      _goToLogin();
      return;
    }
    _animateToPage(currentPageIndex + 1);
  }

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  Widget _buildLogo([double size = 34.0]) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6.0),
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
              size: size * 0.6,
            ),
          );
        },
      ),
    );
  }

  Widget _buildPageDot({required bool isActive}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      width: isActive ? 24.0 : 8.0,
      height: 8.0,
      decoration: BoxDecoration(
        color: isActive ? PRIMARY_COLOR : DOT_INACTIVE_COLOR,
        borderRadius: BorderRadius.circular(4.0),
      ),
    );
  }

  Widget _buildHighlightChip({required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: BACKGROUND_COLOR,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
          color: PRIMARY_COLOR.withValues(alpha: 0.2),
          width: 1.0,
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12.0,
          fontWeight: FontWeight.w600,
          color: PRIMARY_COLOR,
        ),
      ),
    );
  }

  Widget _buildSlideContent({required OnboardingSlide slide}) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: DEFAULT_PADDING),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 12.0),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 40.0,
            ),
            decoration: BoxDecoration(
              color: CARD_BG_COLOR,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Column(
              children: [
                Container(
                  width: 88.0,
                  height: 88.0,
                  decoration: const BoxDecoration(
                    color: PRIMARY_COLOR,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    slide.icon,
                    color: Colors.white,
                    size: 42.0,
                  ),
                ),
                const SizedBox(height: 24.0),
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  alignment: WrapAlignment.center,
                  children: slide.highlights
                      .map((item) => _buildHighlightChip(label: item))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32.0),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 5.0,
            ),
            decoration: BoxDecoration(
              color: BADGE_BG_COLOR,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Text(
              slide.badge,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: BADGE_TEXT_COLOR,
                letterSpacing: 0.6,
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            slide.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 25.0,
              fontWeight: FontWeight.w700,
              color: TEXT_DARK_COLOR,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 12.0),
          Text(
            slide.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15.0,
              height: 1.5,
              color: TEXT_MUTED_COLOR,
            ),
          ),
          const SizedBox(height: 16.0),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BACKGROUND_COLOR,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                DEFAULT_PADDING,
                16.0,
                DEFAULT_PADDING,
                8.0,
              ),
              child: Row(
                children: [
                  _buildLogo(34.0),
                  const SizedBox(width: 10.0),
                  const Text(
                    'VibeSpot',
                    style: TextStyle(
                      fontSize: 17.0,
                      fontWeight: FontWeight.w700,
                      color: TEXT_DARK_COLOR,
                    ),
                  ),
                  const Spacer(),
                  if (!isLastPage)
                    TextButton(
                      onPressed: _goToLogin,
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: TEXT_MUTED_COLOR,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: ONBOARDING_SLIDES.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPageIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Center(
                    child: _buildSlideContent(slide: ONBOARDING_SLIDES[index]),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                DEFAULT_PADDING,
                8.0,
                DEFAULT_PADDING,
                24.0,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      ONBOARDING_SLIDES.length,
                      (index) =>
                          _buildPageDot(isActive: index == currentPageIndex),
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  SizedBox(
                    width: double.infinity,
                    height: BUTTON_HEIGHT,
                    child: ElevatedButton(
                      onPressed: _handleNext,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: PRIMARY_COLOR,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(BUTTON_RADIUS),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isLastPage ? 'Get Started' : 'Next',
                            style: const TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          const Icon(Icons.arrow_forward, size: 19.0),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}