import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vink_test/core/commons/constants/image_constants.dart';

import '../../../core/commons/global_variables/global_variables.dart';
import '../../profile/screens/profile_page.dart';
import 'dashboard_page.dart';

final navIndexProvider = StateProvider<int>((ref) => 0);

class NavBar extends ConsumerWidget {
  const NavBar({super.key});

  static const List<Widget> _pages = [
    CabZingDashboard(),
    Center(
      child: Text(
        "Inventory Page",
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    ),
    Center(
      child: Text(
        "Notifications Page",
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    ),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navIndexProvider);

    return Scaffold(
      backgroundColor: Colors.black,

      body: IndexedStack(index: selectedIndex, children: _pages),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          color: Colors.black,
          border: Border(top: BorderSide(color: Colors.white10, width: 0.5)),
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(ref, 0, ImageConstants.home, selectedIndex),
              _navItem(ref, 1, ImageConstants.route, selectedIndex),
              _navItem(ref, 2, ImageConstants.notification, selectedIndex),
              _navItem(ref, 3, ImageConstants.profile, selectedIndex),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(WidgetRef ref, int index, String icon, int currentIndex) {
    bool isActive = index == currentIndex;

    return GestureDetector(
      onTap: () => ref.read(navIndexProvider.notifier).state = index,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            icon,
            color: isActive ? Colors.white : Colors.white38,
            width: width * 0.065,
          ),
          const SizedBox(height: 6),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 5,
            width: 5,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? Colors.white : Colors.transparent,
            ),
          ),
        ],
      ),
    );
  }
}
