
import 'package:evently_c21_online/core/service/toast_app.dart';
import 'package:evently_c21_online/modules/auth/services/auth_service.dart';
import 'package:evently_c21_online/modules/layout/screens/layout_screen.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;

  Future<void> createAccount({
    required BuildContext context,
    required String name,
    required String email,
    required String password,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      await AuthService.createAccount(
        name: name,
        email: email,
        password: password,
      );

      if (context.mounted) {
        Toast.show(
          context: context,
          title: "Pls, check Your Email",
        );
      }
    } catch (e) {
      if (context.mounted) {
        Toast.show(
          context: context,
          title: e.toString(),
          type: ToastType.error,
        );
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      final user = await AuthService.login(
        email: email,
        password: password,
      );

      if (!context.mounted) return;

      if (user?.emailVerified ?? false) {
        Toast.show(
          context: context,
          title: "Welcome Back, ${user!.displayName}",
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => LayoutScreen(),
          ),
        );
      } else {
        Toast.show(
          context: context,
          title: "Pls, check Your Email",
        );
      }
    } catch (e) {
      if (context.mounted) {
        Toast.show(
          context: context,
          title: e.toString(),
          type: ToastType.error,
        );
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> resetPassword({
    required BuildContext context,
    required String email,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      await AuthService.resetPassword(email: email);

      if (context.mounted) {
        Toast.show(
          context: context,
          title: "Pls, check Your Email",
        );
      }
    } catch (e) {
      if (context.mounted) {
        Toast.show(
          context: context,
          title: e.toString(),
          type: ToastType.error,
        );
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loginWithGoogle(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    try {
      final user = await AuthService().signInWithGoogle();

      if (!context.mounted) return;

      if (user != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => LayoutScreen(),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        Toast.show(
          context: context,
          title: e.toString(),
          type: ToastType.error,
        );
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
