import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vink_test/core/commons/constants/image_constants.dart';

import '../../../core/commons/global_variables/global_variables.dart';
import '../../../core/commons/snackbars/alert_box.dart';
import '../../../theme/palette.dart';
import '../controller/profile_controller.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileControllerProvider);

    return Scaffold(
      backgroundColor: Palette.black,
      body: SafeArea(
        child: profileState.when(
          data: (profile) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.04,
                vertical: height * 0.015,
              ),
              child: Column(
                children: [
                  SizedBox(height: height * 0.03),
                  Container(
                    padding: EdgeInsets.all(width * 0.05),
                    decoration: BoxDecoration(
                      color: Palette.cardBg,
                      borderRadius: BorderRadius.circular(width * 0.07),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: width * 0.08,
                              backgroundImage:
                                  profile.profilePic != null &&
                                      profile.profilePic!.isNotEmpty
                                  ? NetworkImage(profile.profilePic!)
                                  : const NetworkImage(
                                      "https://tinyurl.com/user-avatar-placeholder",
                                    ),
                            ),
                            SizedBox(width: width * 0.035),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profile.name,
                                    style: GoogleFonts.urbanist(
                                      color: Palette.white,
                                      fontSize: width * 0.045,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.004),
                                  Text(
                                    profile.email,
                                    style: GoogleFonts.urbanist(
                                      color: Palette.white54,
                                      fontSize: width * 0.032,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.all(width * 0.015),
                              decoration: BoxDecoration(
                                color: Palette.iconBgLight,
                                borderRadius: BorderRadius.circular(
                                  width * 0.02,
                                ),
                              ),
                              child: Image.asset(
                                ImageConstants.edit,
                                height: width * 0.045,
                                width: width * 0.045,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.025),
                        Row(
                          children: [
                            Expanded(
                              child: _miniCard(
                                context,
                                icon: ImageConstants.stars,
                                value: "4.3★",
                                label: "2,211 rides",
                                bg: Palette.miniCardBlue,
                              ),
                            ),
                            SizedBox(width: width * 0.025),
                            Expanded(
                              child: _miniCard(
                                context,
                                icon: ImageConstants.shieldTick,
                                value: "KYC",
                                label: "Verified",
                                bg: Palette.miniCardGreen,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.025),
                        GestureDetector(
                          onTap: () {
                            showLogoutDialog(context);
                          },
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              vertical: height * 0.018,
                            ),
                            decoration: BoxDecoration(
                              color: Palette.black,
                              borderRadius: BorderRadius.circular(width * 0.08),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  ImageConstants.logout,
                                  height: width * 0.045,
                                  width: width * 0.045,
                                  color: Palette.error,
                                ),
                                SizedBox(width: width * 0.02),
                                Text(
                                  "Logout",
                                  style: GoogleFonts.urbanist(
                                    color: Palette.error,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width * 0.04,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.03),
                  _menuItem(context, ImageConstants.badgeHelp, "Help"),
                  _menuItem(context, ImageConstants.faq, "FAQ"),
                  _menuItem(context, ImageConstants.invite, "Invite Friends"),
                  _menuItem(
                    context,
                    ImageConstants.termsOfService,
                    "Terms of service",
                  ),
                  _menuItem(
                    context,
                    ImageConstants.privacyPolicy,
                    "Privacy Policy",
                  ),
                ],
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(
            child: Text(
              e.toString(),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }

  Widget _miniCard(
    BuildContext context, {
    required String icon,
    required String value,
    required String label,
    required Color bg,
  }) {
    return Container(
      padding: EdgeInsets.all(width * 0.03),
      decoration: BoxDecoration(
        color: Palette.black,
        borderRadius: BorderRadius.circular(width * 0.05),
      ),
      child: Row(
        children: [
          Container(
            width: width * 0.09,
            height: width * 0.13,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(width * 0.03),
            ),
            child: Center(
              child: Image.asset(
                icon,
                height: width * 0.05,
                width: width * 0.05,
              ),
            ),
          ),
          SizedBox(width: width * 0.025),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: GoogleFonts.urbanist(
                    color: Palette.white,
                    fontWeight: FontWeight.bold,
                    fontSize: width * 0.035,
                  ),
                ),
                Text(
                  label,
                  style: GoogleFonts.urbanist(
                    color: Palette.white38,
                    fontSize: width * 0.028,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context, String icon, String title) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: 4,
      ),
      leading: Image.asset(icon, height: width * 0.06, width: width * 0.06),
      title: Text(
        title,
        style: GoogleFonts.urbanist(
          color: Palette.white,
          fontSize: width * 0.04,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: Palette.white54,
        size: width * 0.035,
      ),
    );
  }
}
