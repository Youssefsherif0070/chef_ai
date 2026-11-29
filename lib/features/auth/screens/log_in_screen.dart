import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/utils/snack_bar.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/features/auth/widgets/auth_text_field.dart';
import 'package:chef_ai/features/auth/widgets/labeled_field.dart';
import 'package:chef_ai/features/auth/widgets/or_divider.dart';
import 'package:chef_ai/features/onboarding/widgets/primary_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  void _onLoginPressed() {
    // NOTE: no backend auth yet. Credentials are validated locally only
    // and never logged. Wire a real auth service before release.
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (!_isValidEmail(email)) {
      AppSnackbar.error(context, context.trNoWatch('enter_valid_email'));
      return;
    }
    if (password.length < 6) {
      AppSnackbar.error(context, context.trNoWatch('enter_password'));
      return;
    }

    // Demo build: there is no backend yet, a valid form opens the app.
    context.go(AppRouter.main);
  }

  bool _isValidEmail(String value) {
    return RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$').hasMatch(value);
  }

  void _onGuestPressed() {
    context.go(AppRouter.main);
  }

  void _onSignUpPressed() {
    context.push(AppRouter.signUp);
  }

  void _onForgotPasswordPressed() {
    // No auth backend yet; nothing to reset against.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Spacer(flex: 1),
                          _buildHeader(context),
                          const Spacer(flex: 2),
                          _buildEmailField(context),
                          const SizedBox(height: 16),
                          _buildPasswordField(context),
                          const SizedBox(height: 12),
                          _buildForgotPassword(context),
                          const Spacer(flex: 2),
                          PrimaryButton(
                            text: context.tr('login'),
                            onPressed: _onLoginPressed,
                          ),
                          const SizedBox(height: 20),
                          const OrDivider(),
                          const SizedBox(height: 20),
                          _buildGuestButton(context),
                          const Spacer(flex: 2),
                          _buildSignUpText(context),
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50),
      child: Column(
        children: [
          Image.asset(
            'assets/icons/mini_logo_sing_in.png',
            width: 58,
            height: 58,
          ),
          const SizedBox(height: 16),
          Text(
            context.tr('welcome_back'),
            style: AppTextStyles.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            context.tr('login_subtitle'),
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmailField(BuildContext context) {
    return LabeledField(
      label: context.tr('email'),
      field: AuthTextField(
        controller: _emailController,
        hintText: context.tr('email_hint'),
        prefixIcon: Icons.email_outlined,
        keyboardType: TextInputType.emailAddress,
      ),
    );
  }

  Widget _buildPasswordField(BuildContext context) {
    return LabeledField(
      label: context.tr('password'),
      field: AuthTextField(
        controller: _passwordController,
        hintText: context.tr('password_hint'),
        prefixIcon: Icons.lock_outline,
        obscureText: _obscurePassword,
        suffixIcon: IconButton(
          onPressed: _togglePasswordVisibility,
          icon: Icon(
            _obscurePassword ? Icons.visibility_off : Icons.visibility,
            color: AppColors.textSecondary,
            size: 20,
          ),
        ),
      ),
    );
  }

  Widget _buildForgotPassword(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: TextButton(
        onPressed: _onForgotPasswordPressed,
        child: Text(
          context.tr('forgot_password'),
          style: AppTextStyles.bodySmall.copyWith(
            color: context.colors.foodAccent,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildGuestButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: _onGuestPressed,
        child: Text(
          context.tr('continue_as_guest'),
          style: AppTextStyles.labelBold.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildSignUpText(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            context.tr('no_account'),
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          GestureDetector(
            onTap: _onSignUpPressed,
            child: Text(
              context.tr('sign_up'),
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
