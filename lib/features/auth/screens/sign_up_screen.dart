import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/utils/snack_bar.dart';
import 'package:chef_ai/features/auth/widgets/auth_text_field.dart';
import 'package:chef_ai/features/auth/widgets/labeled_field.dart';
import 'package:chef_ai/features/onboarding/widgets/primary_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  void _toggleConfirmPasswordVisibility() {
    setState(() {
      _obscureConfirmPassword = !_obscureConfirmPassword;
    });
  }

  void _onSignUpPressed() {
    // NOTE: no backend auth yet. Fields are validated locally only and
    // never logged. Wire a real auth service before release.
    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (fullName.length < 2) {
      AppSnackbar.error(context, context.trNoWatch('enter_name'));
      return;
    }
    if (!_isValidEmail(email)) {
      AppSnackbar.error(context, context.trNoWatch('enter_valid_email'));
      return;
    }
    if (password.length < 6) {
      AppSnackbar.error(context, context.trNoWatch('enter_password'));
      return;
    }
    if (password != confirmPassword) {
      AppSnackbar.error(context, context.trNoWatch('passwords_dont_match'));
      return;
    }

    // Demo build: accounts are not stored anywhere yet.
    AppSnackbar.info(context, context.trNoWatch('demo_auth_note'));
    context.go(AppRouter.main);
  }

  bool _isValidEmail(String value) {
    return RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$').hasMatch(value);
  }

  void _onLoginPressed() {
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.tr('create_account'),
          style: AppTextStyles.headingMedium,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.background,
              AppColors.surface,
              AppColors.background,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 24,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Spacer(flex: 1),
                          LabeledField(
                            label: context.tr('full_name'),
                            field: AuthTextField(
                              controller: _fullNameController,
                              hintText: context.tr('name_hint'),
                              prefixIcon: Icons.person_outline,
                              keyboardType: TextInputType.name,
                            ),
                          ),
                          const SizedBox(height: 16),
                          LabeledField(
                            label: context.tr('email'),
                            field: AuthTextField(
                              controller: _emailController,
                              hintText: context.tr('email_hint'),
                              prefixIcon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                            ),
                          ),
                          const SizedBox(height: 16),
                          LabeledField(
                            label: context.tr('password'),
                            field: AuthTextField(
                              controller: _passwordController,
                              hintText: context.tr('password_hint'),
                              prefixIcon: Icons.lock_outline,
                              obscureText: _obscurePassword,
                              suffixIcon: IconButton(
                                onPressed: _togglePasswordVisibility,
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: AppColors.textSecondary,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          LabeledField(
                            label: context.tr('confirm_password'),
                            field: AuthTextField(
                              controller: _confirmPasswordController,
                              hintText: context.tr('password_hint'),
                              prefixIcon: Icons.lock_outline,
                              obscureText: _obscureConfirmPassword,
                              suffixIcon: IconButton(
                                onPressed: _toggleConfirmPasswordVisibility,
                                icon: Icon(
                                  _obscureConfirmPassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: AppColors.textSecondary,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                          const Spacer(flex: 2),
                          PrimaryButton(
                            text: context.tr('create_account'),
                            onPressed: _onSignUpPressed,
                          ),
                          const Spacer(flex: 1),
                          _buildLoginText(context),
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

  Widget _buildLoginText(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            context.tr('have_account'),
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          GestureDetector(
            onTap: _onLoginPressed,
            child: Text(
              context.tr('login'),
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.foodAccent,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
