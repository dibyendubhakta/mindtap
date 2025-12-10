import 'package:flutter/cupertino.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthDataSources {
  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  static bool _isInitialized = false;

  GoogleAuthDataSources() {
    _initialize();
  }

  void _initialize() async {
    await _googleSignIn.initialize(serverClientId: "com.example.mindtap");
    _isInitialized = true;
  }

  Future<void> signIn() async {
    if (!_isInitialized) {
      _initialize();
    }
    try {
      final authRes = await _googleSignIn.authenticate(scopeHint: ['drive']);
      print("Auth result >> $authRes");
    } catch (e) {
      debugPrint("GoogleSignIn error >> $e");
    }
  }
}
