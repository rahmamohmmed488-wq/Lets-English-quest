import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/utils/validators.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    ref.listen(authStateProvider, (previous, next) {
      next.whenData((user) {
        if (user != null) {
          context.go('/dashboard');
        }
      });
    });

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  "Welcome Back! 👋",
                  style: GoogleFonts.poppins(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D3436),
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  "Login to continue your English learning journey",
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    color: const Color(0xFF636E72),
                  ),
                ),
                SizedBox(height: 40.h),

                // Email Field
                CustomTextField(
                  label: "Email Address",
                  hintText: "Enter your email",
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: validateEmail,
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
                SizedBox(height: 20.h),

                // Password Field
                CustomTextField(
                  label: "Password",
                  hintText: "Enter your password",
                  controller: _passwordController,
                  obscureText: true,
                  validator: validatePassword,
                  prefixIcon: const Icon(Icons.lock_outlined),
                ),
                SizedBox(height: 12.h),

                // Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () => context.push('/forgot-password'),
                    child: Text(
                      "Forgot Password?",
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF6C5CE7),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 32.h),

                // Error Message
                if (authState.isError)
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF7675).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: const Color(0xFFFF7675),
                      ),
                    ),
                    child: Text(
                      authState.message ?? "An error occurred",
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        color: const Color(0xFFFF7675),
                      ),
                    ),
                  ),
                SizedBox(height: authState.isError ? 16.h : 0),

                // Login Button
                CustomButton(
                  label: "Login",
                  isLoading: authState.isLoading,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ref.read(authProvider.notifier).login(
                        _emailController.text,
                        _passwordController.text,
                      );
                    }
                  },
                ),
                SizedBox(height: 20.h),

                // Sign Up Link
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: GoogleFonts.poppins(
                        fontSize: 14.sp,
                        color: const Color(0xFF636E72),
                      ),
                      children: [
                        TextSpan(
                          text: "Sign Up",
                          style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF6C5CE7),
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => context.push('/signup'),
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
