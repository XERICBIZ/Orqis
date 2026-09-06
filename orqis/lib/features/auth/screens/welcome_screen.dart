import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orqis/core/locale/app_strings.dart';
import 'package:orqis/core/theme/app_colors.dart';
import 'package:orqis/core/theme/app_typography.dart';
import 'package:orqis/features/auth/repositories/auth_repository.dart';
import 'package:orqis/features/auth/repositories/mock_auth_repository.dart';
import 'package:orqis/features/auth/widgets/orqis_emblem_squircle.dart';
import 'package:orqis/features/auth/widgets/google_sign_in_button.dart';
import 'package:orqis/features/auth/widgets/security_footer_widget.dart';

class WelcomeScreen extends StatefulWidget {
  final AuthRepository? authRepository;

  const WelcomeScreen({super.key, this.authRepository});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  late final AuthRepository _authRepository;
  bool _isLoadingGoogle = false;

  @override
  void initState() {
    super.initState();
    _authRepository = widget.authRepository ?? MockAuthRepository();
  }

  Future<void> _handleGoogleSignIn() async {
    setState(() => _isLoadingGoogle = true);
    final result = await _authRepository.signInWithGoogle();
    if (!mounted) return;
    setState(() => _isLoadingGoogle = false);

    result.fold(
      (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(failure.message),
            backgroundColor: AppColors.error,
          ),
        );
      },
      (user) {
        context.go('/');
      },
    );
  }

  void _showHelpDialog(BuildContext context) {
    final s = AppStrings.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(s.aboutOrqis),
        content: Text(s.aboutOrqisBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(s.gotIt),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          color: AppColors.onSurface,
          tooltip: 'Back',
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.go('/splash');
            }
          },
        ),
        title: Text(
          'ORQIS',
          style: AppTypography.titleLarge.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: 2.0,
            color: AppColors.onSurface,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            color: AppColors.onSurface,
            tooltip: 'Help',
            onPressed: () => _showHelpDialog(context),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),

                      // Squircle Emblem with Status Dot
                      const OrqisEmblemSquircle(
                        size: 110,
                        showStatusDot: true,
                      ),

                      const SizedBox(height: 24),

                      // Welcome Title
                      Builder(builder: (context) {
                        final s = AppStrings.of(context);
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              s.welcomeTitle,
                              textAlign: TextAlign.center,
                              style: AppTypography.headlineLarge.copyWith(
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                color: AppColors.onSurface,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 32),
                            SizedBox(
                              height: 54,
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: () => context.push('/signup'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.primaryContainer,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                  elevation: 0,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(s.createAccount, style: AppTypography.labelLarge.copyWith(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.arrow_forward_rounded, size: 18, color: Colors.white),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            SizedBox(
                              height: 54,
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () => context.push('/login'),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: AppColors.surface,
                                  side: const BorderSide(color: Color(0xFFDDE3E8), width: 1.2),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                ),
                                child: Text(s.signIn, style: AppTypography.labelLarge.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w600, fontSize: 16)),
                              ),
                            ),
                            const SizedBox(height: 24),
                            Row(
                              children: [
                                const Expanded(child: Divider(color: Color(0xFFE2E8F0), thickness: 1)),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 14.0),
                                  child: Text(s.orContinueWith, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 1.2, color: Color(0xFF8E9196))),
                                ),
                                const Expanded(child: Divider(color: Color(0xFFE2E8F0), thickness: 1)),
                              ],
                            ),
                            const SizedBox(height: 24),
                            GoogleSignInButton(isLoading: _isLoadingGoogle, onPressed: _handleGoogleSignIn),
                          ],
                        );
                      }),

                      const Spacer(),

                      // Footer
                      const SecurityFooterWidget(
                        showSystemStatus: false,
                        showTerms: true,
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
