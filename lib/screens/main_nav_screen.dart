import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class MainNavScreen extends StatefulWidget {
  const MainNavScreen({super.key});

  @override
  State<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends State<MainNavScreen> {
  int _currentIndex = 0;

  void _goToTab(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final screens = [
      HomeScreen(onOpenMenu: () => _goToTab(1)),
      const MenuScreen(),
      CartScreen(onNeedAuth: () => _goToTab(3)),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryBlue,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'WEDRINK',
              style: TextStyle(
                color: AppTheme.accentYellow,
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
            ),
            Text(
              'Петропавловск • Dostyk Mall • @wedrinkpetropavl',
              style: TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              backgroundColor: Colors.white,
              avatar: const Icon(
                Icons.shopping_bag,
                color: AppTheme.accentRed,
                size: 16,
              ),
              label: Text(
                cart.deliveryMode == 'pickup' ? 'Самовывоз' : 'Доставка',
                style: const TextStyle(
                  color: AppTheme.primaryBlue,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: screens[_currentIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _goToTab,
        backgroundColor: Colors.white,
        indicatorColor: AppTheme.aquaMid,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppTheme.primaryBlue),
            label: 'Главная',
          ),
          const NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            selectedIcon: Icon(
              Icons.restaurant_menu,
              color: AppTheme.primaryBlue,
            ),
            label: 'Меню',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: cart.totalCount > 0,
              label: Text('${cart.totalCount}'),
              backgroundColor: AppTheme.accentRed,
              child: const Icon(Icons.shopping_basket_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: cart.totalCount > 0,
              label: Text('${cart.totalCount}'),
              backgroundColor: AppTheme.accentRed,
              child: const Icon(
                Icons.shopping_basket,
                color: AppTheme.primaryBlue,
              ),
            ),
            label: 'Корзина',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppTheme.primaryBlue),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}
