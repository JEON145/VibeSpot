import 'package:material_ui/material_ui.dart';

import 'dashboard_page.dart';
import 'login_page.dart';

const Color primaryColor = Color(0xFF007A68);
const Color backgroundColor = Color(0xFFFFFFFF);
const Color textDarkColor = Color(0xFF0F172A);
const Color textLabelColor = Color(0xFF1E293B);
const Color textMutedColor = Color(0xFF64748B);
const Color borderColor = Color(0xFFEDF1F5);
const Color badgeBgColor = Color(0xFFEAF0FA);
const Color badgeTextColor = Color(0xFF334155);

const double defaultPadding = 20.0;
const double inputRadius = 10.0;
const double buttonHeight = 52.0;
const int minPasswordLength = 8;

const List<Map<String, dynamic>> moodOptions = [
  {'label': 'Quiet Study', 'icon': Icons.menu_book_outlined},
  {'label': 'Cozy', 'icon': Icons.local_cafe_outlined},
  {'label': 'Date Spot', 'icon': Icons.favorite_border},
  {'label': 'Budget', 'icon': Icons.savings_outlined},
  {'label': 'Group', 'icon': Icons.groups_outlined},
];

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordHidden = true;
  final Set<String> selectedMoods = {'Quiet Study', 'Cozy'};

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      isPasswordHidden = !isPasswordHidden;
    });
  }

  void _toggleMood(String moodLabel) {
    setState(() {
      if (selectedMoods.contains(moodLabel)) {
        selectedMoods.remove(moodLabel);
      } else {
        selectedMoods.add(moodLabel);
      }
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

  void _handleSignup() {
    if (!formKey.currentState!.validate()) {
      return;
    }
    if (selectedMoods.isEmpty) {
      _showSnackMessage('Please select at least one mood');
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const DashboardPage()),
      (route) => false,
    );
  }

  void _goToLogin() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    }
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
            color: textLabelColor,
          ),
        ),
        const SizedBox(height: 8.0),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          validator: validator,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(color: textMutedColor, fontSize: 14.5),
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
          ),
        ),
      ],
    );
  }

  Widget _buildMoodChip({
    required String label,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : backgroundColor,
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(
            color: isSelected ? primaryColor : borderColor,
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 17.0,
              color: isSelected ? Colors.white : textLabelColor,
            ),
            const SizedBox(width: 8.0),
            Text(
              label,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : textLabelColor,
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
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: defaultPadding,
                  vertical: 16.0,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: _goToLogin,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: const Icon(
                              Icons.arrow_back,
                              color: textDarkColor,
                              size: 24.0,
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          const Text(
                            'Create Account',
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
                              'Step 1 of 2',
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w600,
                                color: badgeTextColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28.0),
                      _buildInputField(
                        controller: fullNameController,
                        label: 'Full Name',
                        hintText: 'e.g., Jeson Shrestha',
                        keyboardType: TextInputType.name,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your full name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20.0),
                      _buildInputField(
                        controller: emailController,
                        label: 'Email address',
                        hintText: 'jeson@vibespot.np',
                        keyboardType: TextInputType.emailAddress,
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
                      const SizedBox(height: 20.0),
                      _buildInputField(
                        controller: passwordController,
                        label: 'Create Password',
                        hintText: 'Minimum $minPasswordLength characters',
                        obscureText: isPasswordHidden,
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
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please create a password';
                          }
                          if (value.length < minPasswordLength) {
                            return 'Password must be at least $minPasswordLength characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 28.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Select your usual moods',
                            style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.w700,
                              color: textDarkColor,
                            ),
                          ),
                          Text(
                            '${selectedMoods.length} selected',
                            style: const TextStyle(
                              fontSize: 13.0,
                              fontWeight: FontWeight.w600,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4.0),
                      const Text(
                        'Personalize your Kathmandu cafe recommendations',
                        style: TextStyle(fontSize: 13.0, color: textMutedColor),
                      ),
                      const SizedBox(height: 14.0),
                      Wrap(
                        spacing: 10.0,
                        runSpacing: 10.0,
                        children: moodOptions.map((mood) {
                          final String label = mood['label'] as String;
                          final IconData icon = mood['icon'] as IconData;
                          return _buildMoodChip(
                            label: label,
                            icon: icon,
                            isSelected: selectedMoods.contains(label),
                            onTap: () => _toggleMood(label),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24.0),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                defaultPadding,
                8.0,
                defaultPadding,
                20.0,
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: buttonHeight,
                    child: ElevatedButton(
                      onPressed: _handleSignup,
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
                            'Sign Up',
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
                  const SizedBox(height: 18.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already have an account? ',
                        style: TextStyle(fontSize: 13.5, color: textMutedColor),
                      ),
                      GestureDetector(
                        onTap: _goToLogin,
                        child: const Text(
                          'Log in',
                          style: TextStyle(
                            fontSize: 13.5,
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
          ],
        ),
      ),
    );
  }
}
