import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/services/providers.dart';

class NavDestinationItem {
  const NavDestinationItem({
    required this.label,
    required this.icon,
    required this.route,
  });

  final String label;
  final IconData icon;
  final String route;
}

class ResponsiveScaffold extends ConsumerWidget {
  const ResponsiveScaffold.admin({
    super.key,
    required this.title,
    required this.currentRoute,
    required this.body,
  }) : destinations = _adminDestinations,
       mobileDestinations = _adminMobileDestinations;

  const ResponsiveScaffold.customer({
    super.key,
    required this.title,
    required this.currentRoute,
    required this.body,
  }) : destinations = _customerDestinations,
       mobileDestinations = _customerDestinations;

  final String title;
  final String currentRoute;
  final Widget body;
  final List<NavDestinationItem> destinations;
  final List<NavDestinationItem> mobileDestinations;

  static const _adminDestinations = [
    NavDestinationItem(label: 'Dashboard', icon: Icons.dashboard_rounded, route: '/admin/dashboard'),
    NavDestinationItem(label: 'Products', icon: Icons.inventory_2_rounded, route: '/admin/products'),
    NavDestinationItem(label: 'Warehouses', icon: Icons.warehouse_rounded, route: '/admin/warehouses'),
    NavDestinationItem(label: 'Inventory', icon: Icons.swap_horiz_rounded, route: '/admin/inventory'),
    NavDestinationItem(label: 'Finance', icon: Icons.account_balance_wallet_rounded, route: '/admin/finance'),
    NavDestinationItem(label: 'Invoices', icon: Icons.receipt_long_rounded, route: '/admin/invoices'),
    NavDestinationItem(label: 'Orders', icon: Icons.shopping_bag_rounded, route: '/admin/orders'),
    NavDestinationItem(label: 'Predictions', icon: Icons.insights_rounded, route: '/admin/predictions'),
    NavDestinationItem(label: 'Reports', icon: Icons.assessment_rounded, route: '/admin/reports'),
    NavDestinationItem(label: 'Customers', icon: Icons.people_alt_rounded, route: '/admin/customers'),
    NavDestinationItem(label: 'Settings', icon: Icons.settings_rounded, route: '/admin/settings'),
  ];

  static const _adminMobileDestinations = [
    NavDestinationItem(label: 'Dashboard', icon: Icons.dashboard_rounded, route: '/admin/dashboard'),
    NavDestinationItem(label: 'Products', icon: Icons.inventory_2_rounded, route: '/admin/products'),
    NavDestinationItem(label: 'Finance', icon: Icons.account_balance_wallet_rounded, route: '/admin/finance'),
    NavDestinationItem(label: 'Orders', icon: Icons.shopping_bag_rounded, route: '/admin/orders'),
    NavDestinationItem(label: 'More', icon: Icons.menu_rounded, route: '/admin/settings'),
  ];

  static const _customerDestinations = [
    NavDestinationItem(label: 'Home', icon: Icons.home_rounded, route: '/customer/home'),
    NavDestinationItem(label: 'Products', icon: Icons.storefront_rounded, route: '/customer/products'),
    NavDestinationItem(label: 'Cart', icon: Icons.shopping_cart_rounded, route: '/customer/cart'),
    NavDestinationItem(label: 'Orders', icon: Icons.local_shipping_rounded, route: '/customer/orders'),
    NavDestinationItem(label: 'Profile', icon: Icons.person_rounded, route: '/customer/profile'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= AppBreakpoints.tablet;
    final isTablet = width >= AppBreakpoints.mobile;
    final user = ref.watch(authControllerProvider).currentUser;

    final content = SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: Theme.of(context).textTheme.headlineMedium),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Bayad Commercial Activities Company',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                if (isTablet)
                  FilledButton.icon(
                    onPressed: () {
                      ref.read(authControllerProvider).logout();
                      context.go('/login');
                    },
                    icon: const Icon(Icons.logout_rounded),
                    label: Text('Logout ${user?.name.split(' ').first ?? ''}'),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            Expanded(child: body),
          ],
        ),
      ),
    );

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            _Sidebar(destinations: destinations, currentRoute: currentRoute),
            Expanded(child: content),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(authControllerProvider).logout();
              context.go('/login');
            },
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      drawer: isTablet
          ? Drawer(
              child: _Sidebar(destinations: destinations, currentRoute: currentRoute),
            )
          : null,
      body: content,
      bottomNavigationBar: !isTablet
          ? NavigationBar(
              selectedIndex: _selectedIndex(mobileDestinations, currentRoute),
              onDestinationSelected: (index) {
                final route = mobileDestinations[index].route;
                if (route == '/admin/settings' && currentRoute != '/admin/settings') {
                  showModalBottomSheet<void>(
                    context: context,
                    builder: (sheetContext) => ListView(
                      shrinkWrap: true,
                      children: [
                        for (final item in destinations)
                          ListTile(
                            leading: Icon(item.icon),
                            title: Text(item.label),
                            onTap: () {
                              Navigator.of(sheetContext).pop();
                              context.go(item.route);
                            },
                          ),
                      ],
                    ),
                  );
                  return;
                }
                context.go(route);
              },
              destinations: [
                for (final item in mobileDestinations)
                  NavigationDestination(icon: Icon(item.icon), label: item.label),
              ],
            )
          : null,
    );
  }

  int _selectedIndex(List<NavDestinationItem> items, String route) {
    final index = items.indexWhere((item) => route.startsWith(item.route));
    return index == -1 ? 0 : index;
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.destinations,
    required this.currentRoute,
  });

  final List<NavDestinationItem> destinations;
  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      color: Theme.of(context).colorScheme.surface,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Bayad AgriTrade', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Integrated trading, finance, and prediction demo',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xl),
          Expanded(
            child: ListView.separated(
              itemCount: destinations.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.xs),
              itemBuilder: (context, index) {
                final item = destinations[index];
                final selected = currentRoute.startsWith(item.route);
                return ListTile(
                  selected: selected,
                  selectedTileColor: Theme.of(context).colorScheme.primaryContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  leading: Icon(item.icon),
                  title: Text(item.label),
                  onTap: () => context.go(item.route),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
