import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../core/commons/constants/image_constants.dart';
import '../../../core/commons/global_variables/global_variables.dart';
import '../../../core/commons/snackbars/page_transition.dart';
import '../../../theme/palette.dart';
import '../../dashboard/screen/nav_bar.dart';
import 'login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _controller.forward();

    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    final token = await _storage.read(key: 'accessToken');
    final userId = await _storage.read(key: 'user_id');

    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    if (token != null &&
        token.isNotEmpty &&
        userId != null &&
        userId.isNotEmpty) {
      Navigator.pushReplacement(context, SlidePageRoute(page: const NavBar()));
    } else {
      Navigator.pushReplacement(context, SlidePageRoute(page: LoginPage()));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    width = mediaQuery.size.width;
    height = mediaQuery.size.height;

    return Scaffold(
      body: Container(
        width: width,
        height: height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Palette.gradientTop,
              Palette.gradientMiddle,
              Palette.gradientBottom,
            ],
            stops: [0.1, 0.5, 0.9],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _scaleAnimation,
              child: Image.asset(ImageConstants.logo, width: width * 0.45),
            ),
            SizedBox(height: height * 0.05),
            SizedBox(
              width: width * 0.06,
              height: width * 0.06,
              child: const CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation(Palette.primaryBlue),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
