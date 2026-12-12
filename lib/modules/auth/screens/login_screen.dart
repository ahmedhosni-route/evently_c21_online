import 'package:evently_c21_online/l10n/app_localizations.dart';
import 'package:evently_c21_online/modules/auth/provider/auth_provider.dart';
import 'package:evently_c21_online/modules/auth/screens/register_screen.dart';
import 'package:evently_c21_online/modules/auth/screens/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool obscure = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = AppLocalizations.of(context)!;

    return ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.r),
              child: Consumer<AuthProvider>(
                builder: (context, provider, child) {
                  return Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Image.asset(
                            "assets/logo/logo.png",
                            width: 142.w,
                            color: theme.primaryColor,
                          ),
                        ),
                        SizedBox(height: 48.h),
                        Text(
                          locale.loginTitle,
                          style: theme.textTheme.titleMedium!.copyWith(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        TextFormField(
                          controller: emailController,
                          style: theme.textTheme.bodyMedium,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return locale.emailRequired;
                            } else if (!RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                            ).hasMatch(value.trim())) {
                              return locale.emailInvalid;
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: locale.emailHint,
                            prefixIcon: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Image.asset(
                                "assets/icons/email_icn.png",
                                width: 24.w,
                                height: 24.h,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        TextFormField(
                          controller: passwordController,
                          obscureText: obscure,
                          style: theme.textTheme.bodyMedium,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return locale.passwordRequired;
                            } else if (value.length < 6) {
                              return locale.passwordMinLength;
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: locale.passwordHint,
                            prefixIcon: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Image.asset(
                                "assets/icons/password_icn.png",
                                width: 24.w,
                                height: 24.h,
                              ),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () =>
                                  setState(() => obscure = !obscure),
                              icon: Icon(
                                obscure
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: const Color(0xffB9B9B9),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context) {
                                  return ResetPassword(provider: provider);
                                },
                              ));
                            },
                            child: Text(
                              locale.forgetPassword,
                              style: theme.textTheme.titleMedium!.copyWith(
                                fontSize: 14.sp,
                                decoration: TextDecoration.underline,
                                decorationColor:
                                theme.textTheme.titleMedium!.color,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 32.h),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: provider.isLoading
                                ? null
                                : () {
                              if (formKey.currentState!.validate()) {
                                provider.login(
                                    context: context,
                                    email: emailController.text,
                                    password: passwordController.text);
                              }
                            },
                            child: provider.isLoading
                                ? const CircularProgressIndicator()
                                : Text(locale.login),
                          ),
                        ),
                        SizedBox(height: 24.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              locale.dontHaveAccount,
                              style: theme.textTheme.bodyMedium,
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => RegisterScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                locale.signup,
                                style: theme.textTheme.titleMedium!.copyWith(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                  decorationColor:
                                  theme.textTheme.titleMedium!.color,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        Center(
                          child: Text(
                            locale.or,
                            style: theme.textTheme.bodyMedium!
                                .copyWith(fontSize: 14.sp),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        InkWell(
                          borderRadius: BorderRadius.circular(16.r),
                          onTap: provider.isLoading
                              ? null
                              : () => provider.loginWithGoogle(context),
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            decoration: BoxDecoration(
                              color: theme.inputDecorationTheme.fillColor,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(color: theme.dividerColor),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/icons/google_icn.png",
                                  width: 24.w,
                                  height: 24.h,
                                ),
                                SizedBox(width: 12.w),
                                Text(
                                  locale.loginWithGoogle,
                                  style: theme.textTheme.titleLarge!
                                      .copyWith(fontSize: 16.sp),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}