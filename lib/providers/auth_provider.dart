import 'package:flutter_riverpod/flutter_riverpod.dart';

// Since Firebase isn't configured with google-services.json yet,
// we use a simple StateNotifier to mock authentication state so the UI can be built and tested.
class AuthNotifier extends Notifier<bool> {
  @override
  bool build() {
    return false; // false = not logged in
  }

  void login() {
    state = true;
  }

  void logout() {
    state = false;
  }
}

final authProvider = NotifierProvider<AuthNotifier, bool>(() {
  return AuthNotifier();
});
