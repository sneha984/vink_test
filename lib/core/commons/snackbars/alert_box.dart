import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../features/auth/screens/login_page.dart';
import '../constants/image_constants.dart';

void showLogoutDialog(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  final height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        backgroundColor: const Color(0xFF121212),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(width * 0.05),
        ),
        child: Padding(
          padding: EdgeInsets.all(width * 0.05),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// 🔴 ICON
              Container(
                padding: EdgeInsets.all(width * 0.03),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  ImageConstants.logout,
                  height: width * 0.06,
                  width: width * 0.06,
                  color: Colors.redAccent,
                ),
              ),

              SizedBox(height: height * 0.02),

              /// TITLE
              Text(
                "Logout",
                style: GoogleFonts.urbanist(
                  color: Colors.white,
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: height * 0.01),

              /// SUBTITLE
              Text(
                "Are you sure you want to logout?",
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(
                  color: Colors.white54,
                  fontSize: width * 0.035,
                ),
              ),

              SizedBox(height: height * 0.03),

              /// BUTTONS
              Row(
                children: [
                  /// CANCEL
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: height * 0.015),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(width * 0.04),
                        ),
                        child: Center(
                          child: Text(
                            "Cancel",
                            style: GoogleFonts.urbanist(
                              color: Colors.white,
                              fontSize: width * 0.035,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: width * 0.03),

                  /// LOGOUT
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        Navigator.pop(context);

                        const storage = FlutterSecureStorage();
                        await storage.deleteAll();

                        if (context.mounted) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) => LoginPage()),
                            (route) => false,
                          );
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: height * 0.015),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(width * 0.04),
                        ),
                        child: Center(
                          child: Text(
                            "Logout",
                            style: GoogleFonts.urbanist(
                              color: Colors.white,
                              fontSize: width * 0.035,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
