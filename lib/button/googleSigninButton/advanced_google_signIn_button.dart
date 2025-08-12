import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AdvancedGoogleSignInButton extends StatefulWidget {
  final Function(UserCredential)? onSuccess;
  final Function(String)? onError;
  final Function()? onCancel;
  final String buttonText;
  final double buttonHeight;
  final double? buttonWidth;
  final double logoSize;
  final Color buttonColor;
  final Color textColor;
  final BorderRadius? borderRadius;
  final bool showLoadingIndicator;

  const AdvancedGoogleSignInButton({
    super.key,
    this.onSuccess,
    this.onError,
    this.onCancel,
    this.buttonText = 'Continue with Google',
    this.buttonHeight = 50,
    this.buttonWidth,
    this.logoSize = 24,
    this.buttonColor = Colors.white,
    this.textColor = Colors.black,
    this.borderRadius,
    this.showLoadingIndicator = true,
  });

  @override
  State<AdvancedGoogleSignInButton> createState() =>
      _AdvancedGoogleSignInButtonState();
}

class _AdvancedGoogleSignInButtonState extends State<AdvancedGoogleSignInButton> {
  bool _isLoading = false;

  Future<void> _signInWithGoogle() async {
    setState(() => _isLoading = true);

    try {
      // Begin interactive sign-in process
      final GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: [
          'email',
          'https://www.googleapis.com/auth/userinfo.profile',
        ],
        clientId: '', // Only needed for server applications, leave empty for mobile apps
      );

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        if (widget.onCancel != null) {
          widget.onCancel!();
        }
        return;
      }

      // Authenticate with Google
      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      // Create credentials for Firebase
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with credentials
      final UserCredential userCredential =
      await FirebaseAuth.instance.signInWithCredential(credential);

      // Additional user info
      final user = userCredential.user;
      if (user != null) {
        debugPrint('User signed in: ${user.uid}');
        debugPrint('Email: ${user.email}');
        debugPrint('Display Name: ${user.displayName}');
        debugPrint('Photo URL: ${user.photoURL}');
      }

      if (widget.onSuccess != null) {
        widget.onSuccess!(userCredential);
      }
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase Auth Error: ${e.code} - ${e.message}');
      if (widget.onError != null) {
        widget.onError!('Firebase Auth Error: ${e.message}');
      }
      _showErrorSnackbar('Firebase Auth Error: ${e.message}');
    } catch (e) {
      debugPrint('Error signing in with Google: $e');
      if (widget.onError != null) {
        widget.onError!(e.toString());
      }
      _showErrorSnackbar('Error signing in with Google: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.buttonWidth,
      height: widget.buttonHeight,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: widget.buttonColor,
          foregroundColor: widget.textColor,
          shape: RoundedRectangleBorder(
            borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
            side: BorderSide(color: Colors.grey.shade300),
          ),
          elevation: 0,
        ),
        onPressed: _isLoading ? null : _signInWithGoogle,
        child: _isLoading && widget.showLoadingIndicator
            ? const SizedBox(
          height: 24,
          width: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
        )
            : Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'images/google_logo.png',
              height: widget.logoSize,
              width: widget.logoSize,
            ),
            const SizedBox(width: 12),
            Text(
              widget.buttonText,
              style: TextStyle(
                color: widget.textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}