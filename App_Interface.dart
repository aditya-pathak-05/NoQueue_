import 'package:flutter/material.dart';

void main() {
  runApp(const NoQueueApp());
}

// ==========================================
// COLOR PALETTE & THEME CONFIGURATION
// ==========================================
class AppColors {
  static const Color background = Color(0xFF0B0914); // Deep Midnight Purple-Black
  static const Color backgroundGlow = Color(0xFF1E1136); // Subtle Purple Tint
  static const Color surface = Color(0xFF161324); // Elevated Card Dark
  static const Color surfaceLight = Color(0xFF231E38); // Input / Pill Dark
  static const Color primaryCoral = Color(0xFFFF2E63); // Electric Coral
  static const Color primaryPurple = Color(0xFF8338EC); // Vibrant Electric Purple
  static const Color deepViolet = Color(0xFF43125F); // Rich Royal Violet
  static const Color accentYellow = Color(0xFFFFE600); // Cyber Mango Yellow
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA8A2BE);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [primaryCoral, primaryPurple],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient purpleBannerGradient = LinearGradient(
    colors: [primaryPurple, deepViolet, Color(0xFF240046)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class FeatureItem {
  final IconData icon;
  final String title;
  final String desc;

  const FeatureItem({
    required this.icon,
    required this.title,
    required this.desc,
  });
}

class NoQueueApp extends StatelessWidget {
  const NoQueueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NoQueue - Skip the Campus Line',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primaryPurple,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primaryPurple,
          secondary: AppColors.accentYellow,
          surface: AppColors.surface,
        ),
        useMaterial3: true,
      ),
      home: const LandingPage(),
    );
  }
}

// ==========================================
// 1. RESPONSIVE LANDING PAGE
// ==========================================
class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  bool isTakeawaySelected = true;

  void _navigateToAuth({required bool isLogin}) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            AuthScreen(initialIsLogin: isLogin),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.08),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            )),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.backgroundGlow,
              AppColors.background,
              AppColors.background,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool isWide = constraints.maxWidth > 800;

              return SingleChildScrollView(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1100),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isWide ? 40.0 : 20.0,
                        vertical: 16.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // TOP NAVIGATION BAR
                          _buildTopBar(isWide),
                          SizedBox(height: isWide ? 48 : 28),

                          // HERO SECTION
                          if (isWide)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                    flex: 6, child: _buildHeroContent(isWide)),
                                const SizedBox(width: 40),
                                Expanded(
                                    flex: 5,
                                    child: _buildLiveOrderPreviewCard()),
                              ],
                            )
                          else ...[
                            _buildHeroContent(isWide),
                            const SizedBox(height: 28),
                            _buildLiveOrderPreviewCard(),
                          ],

                          const SizedBox(height: 44),

                          // CORE VALUE PROPS
                          _buildFeatureGrid(isWide),

                          const SizedBox(height: 44),

                          // BOTTOM CTA BANNER
                          _buildBottomBanner(isWide),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(bool isWide) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Brand Logo with Purple-Coral Gradient
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppColors.brandGradient,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryPurple.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.bolt_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'NoQueue',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.accentYellow,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'CAMPUS',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),

        // Auth Buttons
        Row(
          children: [
            TextButton(
              onPressed: () => _navigateToAuth(isLogin: true),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textPrimary,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              ),
              child: const Text(
                'Log in',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () => _navigateToAuth(isLogin: false),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentYellow,
                foregroundColor: Colors.black,
                elevation: 0,
                padding: EdgeInsets.symmetric(
                  horizontal: isWide ? 20 : 14,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Sign Up',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroContent(bool isWide) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Pill Tag
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(20),
            border:
                Border.all(color: AppColors.primaryPurple.withValues(alpha: 0.5)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.local_fire_department_rounded,
                  color: AppColors.primaryCoral, size: 16),
              SizedBox(width: 6),
              Text(
                '10-Min Break? Zero Waiting.',
                style: TextStyle(
                  color: AppColors.accentYellow,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Main Headline
        Text(
          'Skip the Canteen Line.\nGrab & Go.',
          style: TextStyle(
            fontSize: isWide ? 48 : 34,
            fontWeight: FontWeight.w900,
            height: 1.1,
            letterSpacing: -1.0,
          ),
        ),
        const SizedBox(height: 14),

        // Concise Subtitle
        Text(
          'Pre-order from campus canteens & nearby joints before your lecture ends. Walk in, flash your QR, grab your food.',
          style: TextStyle(
            fontSize: isWide ? 17 : 15,
            color: AppColors.textSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 24),

        // Interactive Mode Switcher
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border:
                Border.all(color: AppColors.primaryPurple.withValues(alpha: 0.25)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildModeTab(
                label: '⚡ Instant Takeaway',
                selected: isTakeawaySelected,
                onTap: () => setState(() => isTakeawaySelected = true),
              ),
              _buildModeTab(
                label: '🛵 Hostel / Gate Drop',
                selected: !isTakeawaySelected,
                onTap: () => setState(() => isTakeawaySelected = false),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Gradient Primary CTA Button
        Container(
          width: isWide ? 260 : double.infinity,
          height: 54,
          decoration: BoxDecoration(
            gradient: AppColors.brandGradient,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryPurple.withValues(alpha: 0.35),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ElevatedButton(
            onPressed: () => _navigateToAuth(isLogin: false),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Order Now',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildModeTab({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.surfaceLight : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: selected
              ? Border.all(
                  color: AppColors.primaryPurple.withValues(alpha: 0.7))
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : AppColors.textSecondary,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  // Interactive App Preview Card with Purple Glow
  Widget _buildLiveOrderPreviewCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1C1630), AppColors.surface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border:
            Border.all(color: AppColors.primaryPurple.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPurple.withValues(alpha: 0.22),
            blurRadius: 34,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Live Status Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.accentYellow,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    isTakeawaySelected ? 'LIVE PICKUP TOKEN' : 'HOSTEL DROP ETA',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppColors.accentYellow,
                      letterSpacing: 0.8,
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryCoral.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isTakeawaySelected ? 'Ready in 6 mins' : '18 mins',
                  style: const TextStyle(
                    color: AppColors.primaryCoral,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Trending Campus Cravings List
          const Text(
            'Trending on Campus 🔥',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),

          _buildFoodItemTile(
            emoji: '🍔',
            title: 'Peri-Peri Paneer Burger',
            stall: 'Main Canteen • Counter 2',
            price: '₹89',
            tag: 'NO LINE',
          ),
          const SizedBox(height: 10),
          _buildFoodItemTile(
            emoji: '🌯',
            title: 'Double Egg Chicken Roll',
            stall: 'North Gate Hangout',
            price: '₹110',
            tag: '5 MIN PREP',
          ),
          const SizedBox(height: 10),
          _buildFoodItemTile(
            emoji: '🧋',
            title: 'Hazelnut Cold Coffee',
            stall: 'Nescafe Kiosk',
            price: '₹65',
            tag: 'INSTANT',
          ),
        ],
      ),
    );
  }

  Widget _buildFoodItemTile({
    required String emoji,
    required String title,
    required String stall,
    required String price,
    required String tag,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  stall,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                tag,
                style: const TextStyle(
                  color: AppColors.accentYellow,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureGrid(bool isWide) {
    const List<FeatureItem> features = [
      FeatureItem(
        icon: Icons.qr_code_scanner_rounded,
        title: 'QR Fast-Track',
        desc: 'Skip the crowd. Scan at the express counter and pick up.',
      ),
      FeatureItem(
        icon: Icons.schedule_rounded,
        title: 'Schedule Between Classes',
        desc: 'Set pickup for 1:00 PM sharp while still in your 12 PM lecture.',
      ),
      FeatureItem(
        icon: Icons.currency_rupee_rounded,
        title: 'Student Pocket Friendly',
        desc: 'Zero platform markup on campus canteen menus + split bills.',
      ),
    ];

    if (isWide) {
      return Row(
        children: features
            .map(
              (f) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: _buildFeatureCard(f.icon, f.title, f.desc),
                ),
              ),
            )
            .toList(),
      );
    }

    return Column(
      children: features
          .map(
            (f) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _buildFeatureCard(f.icon, f.title, f.desc),
            ),
          )
          .toList(),
    );
  }

  Widget _buildFeatureCard(IconData icon, String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryPurple.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primaryPurple, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBanner(bool isWide) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isWide ? 32 : 22),
      decoration: BoxDecoration(
        gradient: AppColors.purpleBannerGradient,
        borderRadius: BorderRadius.circular(22),
        border:
            Border.all(color: AppColors.primaryPurple.withValues(alpha: 0.45)),
      ),
      child: Flex(
        direction: isWide ? Axis.horizontal : Axis.vertical,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment:
            isWide ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hungry right now?',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Sign up with your college ID & get ₹50 off your first takeaway.',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 14,
                ),
              ),
            ],
          ),
          if (!isWide) const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => _navigateToAuth(isLogin: false),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentYellow,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Claim Free Pass',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
//         LOGIN & SIGN UP SCREEN
// ==========================================
class AuthScreen extends StatefulWidget {
  final bool initialIsLogin;

  const AuthScreen({super.key, required this.initialIsLogin});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late bool isLogin;
  bool obscurePassword = true;
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isLogin = widget.initialIsLogin;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.accentYellow,
          behavior: SnackBarBehavior.floating,
          content: Text(
            isLogin
                ? 'Welcome back! Loading campus canteens...'
                : 'Account created! Your ₹50 first-order pass is active.',
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accentYellow,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'NOQUEUE CAMPUS',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isLogin ? 'Back for seconds?' : 'Join the fast lane.',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    isLogin
                        ? 'Log in to track your live token & reorder favorites.'
                        : 'Create your student account in 15 seconds.',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Name Field (Sign Up Only)
                  if (!isLogin) ...[
                    _buildInputField(
                      controller: _nameController,
                      hint: 'Full Name',
                      icon: Icons.person_outline_rounded,
                      validator: (val) => (val == null || val.trim().isEmpty)
                          ? 'Enter your name'
                          : null,
                    ),
                    const SizedBox(height: 14),
                  ],

                  // Email / Phone Field
                  _buildInputField(
                    controller: _emailController,
                    hint: 'College Email or Phone',
                    icon: Icons.alternate_email_rounded,
                    validator: (val) => (val == null || val.trim().length < 5)
                        ? 'Enter a valid email or phone'
                        : null,
                  ),
                  const SizedBox(height: 14),

                  // Password Field
                  _buildInputField(
                    controller: _passwordController,
                    hint: 'Password',
                    icon: Icons.lock_outline_rounded,
                    isPassword: true,
                    obscureText: obscurePassword,
                    onToggleVisibility: () =>
                        setState(() => obscurePassword = !obscurePassword),
                    validator: (val) => (val == null || val.length < 6)
                        ? 'Minimum 6 characters'
                        : null,
                  ),

                  if (isLogin) ...[
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ] else
                    const SizedBox(height: 22),

                  // Gradient Submit Button
                  Container(
                    width: double.infinity,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: AppColors.brandGradient,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ElevatedButton(
                      onPressed: _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        isLogin ? 'Log In' : 'Create Account',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Toggle Login / Sign Up
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isLogin
                            ? "New to NoQueue? "
                            : "Already have an account? ",
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      GestureDetector(
                        onTap: () => setState(() => isLogin = !isLogin),
                        child: Text(
                          isLogin ? 'Sign Up' : 'Log In',
                          style: const TextStyle(
                            color: AppColors.accentYellow,
                            fontWeight: FontWeight.w800,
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
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onToggleVisibility,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        prefixIcon: Icon(icon, color: AppColors.textSecondary, size: 20),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                onPressed: onToggleVisibility,
              )
            : null,
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              const BorderSide(color: AppColors.primaryPurple, width: 1.5),
        ),
      ),
    );
  }
}