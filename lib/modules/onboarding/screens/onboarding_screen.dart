import 'package:evently_c21_online/l10n/app_localizations.dart';
import 'package:evently_c21_online/modules/auth/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class _OnboardingData {
  final String image;
  final String title;
  final String description;

  const _OnboardingData({
    required this.image,
    required this.title,
    required this.description,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  static const int _pagesCount = 3;

  bool get _isLast => _currentPage == _pagesCount - 1;

  List<_OnboardingData> _getPages(AppLocalizations locale) => [
    _OnboardingData(
      image: 'assets/images/onboarding_1.png',
      title: locale.onboardingTitle1,
      description: locale.onboardingDesc1,
    ),
    _OnboardingData(
      image: 'assets/images/onboarding_2.png',
      title: locale.onboardingTitle2,
      description: locale.onboardingDesc2,
    ),
    _OnboardingData(
      image: 'assets/images/onboarding_3.png',
      title: locale.onboardingTitle3,
      description: locale.onboardingDesc1,
    ),
  ];

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  void _next() {
    if (_isLast) {
      _goToLogin();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _back() {
    _controller.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = AppLocalizations.of(context)!;
    final pages = _getPages(locale);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            children: [
              _buildHeader(theme, locale),
              SizedBox(height: 16.h),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: pages.length,
                  onPageChanged: (index) =>
                      setState(() => _currentPage = index),
                  itemBuilder: (context, index) =>
                      _buildPage(theme, pages[index]),
                ),
              ),
              SizedBox(height: 16.h),
              _buildButton(locale),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, AppLocalizations locale) {
    return SizedBox(
      height: 40.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            'assets/logo/logo.png',
            height: 28.h,
            color: theme.primaryColor,
          ),
          // Back button (من الصفحة التانية)
          if (_currentPage > 0)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: InkWell(
                onTap: _back,
                borderRadius: BorderRadius.circular(8.r),
                child: Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: BoxDecoration(
                    color: theme.primaryColorDark,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 16.sp,
                    color: theme.primaryColor,
                  ),
                ),
              ),
            ),
          // Skip button (في أول صفحتين بس)
          if (!_isLast)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: InkWell(
                onTap: _goToLogin,
                borderRadius: BorderRadius.circular(8.r),
                child: Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: theme.primaryColorDark,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    locale.skip,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryColor,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPage(ThemeData theme, _OnboardingData data) {
    return Column(
      children: [
        Expanded(
          child: Image.asset(data.image, fit: BoxFit.contain),
        ),
        SizedBox(height: 16.h),
        _buildDots(theme),
        SizedBox(height: 16.h),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            data.title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: theme.textTheme.titleLarge?.color,
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          data.description,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13.sp,
            height: 1.5,
            fontWeight: FontWeight.w400,
            color: theme.textTheme.bodyMedium?.color,
          ),
        ),
      ],
    );
  }

  Widget _buildDots(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_pagesCount, (index) {
        final isActive = index == _currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: EdgeInsets.symmetric(horizontal: 3.w),
          width: isActive ? 24.w : 8.w,
          height: 8.h,
          decoration: BoxDecoration(
            color: isActive ? theme.primaryColor : const Color(0xffB9B9B9),
            borderRadius: BorderRadius.circular(8.r),
          ),
        );
      }),
    );
  }

  Widget _buildButton(AppLocalizations locale) {
    return SizedBox(
      width: double.infinity,
      height: 52.h,
      child: ElevatedButton(
        onPressed: _next,
        child: Text(
          _isLast ? locale.getStarted : locale.next,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}