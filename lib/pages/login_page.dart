import 'package:material_ui/material_ui.dart';

import 'dashboard_page.dart';
import 'signup_page.dart';

const Color primaryColor = Color(0xFF007A68);
const Color logoBgColor = Color(0xFF0F5C66);
const Color backgroundColor = Color(0xFFFFFFFF);
const Color textDarkColor = Color(0xFF0F172A);
const Color textLabelColor = Color(0xFF1E293B);
const Color textMutedColor = Color(0xFF64748B);
const Color borderColor = Color(0xFFE2E8F0);
const Color badgeBgColor = Color(0xFFE5EAF3);
const Color badgeTextColor = Color(0xFF475569);

const String logoAssetPath = 'assets/images/logo.png';
const double defaultPadding = 24.0;
const double inputRadius = 10.0;
const double buttonHeight = 52.0;
const int minPasswordLength = 8;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordHidden = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      isPasswordHidden = !isPasswordHidden;
    });
  }

  void _showSnackMessage(String message, [int durationSeconds = 2]) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: durationSeconds),
      ),
    );
  }

  void _handleLogin() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardPage()),
    );
  }

  void _openSignupPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SignupPage()),
    );
  }

  Widget _buildLogo([double size = 40.0]) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6.0),
      child: Image.asset(
        logoAssetPath,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: size,
            height: size,
            color: logoBgColor,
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

  InputDecoration _buildInputDecoration({
    required String hintText,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: textMutedColor, fontSize: 14.0),
      suffixIcon: suffixIcon,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14.0,
        vertical: 15.0,
      ),
      filled: true,
      fillColor: backgroundColor,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(inputRadius),
        borderSide: const BorderSide(color: borderColor, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(inputRadius),
        borderSide: const BorderSide(color: primaryColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(inputRadius),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(inputRadius),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: defaultPadding,
            vertical: 28.0,
          ),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16.0),
                Row(
                  children: [
                    _buildLogo(40.0),
                    const SizedBox(width: 12.0),
                    const Text(
                      'VibeSpot',
                      style: TextStyle(
                        fontSize: 19.0,
                        fontWeight: FontWeight.w700,
                        color: textDarkColor,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 5.0,
                      ),
                      decoration: BoxDecoration(
                        color: badgeBgColor,
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: const Text(
                        'KTM',
                        style: TextStyle(
                          fontSize: 12.0,
                          fontWeight: FontWeight.w600,
                          color: badgeTextColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32.0),
                const Text(
                  'Welcome back',
                  style: TextStyle(
                    fontSize: 28.0,
                    fontWeight: FontWeight.w700,
                    color: textDarkColor,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 6.0),
                const Text(
                  'Sign in to explore Kathmandu spots',
                  style: TextStyle(fontSize: 15.0, color: textMutedColor),
                ),
                const SizedBox(height: 28.0),
                const Text(
                  'Email address',
                  style: TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    color: textLabelColor,
                  ),
                ),
                const SizedBox(height: 8.0),
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _buildInputDecoration(hintText: ''),
                  validator: (value) {
                    final String trimmedValue = value?.trim() ?? '';
                    if (trimmedValue.isEmpty) {
                      return 'Please enter your email address';
                    }
                    if (!trimmedValue.contains('@') ||
                        !trimmedValue.contains('.')) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 6.0),
                const Text(
                  'Enter your registered email',
                  style: TextStyle(fontSize: 12.5, color: textMutedColor),
                ),
                const SizedBox(height: 22.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Password',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: textLabelColor,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _showSnackMessage(
                        'Password reset will be available soon.',
                      ),
                      child: const Text(
                        'Forgot?',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                TextFormField(
                  controller: passwordController,
                  obscureText: isPasswordHidden,
                  decoration: _buildInputDecoration(
                    hintText: '',
                    suffixIcon: IconButton(
                      onPressed: _togglePasswordVisibility,
                      icon: Icon(
                        isPasswordHidden
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: textMutedColor,
                        size: 21.0,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < minPasswordLength) {
                      return 'Password must be at least $minPasswordLength characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 28.0),
                SizedBox(
                  width: double.infinity,
                  height: buttonHeight,
                  child: ElevatedButton(
                    onPressed: _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(inputRadius),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Log In',
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 8.0),
                        Icon(Icons.arrow_forward, size: 19.0),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(fontSize: 14.0, color: textMutedColor),
                    ),
                    GestureDetector(
                      onTap: _openSignupPage,
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
