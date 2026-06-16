import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/utils/validators.dart';
import '../../../config/theme/app_theme.dart';

class SignupScreenV2 extends ConsumerStatefulWidget {
  const SignupScreenV2({Key? key}) : super(key: key);

  @override
  ConsumerState<SignupScreenV2> createState() => _SignupScreenV2State();
}

class _SignupScreenV2State extends ConsumerState<SignupScreenV2>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _displayNameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  bool _agreeToTerms = false;

  @override
  void initState() {
    super.initState();
    _displayNameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation =
        Tween<double>(begin: 0.0, end: 1.0).animate(_fadeController);
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _displayNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF00B894),
              AppTheme.primaryColor.withOpacity(0.7),
              const Color(0xFFA29BFE),
            ],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Center(
                        child: Column(
                          children: [
                            Container(
                              width: 80.w,
                              height: 80.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.2),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  '🚀',
                                  style: TextStyle(fontSize: 40.sp),
                                ),
                              ),
                            ),
                            SizedBox(height: 20.h),
                            Text(
                              "Create Account",
                              style: GoogleFonts.poppins(
                                fontSize: 28.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              "Start your English adventure",
                              style: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 40.h),

                      // Display Name
                      CustomTextField(
                        label: "Full Name",
                        hintText: "Enter your name",
                        controller: _displayNameController,
                        validator: validateDisplayName,
                        prefixIcon: const Icon(Icons.person_outlined),
                      ),
                      SizedBox(height: 16.h),

                      // Email
                      CustomTextField(
                        label: "Email",
                        hintText: "your@email.com",
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: validateEmail,
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                      SizedBox(height: 16.h),

                      // Password
                      CustomTextField(
                        label: "Password",
                        hintText: "••••••••",
                        controller: _passwordController,
                        obscureText: true,
                        validator: validatePassword,
                        prefixIcon: const Icon(Icons.lock_outlined),
                      ),
                      SizedBox(height: 16.h),

                      // Confirm Password
                      CustomTextField(
                        label: "Confirm Password",
                        hintText: "••••••••",
                        controller: _confirmPasswordController,
                        obscureText: true,
                        validator: (value) {
                          if (value != _passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                        prefixIcon: const Icon(Icons.lock_outlined),
                      ),
                      SizedBox(height: 16.h),

                      // Terms
                      Row(
                        children: [
                          Checkbox(
                            value: _agreeToTerms,
                            onChanged: (value) {
                              setState(() {
                                _agreeToTerms = value ?? false;
                              });
                            },
                            activeColor: Colors.white,
                          ),
                          Expanded(
                            child: Text(
                              "I agree to Terms & Conditions",
                              style: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),

                      // Error
                      if (authState.isError)
                        Container(
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF7675).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: Colors.white,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            authState.message ?? "An error occurred",
                            style: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      SizedBox(height: authState.isError ? 16.h : 0),

                      // Sign Up Button
                      CustomButton(
                        label: authState.isLoading ? "Creating..." : "Create Account",
                        isLoading: authState.isLoading,
                        backgroundColor: Colors.white,
                        textColor: AppTheme.primaryColor,
                        onPressed: () {
                          if (_formKey.currentState!.validate() &&
                              _agreeToTerms) {
                            ref.read(authProvider.notifier).signup(
                              _emailController.text,
                              _passwordController.text,
                              _displayNameController.text,
                            );
                          } else if (!_agreeToTerms) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Please agree to the terms',
                                ),
                              ),
                            );
                          }
                        },
                      ),
                      SizedBox(height: 20.h),

                      // Login Link
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: "Already have an account? ",
                            style: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              color: Colors.white.withOpacity(0.8),
                            ),
                            children: [
                              TextSpan(
                                text: "Login",
                                style: GoogleFonts.poppins(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => context.pop(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TapGestureRecognizer extends GestureRecognizer {
  VoidCallback? onTap;

  @override
  void addPointer(PointerDownEvent event) {
    super.addPointer(event);
    startTrackingPointer(event.pointer);
  }

  @override
  void didExitEvent(PointerExitEvent event) {
    stopTrackingPointer(event.pointer);
    super.didExitEvent(event);
  }

  @override
  void handleTapDown(TapDownDetails details) {
    resolve(GestureDisposition.accepted);
  }

  @override
  void handleTapUp(TapUpDetails details) {
    onTap?.call();
  }

  @override
  void handleTapCancel() {}

  @override
  String get debugDescription => 'tap';
}