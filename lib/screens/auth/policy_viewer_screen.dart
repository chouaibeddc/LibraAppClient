// lib/screens/auth/policy_viewer_screen.dart
//
// ─────────────────────────────────────────────────────────────────────────────
//  LIBRA — Policy Viewer Screen
//  Displays Terms of Use or Privacy Policy in a readable scrollable view.
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../config/policies.dart';

class PolicyViewerScreen extends StatelessWidget {
  final bool isPrivacyPolicy;

  const PolicyViewerScreen({super.key, required this.isPrivacyPolicy});

  @override
  Widget build(BuildContext context) {
    final title =
        isPrivacyPolicy ? 'Privacy Policy' : 'Terms of Use';
    final content =
        isPrivacyPolicy ? AppPolicies.privacyPolicy : AppPolicies.termsOfUse;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(title, style: AppTextStyles.displaySmall),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              size: 20, color: AppColors.dark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isPrivacyPolicy
                          ? Icons.security_rounded
                          : Icons.gavel_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTextStyles.labelLarge.copyWith(
                            color: AppColors.dark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Libra Fast Rent Ecosystem · Jan 2025',
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Policy text
            SelectableText(
              content,
              style: AppTextStyles.bodyMedium.copyWith(
                fontFamily: 'DM Sans',
                height: 1.75,
                color: AppColors.darkMedium,
                fontSize: 13.5,
              ),
            ),

            const SizedBox(height: 32),

            // Accept & close button
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Understood, go back'),
            ),
          ],
        ),
      ),
    );
  }
}
