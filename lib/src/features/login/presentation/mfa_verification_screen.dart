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
  // Local state for the code input and loading status
  final _codeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Design Constants (Matching LoginScreen)
  static const _backgroundColor = Color(0xFFF6F5F1);
  static const _foregroundColor = Color(0xFF1E1311);
  static const _mutedColor = Color(0xFF696160);
  static const _borderColor = Color(0xFFDAD7D0);
  static const _inputFillColor = Color(0xFFFCFCF9);

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _handleVerify() async {
    if (_codeController.text.length != 6) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await ref
          .read(loginControllerProvider.notifier)
          .verifyMfaChallenge(
            widget.sessionToken,
            _codeController.text.trim(),
            widget.rememberMe,
          );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen to controller for success/error
    ref.listen(loginControllerProvider, (previous, next) {
      if (next.hasError) {
        final message = next.error.toString();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message), backgroundColor: Colors.red),
        );
      } else if (next.value is LoginSuccess) {
        context.go('/');
      }
    });

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _foregroundColor),
          onPressed: () => context.go('/login'),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Icon or Illustration could go here
                  Text(
                    'Authentication Required',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: _foregroundColor,
                      height: 1.1,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Please enter the 6-digit code sent to your authenticator app to continue.',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: _mutedColor,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),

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
                            final isFocused = index == code.length;

                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4.0,
                                ),
                                child: AspectRatio(
                                  aspectRatio: 0.75, // Taller than wide
                                  child: Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: _inputFillColor,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: isFocused || isFilled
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
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 48),

                  // Verify Button
                  SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleVerify,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _foregroundColor,
                        foregroundColor: _backgroundColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        disabledBackgroundColor: _foregroundColor.withOpacity(
                          0.7,
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  _backgroundColor,
                                ),
                              ),
                            )
                          : Text(
                              'Verify Identity',
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Helper Link?
                  TextButton(
                    onPressed: () {
                      // Handle "Lost your device?" or similar
                    },
                    child: Text(
                      'Lost your device?',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: _mutedColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
