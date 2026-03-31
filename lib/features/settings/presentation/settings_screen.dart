import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/section_header.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: 'Settings & Profile',
      currentRoute: '/admin/settings',
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SectionHeader(
              title: 'Business Profile',
              subtitle:
                  'Manage organization profile, theme preferences, and notifications.',
            ),
            const SizedBox(height: AppSpacing.lg),
            if (isMobile)
              Column(
                children: [
                  const _BusinessProfileCard(),
                  const SizedBox(height: AppSpacing.lg),
                  _PreferencesCard(ref: ref, themeMode: themeMode),
                ],
              )
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(child: _BusinessProfileCard()),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: _PreferencesCard(ref: ref, themeMode: themeMode)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _BusinessProfileCard extends StatelessWidget {
  const _BusinessProfileCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: 'Business Name',
              hint: 'Bayad Commercial Activities Company',
            ),
            SizedBox(height: AppSpacing.md),
            CustomTextField(label: 'Contact Email', hint: 'info@bayad.com'),
            SizedBox(height: AppSpacing.md),
            CustomTextField(label: 'Phone Number', hint: '+252 61 555 2011'),
            SizedBox(height: AppSpacing.md),
            CustomTextField(
              label: 'Address',
              hint: 'Mogadishu, Somalia',
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }
}

class _PreferencesCard extends StatelessWidget {
  const _PreferencesCard({
    required this.ref,
    required this.themeMode,
  });

  final WidgetRef ref;
  final ThemeMode themeMode;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: themeMode == ThemeMode.dark,
              onChanged: (value) {
                ref.read(themeModeProvider.notifier).state =
                    value ? ThemeMode.dark : ThemeMode.light;
              },
              title: const Text('Enable dark theme'),
              subtitle: const Text(
                'Optional dark support for web and mobile demo',
              ),
            ),
            const Divider(),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.notifications_active_rounded),
              title: Text('Notification Settings'),
              subtitle: Text(
                'Warehouse alerts, invoice reminders, and market updates',
              ),
            ),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.language_rounded),
              title: Text('Language'),
              subtitle: Text(
                'English (placeholder for future localization)',
              ),
            ),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.person_rounded),
              title: Text('User Profile'),
              subtitle: Text('Amina Yusuf • Administrator'),
            ),
          ],
        ),
      ),
    );
  }
}
