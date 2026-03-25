import 'package:flutter/material.dart';

void main() {
  runApp(const AplayaApp());
}

class AplayaApp extends StatelessWidget {
  const AplayaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AplayA Esports Cafe',
      home: const WelcomeScreen(),
    );
  }
}

class AppColors {
  static const Color skyBlue = Color(0xFF38BDF8);
  static const Color blue = Color(0xFF2563EB);
  static const Color lightPanel = Color(0xFFF8FBFF);
  static const Color border = Color(0xFFD5E7F5);
  static const Color textDark = Color(0xFF0F172A);
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFFACC15);
  static const Color reserved = Color(0xFFF59E0B);
}

class AppScaffold extends StatelessWidget {
  final Widget child;

  const AppScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2CB7F5), Color(0xFF1457E6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MainCard extends StatelessWidget {
  final List<Widget> children;

  const MainCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.16),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.30)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x40000000),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}

class LogoBox extends StatelessWidget {
  const LogoBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      height: 92,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bolt, color: Colors.white, size: 34),
          SizedBox(height: 4),
          Text(
            'AplayA',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class AppInput extends StatelessWidget {
  final String hint;
  final IconData icon;
  final TextEditingController? controller;
  final bool obscureText;

  const AppInput({
    super.key,
    required this.hint,
    required this.icon,
    this.controller,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.lightPanel,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textDark),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscureText,
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
              ),
              style: const TextStyle(
                color: AppColors.textDark,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final Color? color;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? AppColors.blue,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.white24,
          disabledForegroundColor: Colors.white70,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: onTap,
        child: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: MainCard(
        children: [
          const LogoBox(),
          const SizedBox(height: 22),
          const Text(
            'Welcome to AplayA Esports Cafe',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 32),
          PrimaryButton(
            text: 'NEW CUSTOMER',
            color: AppColors.success,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegisterScreen()),
              );
            },
          ),
          const SizedBox(height: 14),
          PrimaryButton(
            text: 'EXISTING CUSTOMER',
            color: AppColors.skyBlue,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ExistingCustomerScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final usernameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: MainCard(
        children: [
          const LogoBox(),
          const SizedBox(height: 18),
          const SectionTitle('Create an Account'),
          const SizedBox(height: 12),
          const Divider(color: Colors.white54),
          const SizedBox(height: 16),
          AppInput(
            hint: 'Username',
            icon: Icons.person_outline,
            controller: usernameController,
          ),
          const SizedBox(height: 14),
          AppInput(
            hint: 'Phone Number',
            icon: Icons.phone_outlined,
            controller: phoneController,
          ),
          const SizedBox(height: 14),
          AppInput(
            hint: 'Email',
            icon: Icons.mail_outline,
            controller: emailController,
          ),
          const SizedBox(height: 14),
          AppInput(
            hint: 'Create Password',
            icon: Icons.lock_outline,
            controller: passwordController,
            obscureText: true,
          ),
          const SizedBox(height: 14),
          AppInput(
            hint: 'Confirm Password',
            icon: Icons.lock_outline,
            controller: confirmPasswordController,
            obscureText: true,
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            text: 'Create Account',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ReservationScreen(
                    prefilledName: usernameController.text,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class ExistingCustomerScreen extends StatefulWidget {
  const ExistingCustomerScreen({super.key});

  @override
  State<ExistingCustomerScreen> createState() =>
      _ExistingCustomerScreenState();
}

class _ExistingCustomerScreenState extends State<ExistingCustomerScreen> {
  final usernameController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: MainCard(
        children: [
          const LogoBox(),
          const SizedBox(height: 20),
          const SectionTitle('Existing Customer'),
          const SizedBox(height: 12),
          const Divider(color: Colors.white54),
          const SizedBox(height: 20),
          AppInput(
            hint: 'Enter your Username or Phone number',
            icon: Icons.search,
            controller: usernameController,
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.lightPanel,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: const Text(
              'Balance Remaining:',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: 180,
            child: PrimaryButton(
              text: 'TOP UP',
              color: AppColors.skyBlue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TopUpScreen(
                      prefilledUsername: usernameController.text,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            text: 'Continue',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ReservationScreen(
                    prefilledName: usernameController.text,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ForgotPasswordScreen(),
                ),
              );
            },
            child: const Text(
              'Forgot Password?',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TopUpScreen extends StatefulWidget {
  final String prefilledUsername;

  const TopUpScreen({super.key, this.prefilledUsername = ''});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  late final TextEditingController usernameController;
  String selectedAmount = '';

  final List<String> amounts = const [
    '₱20',
    '₱40',
    '₱60',
    '₱80',
    '₱100',
    '₱200',
    '₱300',
    '₱500',
    '₱1000',
  ];

  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController(text: widget.prefilledUsername);
  }

  @override
  void dispose() {
    usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: MainCard(
        children: [
          const LogoBox(),
          const SizedBox(height: 18),
          const Text(
            'AplayA Esports Cafe',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          const Divider(color: Colors.white54),
          const SizedBox(height: 16),
          AppInput(
            hint: 'Enter your Username',
            icon: Icons.person_outline,
            controller: usernameController,
          ),
          const SizedBox(height: 22),
          const Text(
            'Select Amount: (Cash Payment Only)',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: amounts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.6,
            ),
            itemBuilder: (context, index) {
              final amount = amounts[index];
              final isSelected = selectedAmount == amount;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedAmount = amount;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.skyBlue : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? Colors.white : AppColors.border,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    amount,
                    style: TextStyle(
                      color:
                          isSelected ? Colors.white : AppColors.textDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            text: selectedAmount.isEmpty
                ? 'Select Amount First'
                : 'Top Up $selectedAmount',
            onTap: selectedAmount.isEmpty
                ? null
                : () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Top up of $selectedAmount selected for ${usernameController.text.isEmpty ? "user" : usernameController.text}',
                        ),
                      ),
                    );
                  },
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            text: 'Back',
            color: AppColors.blue,
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}

class ReservationScreen extends StatefulWidget {
  final String prefilledName;

  const ReservationScreen({super.key, this.prefilledName = ''});

  @override
  State<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends State<ReservationScreen> {
  late final TextEditingController nameController;
  String selectedPc = 'PC - 1';

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.prefilledName);
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pcs = ['PC - 1', 'PC - 15', 'PC - 20', 'PC - 6'];

    return AppScaffold(
      child: MainCard(
        children: [
          const LogoBox(),
          const SizedBox(height: 18),
          const SectionTitle('Reservation'),
          const SizedBox(height: 18),
          AppInput(
            hint: 'Enter your name',
            icon: Icons.person_outline,
            controller: nameController,
          ),
          const SizedBox(height: 20),
          const Text(
            'Select a PC',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(
                child: _StatusTag(label: 'Available', color: AppColors.success),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _StatusTag(label: 'Reserved', color: AppColors.reserved),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: pcs.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.5,
            ),
            itemBuilder: (context, index) {
              final pc = pcs[index];
              final selected = selectedPc == pc;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedPc = pc;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: selected ? AppColors.skyBlue : AppColors.lightPanel,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: selected ? Colors.white : AppColors.border,
                      width: selected ? 2 : 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    pc,
                    style: TextStyle(
                      color: selected ? Colors.white : AppColors.textDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            text: 'Reserve Now',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QueueDisplayScreen(
                    reservedName: nameController.text.isEmpty
                        ? 'Guest'
                        : nameController.text,
                    reservedPc: selectedPc,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class QueueDisplayScreen extends StatelessWidget {
  final String reservedName;
  final String reservedPc;

  const QueueDisplayScreen({
    super.key,
    required this.reservedName,
    required this.reservedPc,
  });

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: MainCard(
        children: [
          const LogoBox(),
          const SizedBox(height: 18),
          const Text(
            'AplayA Esports Cafe',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Now Serving',
            style: TextStyle(
              color: AppColors.warning,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.lightPanel,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              '$reservedName - $reservedPc\nJB - PC 7\nJhomari - PC 15',
              style: const TextStyle(
                color: AppColors.textDark,
                fontWeight: FontWeight.w700,
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'WAITING LIST',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '1. Ryel\n2. Mark\n3. Benedict\n4. Darrel',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 30),
          PrimaryButton(
            text: 'Back to Home',
            color: AppColors.blue,
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final usernameController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: MainCard(
        children: [
          const LogoBox(),
          const SizedBox(height: 20),
          const SectionTitle('Forgot your Password?'),
          const SizedBox(height: 16),
          AppInput(
            hint: 'Enter your Username',
            icon: Icons.person_outline,
            controller: usernameController,
          ),
          const SizedBox(height: 14),
          AppInput(
            hint: 'New Password',
            icon: Icons.lock_outline,
            controller: newPasswordController,
            obscureText: true,
          ),
          const SizedBox(height: 14),
          AppInput(
            hint: 'Confirm Password',
            icon: Icons.lock_outline,
            controller: confirmPasswordController,
            obscureText: true,
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            text: 'Confirm',
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _StatusTag extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusTag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}