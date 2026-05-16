import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'constants/app_colors.dart';
import 'data/app_state.dart';
import 'screens/cart_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/splash_screen.dart';
import 'widgets/cart_badge.dart';

// Application entry point.
void main() {
  runApp(const FurnitureApp());
}

class FurnitureApp extends StatelessWidget {
  const FurnitureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maison',
      debugShowCheckedModeBanner: false,

      // Custom scroll behavior for a smoother feel.
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        scrollbars: false,
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        dragDevices: {
          PointerDeviceKind.mouse,
          PointerDeviceKind.trackpad,
        },
      ),

      // Global application theme based on AppColors.
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
        ),
        // Hide scrollbars.
        scrollbarTheme: const ScrollbarThemeData(
          thumbVisibility: WidgetStatePropertyAll(false),
          trackVisibility: WidgetStatePropertyAll(false),
          thickness: WidgetStatePropertyAll(0),
        ),
        fontFamily: 'Georgia',
      ),

      // The app starts with a Splash Screen.
      home: const SplashScreen(nextScreen: MainNavigation()),
    );
  }
}

// A wrapper widget that manages the bottom navigation and screens.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  // Current active tab index.
  int _currentIndex = 0;

  // The central state manager for the app (cart, favorites, etc.).
  final AppState _appState = AppState();

  @override
  Widget build(BuildContext context) {
    // AnimatedBuilder listens to changes in AppState and rebuilds only when needed.
    return AnimatedBuilder(
      animation: _appState,
      builder: (context, _) {
        final pages = [
          HomeScreen(appState: _appState),
          CartScreen(appState: _appState),
          FavoritesScreen(appState: _appState),
          const ProfileScreen(),
        ];

        return Scaffold(
          // IndexedStack preserves the state of pages when switching tabs.
          body: IndexedStack(index: _currentIndex, children: pages),
          bottomNavigationBar: _buildBottomNav(),
        );
      },
    );
  }

  // Custom styled bottom navigation bar.
  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.navBackground,
        border: Border(
          top: BorderSide(color: AppColors.divider, width: 1),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.navBackground,
        selectedItemColor: AppColors.navActive,
        unselectedItemColor: AppColors.navInactive,
        iconSize: 23,

        // Typography for the navigation labels.
        selectedLabelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),

        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          // Uses the custom CartBadge widget to show the number of items in the cart.
          BottomNavigationBarItem(
            icon: CartBadge(count: _appState.cartCount, active: false),
            activeIcon: CartBadge(count: _appState.cartCount, active: true),
            label: 'Cart',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline_rounded),
            activeIcon: Icon(Icons.favorite_rounded),
            label: 'Wishlist',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
