import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_controller.dart';
import '../domain/models/login_result.dart'; // Needed for LoginResult types

class MfaVerificationScreen extends ConsumerStatefulWidget {
  final String sessionToken;
  final bool rememberMe;

  const MfaVerificationScreen({
    super.key,
    required this.sessionToken,
    required this.rememberMe,
  });

  @override
  ConsumerState<MfaVerificationScreen> createState() =>
      _MfaVerificationScreenState();
}

class _MfaVerificationScreenState extends ConsumerState<MfaVerificationScreen> {
  final _codeController = TextEditingController();
  // Toggle for backup code mode
  bool _isBackupCodeMode = false;

  // Colors (Matching LoginScreen)
  static const _backgroundColor = Color(0xFFF6F5F1); // Warm off-white
  static const _foregroundColor = Color(0xFF1E1311); // Dark brown/black
  static const _mutedColor = Color(0xFF696160);
  static const _borderColor = Color(0xFFDAD7D0);
  static const _inputFillColor = Color(0xFFFCFCF9);

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _handleVerify() {
    final code = _codeController.text.trim();
    if (code.isEmpty) return;

    if (_isBackupCodeMode) {
      ref
          .read(loginControllerProvider.notifier)
          .consumeBackupCode(widget.sessionToken, code, widget.rememberMe);
    } else {
      if (code.length != 6) return;
      ref
          .read(loginControllerProvider.notifier)
          .verifyMfaChallenge(widget.sessionToken, code, widget.rememberMe);
    }
  }

  void _toggleBackupCodeMode() {
    setState(() {
      _isBackupCodeMode = !_isBackupCodeMode;
      _codeController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginControllerProvider);
    // Determine loading state based on mode
    final isLoading = _isBackupCodeMode
        ? loginState.isLoadingMethod(LoginMethod.backupCode)
        : loginState.isLoadingMethod(LoginMethod.mfa);

    final hasError = loginState.hasError;
    final errorMessage = hasError ? loginState.error.toString() : null;

    // Listen for success to navigate (handled by LoginScreen listener usually,
    // but we can also handle it here if needed.
    // Actually, LoginScreen listener navigates to Home, but we are pushed on top.
    // So we might need to rely on the LoginScreen listener which will verify the login status)

    // Check if we are still authenticated or if we need to pop.
    // The LoginScreen listener handles navigation to home on success.
    // But since we are pushed, we might need to handle success here to avoid stale screen.
    ref.listen(loginControllerProvider, (previous, next) {
      if (next.value is LoginSuccess) {
        // Navigation is handled by router based on auth state changes usually
        // But LoginScreen has specific listener.
        // If successful, this screen will be replaced by home screen via router redirect
        // or we can manually pop.
        // Let's assume the AppRouter or LoginScreen handles the main navigation.
      }
    });

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Back Button
            Positioned(
              top: 16,
              left: 16,
              child: IconButton(
                onPressed: () => context.go('/login'),
                icon: const Icon(Icons.arrow_back),
                color: _foregroundColor,
                tooltip: 'Back to Login',
              ),
            ),

            // Main Content
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Header Icon
                      Container(
                        alignment: Alignment.center,
                        child: Container(
                          height: 64,
                          width: 64,
                          decoration: BoxDecoration(
                            color: _foregroundColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _isBackupCodeMode ? Icons.key : Icons.lock_outline,
                            size: 32,
                            color: _backgroundColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Title
                      Text(
                        _isBackupCodeMode
                            ? 'Backup Code'
                            : 'Two-Factor Authentication',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                          color: _foregroundColor,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 16),

                      Text(
                        _isBackupCodeMode
                            ? 'Enter one of your 8-character backup codes to log in.'
                            : 'Enter the 6-digit code from your authenticator app.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: _mutedColor,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 48),

                      // Input Area
                      if (_isBackupCodeMode)
                        // Backup Code Input (Text Field)
                        TextFormField(
                          controller: _codeController,
                          autofocus: true,
                          style: GoogleFonts.inter(color: _foregroundColor),
                          decoration: InputDecoration(
                            hintText: 'Enter backup code',
                            hintStyle: GoogleFonts.inter(color: _mutedColor),
                            filled: true,
                            fillColor: _inputFillColor,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: _borderColor),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: _borderColor),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: _foregroundColor,
                              ),
                            ),
                          ),
                          onFieldSubmitted: (_) => _handleVerify(),
                        )
                      else
                        // Code Input - Individual Digits Style
                        Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Visible Boxes
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(6, (index) {
                                  final code = _codeController.text;
                                  final isFilled = index < code.length;
                                  final char = isFilled ? code[index] : '';
                                  // Highlight current focused box
                                  final isFocused = index == code.length;

                                  return Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      child: AspectRatio(
                                        aspectRatio: 0.8, // Taller than wide
                                        child: Container(
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: _inputFillColor,
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            border: Border.all(
                                              color: isFocused
                                                  ? _foregroundColor
                                                  : _borderColor,
                                              width: isFocused ? 2 : 1,
                                            ),
                                          ),
                                          child: Text(
                                            char,
                                            style: GoogleFonts.inter(
                                              fontSize: 24,
                                              fontWeight: FontWeight.w600,
                                              color: _foregroundColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              // Hidden Input Field covering the area to capture focus
                              Opacity(
                                opacity: 0, // Fully transparent
                                child: TextFormField(
                                  controller: _codeController,
                                  keyboardType: TextInputType.number,
                                  maxLength: 6,
                                  autofocus: true,
                                  style: GoogleFonts.inter(
                                    color: _foregroundColor,
                                  ),
                                  decoration: const InputDecoration(
                                    counterText: "",
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      // Rebuild to update visible boxes
                                    });
                                    if (value.length == 6) {
                                      _handleVerify();
                                    }
                                  },
                                  onFieldSubmitted: (_) => _handleVerify(),
                                ),
                              ),
                            ],
                          ),
                        ),

                      const SizedBox(height: 32),

                      // Verify Button
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : _handleVerify,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _foregroundColor,
                            foregroundColor: _backgroundColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: isLoading
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: _backgroundColor,
                                  ),
                                )
                              : Text(
                                  'Verify',
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                        ),
                      ),

                      if (hasError) ...[
                        const SizedBox(height: 24),
                        Text(
                          errorMessage ?? 'Verification failed',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: Colors.red,
                            fontSize: 14,
                          ),
                        ),
                      ],

                      const SizedBox(height: 24),

                      // Toggle Mode Link
                      Center(
                        child: TextButton(
                          onPressed: _toggleBackupCodeMode,
                          style: TextButton.styleFrom(
                            foregroundColor: _mutedColor,
                          ),
                          child: Text(
                            _isBackupCodeMode
                                ? 'Use Authenticator App'
                                : 'Lost your device? Use backup code',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: _mutedColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
