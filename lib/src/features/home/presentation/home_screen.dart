import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/auth/data/repositories/auth_repository.dart';
import '../../../core/network/health/health_check_provider.dart';
import 'mfa_setup_dialog.dart';
import 'mfa_disable_dialog.dart';
import 'change_password_dialog.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  // Design Colors
  static const _backgroundColor = Color(0xFFF6F5F1);
  static const _foregroundColor = Color(0xFF1E1311);
  static const _mutedColor = Color(0xFF696160);
  static const _borderColor = Color(0xFFDAD7D0);
  static const _cardColor = Color(0xFFFCFCF9);
  static const _successColor = Color(0xFF22C55E); // Green-500
  static const _secondaryColor = Color(0xFFEDEBE5);

  bool _mfaEnabled = false; // Mock state for now
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final health = ref.watch(healthCheckProvider);
    final user = ref.watch(authRepositoryProvider).currentUser;

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 32),

              // Success Icon Circle
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: _foregroundColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  FontAwesomeIcons.circleCheck,
                  size: 40,
                  color: _foregroundColor,
                ),
              ),
              const SizedBox(height: 32),

              // Welcome Header
              Text(
                'Welcome back${user != null ? ', ${user.name}' : ''}',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: _foregroundColor,
                  height: 1.1,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'You have successfully signed in to your account.',
                style: GoogleFonts.inter(fontSize: 16, color: _mutedColor),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Account Info Card
              _buildCard(
                child: Column(
                  children: [
                    _buildInfoRow(
                      label: 'Login Status',
                      value: 'Authenticated',
                      indicatorColor: _successColor,
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow(
                      label: 'Backend Service',
                      value: health == HealthStatus.healthy
                          ? 'Online'
                          : 'Offline',
                      indicatorColor: health == HealthStatus.healthy
                          ? _successColor
                          : _mutedColor,
                    ),
                    if (user != null) ...[
                      const SizedBox(height: 16),
                      _buildInfoRow(label: 'Email', valueText: user.email),
                    ],
                    const SizedBox(height: 16),
                    _buildInfoRow(label: 'Session', valueText: 'Active'),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // MFA Security Card
              _buildCard(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: _foregroundColor.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            FontAwesomeIcons.shieldHalved,
                            size: 20,
                            color: _foregroundColor,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Two-Factor Authentication',
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  color: _foregroundColor,
                                ),
                              ),
                              Text(
                                'Add an extra layer of security',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: _mutedColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(color: _borderColor, height: 1),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(
                          Icons.smartphone,
                          size: 16,
                          color: _mutedColor,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Authenticator App',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: _foregroundColor,
                                ),
                              ),
                              Text(
                                _mfaEnabled
                                    ? 'Enabled - verification required'
                                    : 'Use an app like Google Authenticator',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: _mutedColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: _mfaEnabled,
                          onChanged: (val) {
                            if (val) {
                              showDialog(
                                barrierDismissible: false,
                                context: context,
                                builder: (context) => MfaSetupDialog(
                                  onComplete: () {
                                    setState(() => _mfaEnabled = true);
                                  },
                                ),
                              );
                            } else {
                              showDialog(
                                barrierDismissible: false,
                                context: context,
                                builder: (context) => MfaDisableDialog(
                                  onDisable: () {
                                    setState(() => _mfaEnabled = false);
                                  },
                                ),
                              );
                            }
                          },
                          activeColor: _foregroundColor,
                        ),
                      ],
                    ),
                    if (_mfaEnabled) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _foregroundColor.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              FontAwesomeIcons.shieldHalved,
                              size: 14,
                              color: _successColor,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Your account is protected with two-factor authentication',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: _mutedColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Change Password Card
              _buildCard(
                child: Row(
                  children: [
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: _foregroundColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.vpn_key,
                        size: 20,
                        color: _foregroundColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Change Password',
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              color: _foregroundColor,
                            ),
                          ),
                          Text(
                            'Update your account password',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: _mutedColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        showDialog(
                          barrierDismissible: false,
                          context: context,
                          builder: (context) => const ChangePasswordDialog(),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: _borderColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        foregroundColor: _foregroundColor,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                      child: Text(
                        'Change',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Sign Out Button
              SizedBox(
                height: 48,
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _isLoading
                      ? null
                      : () async {
                          setState(() => _isLoading = true);
                          await ref.read(authRepositoryProvider).logout();
                          if (context.mounted) {
                            context.go('/login');
                          }
                        },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: _borderColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    foregroundColor: _foregroundColor,
                    backgroundColor: Colors.transparent,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.logout, size: 16),
                            const SizedBox(width: 8),
                            Text(
                              'Sign out',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 32),

              // Disclaimer
              Text(
                'This is a demo page. In a real application, you would see your dashboard content here.',
                style: GoogleFonts.inter(fontSize: 12, color: _mutedColor),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _cardColor,
        border: Border.all(color: _borderColor),
        borderRadius: BorderRadius.circular(
          12,
        ), // Matches rounded-lg usually 0.5rem (8px) or larger
      ),
      child: child,
    );
  }

  Widget _buildInfoRow({
    required String label,
    String? value,
    String? valueText,
    Color? indicatorColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 14, color: _mutedColor)),
        if (valueText != null)
          Text(
            valueText,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: _foregroundColor,
            ),
          )
        else if (value != null)
          Row(
            children: [
              if (indicatorColor != null) ...[
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: indicatorColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Text(
                value,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: _foregroundColor,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
