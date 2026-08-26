import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:indies_tadka/core/constants/app_colors.dart';
import 'package:indies_tadka/core/constants/app_dimensions.dart';
import 'package:indies_tadka/core/constants/app_strings.dart';
import 'package:indies_tadka/core/router/app_router.dart';
import 'package:indies_tadka/shared/widgets/it_button.dart';
import 'package:indies_tadka/shared/widgets/it_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppDimensions.xl),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: AppColors.saffronFlame,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                ),
                child: const Icon(
                  Icons.local_fire_department_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: AppDimensions.lg),
              Text(
                AppStrings.loginTitle,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary(context),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: AppDimensions.sm),
              Text(
                AppStrings.loginSubtitle,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: AppColors.textSecondary(context),
                ),
              ),
              const SizedBox(height: AppDimensions.x3l),
              const ITTextField(
                label: AppStrings.email,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.mail_outline_rounded,
              ),
              const SizedBox(height: AppDimensions.md),
              const ITTextField(
                label: AppStrings.password,
                obscureText: true,
                prefixIcon: Icons.lock_outline_rounded,
              ),
              const SizedBox(height: AppDimensions.xl),
              ITButton(
                label: AppStrings.login,
                onPressed: () => context.go(AppRouter.feed),
              ),
              const SizedBox(height: AppDimensions.sm),
              Text(
                AppStrings.uiOnlyAuth,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSubtle(context),
                ),
              ),
              const SizedBox(height: AppDimensions.lg),
              Center(
                child: TextButton(
                  onPressed: () => context.go(AppRouter.signup),
                  child: Text(
                    AppStrings.noAccount,
                    style: const TextStyle(
                      color: AppColors.saffron,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
