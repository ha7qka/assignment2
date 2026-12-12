import 'package:flutter/material.dart';

import '../theme.dart';

/// Screen 1: Profile card (A1), restyled with theme values only.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: const [ThemeToggleButton()],
      ),
      body: SafeArea(
        child: Center(
          // Scrollable so the card never overflows on short/small windows.
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  border: Border.all(color: colors.outlineVariant, width: 1.5),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: colors.shadow.withValues(alpha: 0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Stack + Positioned: an "online" badge on the avatar.
                    Stack(
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage('assets/avatar.png'),
                        ),
                        Positioned(
                          right: 4,
                          bottom: 4,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: colors.tertiary,
                              shape: BoxShape.circle,
                              border: Border.all(color: colors.surface, width: 2),
                            ),
                            child: Icon(Icons.check,
                                size: 14, color: colors.onTertiary),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text('Ahmed Ali',
                        style: text.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('Flutter Developer',
                        style: text.bodyMedium
                            ?.copyWith(color: colors.onSurfaceVariant)),
                    const Divider(height: 32),
                    const ContactRow(
                        icon: Icons.email, text: 'ahmed.ali@example.com'),
                    const ContactRow(icon: Icons.phone, text: '+966 50 123 4567'),
                    const ContactRow(
                        icon: Icons.location_on, text: 'Riyadh, Saudi Arabia'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One contact row: Icon + Text inside a Row.
class ContactRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const ContactRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          // Expanded: long text is cut with "..." instead of overflowing.
          Expanded(
            child: Text(text,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}
