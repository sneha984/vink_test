import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/commons/global_variables/global_variables.dart';
import '../../../theme/palette.dart';
import '../../dashboard/screen/nav_bar.dart';
import '../controller/auth_controller.dart';

final passwordVisibilityProvider = StateProvider<bool>((ref) => true);
final localErrorProvider = StateProvider<String?>((ref) => null);

class LoginPage extends ConsumerWidget {
  LoginPage({super.key});

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(authControllerProvider);
    final apiError = ref.watch(authErrorMessageProvider);
    final localError = ref.watch(localErrorProvider);
    final obscureText = ref.watch(passwordVisibilityProvider);

    final errorMessage = localError ?? apiError;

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
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: width * 0.08),
            child: Column(
              children: [
                SizedBox(height: height * 0.02),

                Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.translate,
                        color: Palette.accentBlue,
                        size: width * 0.04,
                      ),
                      SizedBox(width: width * 0.02),
                      Text(
                        "English",
                        style: GoogleFonts.urbanist(
                          color: Palette.white,
                          fontSize: width * 0.032,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.28),

                Text(
                  "Login",
                  style: GoogleFonts.urbanist(
                    color: Palette.white,
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: height * 0.005),

                Text(
                  "Login to your vikn account",
                  style: GoogleFonts.urbanist(
                    color: Palette.white10,
                    fontSize: width * 0.035,
                  ),
                ),

                SizedBox(height: height * 0.04),

                Container(
                  decoration: BoxDecoration(
                    color: Palette.white05,
                    borderRadius: BorderRadius.circular(width * 0.03),
                    border: Border.all(color: Palette.border),
                  ),
                  child: Column(
                    children: [
                      TextField(
                        controller: usernameController,
                        onChanged: (_) {
                          ref.read(localErrorProvider.notifier).state = null;
                        },
                        style: GoogleFonts.urbanist(
                          color: Palette.white,
                          fontSize: width * 0.035,
                        ),
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.person_outline,
                            color: Palette.accentBlue,
                            size: width * 0.05,
                          ),
                          labelText: "Username",
                          labelStyle: GoogleFonts.urbanist(
                            color: Palette.white38,
                            fontSize: width * 0.03,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: height * 0.015,
                            horizontal: width * 0.04,
                          ),
                        ),
                      ),

                      Divider(color: Palette.border, height: 1),

                      TextField(
                        controller: passwordController,
                        obscureText: obscureText,
                        onChanged: (_) {
                          ref.read(localErrorProvider.notifier).state = null;
                        },
                        style: GoogleFonts.urbanist(
                          color: Palette.white,
                          fontSize: width * 0.035,
                        ),
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.vpn_key_outlined,
                            color: Palette.accentBlue,
                            size: width * 0.05,
                          ),
                          labelText: "Password",
                          labelStyle: GoogleFonts.urbanist(
                            color: Palette.white38,
                            fontSize: width * 0.03,
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              obscureText
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: Palette.accentBlue,
                              size: width * 0.05,
                            ),
                            onPressed: () {
                              ref
                                      .read(passwordVisibilityProvider.notifier)
                                      .state =
                                  !obscureText;
                            },
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: height * 0.015,
                            horizontal: width * 0.04,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                if (errorMessage != null && errorMessage.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: height * 0.015),
                    child: Text(
                      errorMessage,
                      style: GoogleFonts.urbanist(
                        color: Palette.error,
                        fontSize: width * 0.032,
                      ),
                    ),
                  ),

                SizedBox(height: height * 0.035),

                Text(
                  "Forgotten Password?",
                  style: GoogleFonts.urbanist(
                    color: Palette.accentBlueLight,
                    fontSize: width * 0.035,
                  ),
                ),

                SizedBox(height: height * 0.035),

                SizedBox(
                  width: width * 0.4,
                  height: height * 0.065,
                  child: ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () async {
                            final username = usernameController.text.trim();
                            final password = passwordController.text.trim();

                            if (username.isEmpty && password.isEmpty) {
                              ref.read(localErrorProvider.notifier).state =
                                  "Please enter username and password";
                              return;
                            } else if (username.isEmpty) {
                              ref.read(localErrorProvider.notifier).state =
                                  "Username is required";
                              return;
                            } else if (password.isEmpty) {
                              ref.read(localErrorProvider.notifier).state =
                                  "Password is required";
                              return;
                            }

                            final success = await ref
                                .read(authControllerProvider.notifier)
                                .login(username, password);

                            if (success && context.mounted) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const NavBar(),
                                ),
                              );
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Palette.primaryBlue,
                      shape: const StadiumBorder(),
                      elevation: 0,
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: width * 0.05,
                            width: width * 0.05,
                            child: const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Sign in",
                                style: GoogleFonts.urbanist(
                                  color: Palette.white,
                                  fontSize: width * 0.04,
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Icon(
                                Icons.arrow_forward,
                                color: Palette.white,
                                size: width * 0.045,
                              ),
                            ],
                          ),
                  ),
                ),

                SizedBox(height: height * 0.12),

                Text(
                  "Don't have an Account?",
                  style: GoogleFonts.urbanist(
                    color: Palette.white,
                    fontSize: width * 0.035,
                  ),
                ),

                SizedBox(height: height * 0.005),

                GestureDetector(
                  onTap: () {},
                  child: Text(
                    "Sign up now!",
                    style: GoogleFonts.urbanist(
                      color: Palette.accentBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.035,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
