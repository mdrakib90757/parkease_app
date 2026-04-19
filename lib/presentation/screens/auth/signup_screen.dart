import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkease_app/presentation/widgets/custom_text_filed.dart';
import 'package:parkease_app/presentation/widgets/primary_button.dart';
import 'package:parkease_app/presentation/widgets/social_login_button.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common_widgets.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('শর্তাবলী মেনে নিন', style: GoogleFonts.nunito()),
          backgroundColor: AppTheme.error,
        ),
      );
      return;
    }
    final auth = context.read<AuthProvider>();
    final success = await auth.signUp(
      _nameController.text,
      _emailController.text,
      _phoneController.text,
      _passwordController.text,
    );
    if (success && mounted) {
      Navigator.pushNamed(context, AppConstants.routeOtp);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Logo
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryLight,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Center(
                          child: Text('🚗', style: TextStyle(fontSize: 26)),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'ParkEase',
                        style: GoogleFonts.nunito(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                Text(
                  'অ্যাকাউন্ট তৈরি করুন',
                  style: GoogleFonts.notoSansBengali(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.darkNavy,
                  ),
                ),

                Text(
                  'Sign Up',
                  style: GoogleFonts.nunito(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkNavy,
                  ),
                ),
                const SizedBox(height: 4),

                Text(
                  'Join the ParkEase community today',
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    color: AppTheme.greyText,
                  ),
                ),
                const SizedBox(height: 32),

                // Full Name
                _label('Full Name / নাম'),
                const SizedBox(height: 8),
                AppTextField(
                  hint: 'Enter your name',
                  controller: _nameController,
                  prefixIcon: const Icon(
                    Icons.person_outline,
                    color: AppTheme.greyText,
                    size: 20,
                  ),
                  validator: (v) => v!.isEmpty ? 'নাম দিন' : null,
                ),
                const SizedBox(height: 16),

                // Email
                _label('Email / ইমেল'),
                const SizedBox(height: 8),
                AppTextField(
                  hint: 'example@mail.com',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: AppTheme.greyText,
                    size: 20,
                  ),
                  validator: (v) => v!.isEmpty ? 'ইমেল দিন' : null,
                ),
                const SizedBox(height: 16),

                // Phone
                _label('Phone Number / ফোন নম্বর'),
                const SizedBox(height: 8),
                AppTextField(
                  hint: '+880 1XXX-XXXXXX',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  prefixIcon: const Icon(
                    Icons.phone_outlined,
                    color: AppTheme.greyText,
                    size: 20,
                  ),
                  validator: (v) => v!.isEmpty ? 'ফোন নম্বর দিন' : null,
                ),
                const SizedBox(height: 16),

                // Password
                _label('Password / পাসওয়ার্ড'),
                const SizedBox(height: 8),
                AppTextField(
                  hint: '••••••••',
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                    color: AppTheme.greyText,
                    size: 20,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                    child: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppTheme.greyText,
                      size: 20,
                    ),
                  ),
                  validator: (v) => v!.length < 6 ? 'কমপক্ষে ৬ অক্ষর' : null,
                ),
                const SizedBox(height: 16),

                // Terms
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: _agreedToTerms,
                      onChanged: (v) =>
                          setState(() => _agreedToTerms = v ?? false),
                      activeColor: AppTheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            setState(() => _agreedToTerms = !_agreedToTerms),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text:
                                      'আমি শর্তাবলী এবং গোপনীয়তা নীতির সাথে একমত।\n',
                                  style: GoogleFonts.notoSansBengali(
                                    fontSize: 12,
                                    color: AppTheme.darkText,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      'I agree to the Terms of Service and Privacy Policy.',
                                  style: GoogleFonts.nunito(
                                    fontSize: 12,
                                    color: AppTheme.greyText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                PrimaryButton(
                  text: 'সাইন আপ করুন / Sign Up',
                  isLoading: auth.status == AuthStatus.loading,
                  onTap: _signUp,
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'OR CONTINUE WITH',
                        style: GoogleFonts.nunito(
                          fontSize: 11,
                          color: AppTheme.greyText,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    SocialButton(
                      label: 'Google',
                      icon: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: const Center(
                          child: Text(
                            'G',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w800,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    SocialButton(
                      label: 'Facebook',
                      icon: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1877F2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Center(
                          child: Text(
                            'f',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                Center(
                  child: GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(
                      context,
                      AppConstants.routeLogin,
                    ),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'অ্যাকাউন্ট আছে? ',
                            style: GoogleFonts.notoSansBengali(
                              fontSize: 14,
                              color: AppTheme.greyText,
                            ),
                          ),
                          TextSpan(
                            text: 'লগইন করুন',
                            style: GoogleFonts.nunito(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Center(
                  child: Text(
                    'Already have an account? Login',
                    style: GoogleFonts.nunito(
                      fontSize: 12,
                      color: AppTheme.greyText,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: GoogleFonts.nunito(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppTheme.darkText,
      ),
    );
  }
}
