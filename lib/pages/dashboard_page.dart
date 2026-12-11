import 'package:material_ui/material_ui.dart';
import 'login_page.dart';

const Color PRIMARY_COLOR = Color(0xFF007A68);
const Color BACKGROUND_COLOR = Color(0xFFFFFFFF);
const Color BADGE_BG_COLOR = Color(0xFFE6F4F1);
const Color TEXT_DARK_COLOR = Color(0xFF0F172A);
const Color TEXT_MUTED_COLOR = Color(0xFF64748B);

const String APP_BAR_TITLE = 'Dashboard';
const String SPRINT_BADGE_TEXT = 'SPRINT 1 • LOGGED IN';
const String DASHBOARD_HEADING = 'Dashboard Ready';
const String DASHBOARD_SUBTITLE =
    'Authentication is complete. Cafe discovery feed will be added in Sprint 2.';
const double DEFAULT_PADDING = 24.0;

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  void _handleLogout(BuildContext context, [String message = 'Logged out']) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  Widget _buildPlaceholderBody({
    required IconData icon,
    required String badgeText,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: DEFAULT_PADDING),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 6.0,
              ),
              decoration: BoxDecoration(
                color: BADGE_BG_COLOR,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Text(
                badgeText,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: PRIMARY_COLOR,
                  letterSpacing: 0.6,
                ),
              ),
            ),
            const SizedBox(height: 18.0),
            Icon(
              icon,
              size: 46.0,
              color: PRIMARY_COLOR,
            ),
            const SizedBox(height: 14.0),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w700,
                color: TEXT_DARK_COLOR,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14.0,
                height: 1.4,
                color: TEXT_MUTED_COLOR,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BACKGROUND_COLOR,
      appBar: AppBar(
        title: const Text(
          APP_BAR_TITLE,
          style: TextStyle(
            color: TEXT_DARK_COLOR,
            fontWeight: FontWeight.w700,
            fontSize: 18.0,
          ),
        ),
        backgroundColor: BACKGROUND_COLOR,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _handleLogout(context),
            tooltip: 'Log out',
            icon: const Icon(
              Icons.logout_rounded,
              color: TEXT_DARK_COLOR,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: _buildPlaceholderBody(
          icon: Icons.check_circle_outline_rounded,
          badgeText: SPRINT_BADGE_TEXT,
          title: DASHBOARD_HEADING,
          subtitle: DASHBOARD_SUBTITLE,
        ),
      ),
    );
  }
}