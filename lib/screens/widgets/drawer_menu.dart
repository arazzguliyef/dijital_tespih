import 'package:flutter/material.dart';
import '../../core/app_strings.dart';
import '../../core/app_colors.dart';

class DrawerMenu extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const DrawerMenu({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, Color(0xFF009688)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: 80,
                    width: 80,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  AppStrings.appName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: AppColors.white70),
            title: const Text(AppStrings.menuHome, style: TextStyle(color: Colors.white)),
            selected: selectedIndex == 0,
            selectedTileColor: AppColors.white60.withOpacity(0.1),
            onTap: () => onItemTapped(0),
          ),
          ListTile(
            leading: const Icon(Icons.all_inclusive, color: AppColors.white70),
            title: const Text(AppStrings.menuAdvanced, style: TextStyle(color: Colors.white)),
            selected: selectedIndex == 1,
            selectedTileColor: AppColors.white60.withOpacity(0.1),
            onTap: () => onItemTapped(1),
          ),
          const Divider(color: Colors.white24),
          ListTile(
            leading: const Icon(Icons.menu_book, color: AppColors.white70),
            title: const Text(AppStrings.menuSurahs, style: TextStyle(color: Colors.white)),
            selected: selectedIndex == 2,
            selectedTileColor: AppColors.white60.withOpacity(0.1),
            onTap: () => onItemTapped(2),
          ),
        ],
      ),
    );
  }
}
