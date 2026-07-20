import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/cards/glass_card.dart';
import '../../../../core/widgets/layout/app_scaffold.dart';

class AppDetailPage extends StatefulWidget {
  final String appName;

  const AppDetailPage({super.key, required this.appName});

  @override
  State<AppDetailPage> createState() => _AppDetailPageState();
}

class _AppDetailPageState extends State<AppDetailPage> {
  bool enableLimit = true;
  bool blockAfterLimit = true;

  String selectedLimit = "30 Minutes";

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(title: Text(widget.appName)),
      child: ListView(
        children: [
          Text(
            "Configure your daily usage limit",
            style: AppTypography.caption,
          ),

          const SizedBox(height: AppSpacing.lg),

          /// Daily Limit
          GlassCard(
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: _showLimitPicker,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Daily Limit", style: AppTypography.caption),

                        const SizedBox(height: AppSpacing.sm),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: .12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(selectedLimit, style: AppTypography.body),
                        ),
                      ],
                    ),
                  ),

                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          /// Enable Limit
          GlassCard(
            child: SwitchListTile(
              value: enableLimit,
              onChanged: (value) {
                setState(() {
                  enableLimit = value;
                });
              },
              title: const Text("Enable Limit"),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          /// Block After Limit
          GlassCard(
            child: SwitchListTile(
              value: blockAfterLimit,
              onChanged: (value) {
                setState(() {
                  blockAfterLimit = value;
                });
              },
              title: const Text("Block After Limit"),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          /// Protection Status
          GlassCard(
            child: Row(
              children: [
                Icon(
                  enableLimit ? Icons.shield_rounded : Icons.shield_outlined,
                ),

                const SizedBox(width: AppSpacing.md),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Protection Status", style: AppTypography.caption),

                      const SizedBox(height: AppSpacing.xs),

                      Text(
                        enableLimit ? "Protected" : "Not Protected",
                        style: AppTypography.body,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          SizedBox(
            height: 56,
            child: FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Settings saved.")),
                );
              },
              icon: const Icon(Icons.save),
              label: const Text("SAVE SETTINGS"),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }

  Widget _limitTile(String value) {
    return ListTile(
      title: Text(value),
      trailing: selectedLimit == value ? const Icon(Icons.check_circle) : null,
      onTap: () {
        setState(() {
          selectedLimit = value;
        });

        Navigator.pop(context);
      },
    );
  }

  void _showLimitPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: SafeArea(
            child: ListView(
              shrinkWrap: true,
              children: [
                _limitTile("15 Minutes"),
                _limitTile("30 Minutes"),
                _limitTile("45 Minutes"),
                _limitTile("1 Hour"),
                _limitTile("2 Hours"),
                _limitTile("3 Hours"),
                _limitTile("Unlimited"),
              ],
            ),
          ),
        );
      },
    );
  }
}
