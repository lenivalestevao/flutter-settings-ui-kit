import 'package:flutter/material.dart';

import '../state/settings_controller.dart';
import '../widgets/settings_widgets.dart';

/// Plan picker. The button only changes local state: connect your payment
/// provider and let your server confirm the purchase.
class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  bool _yearly = false;
  Plan? _choice;

  String _price(Plan plan) {
    if (plan.monthlyCents == 0) return 'Free';
    final value = plan.priceCents(yearly: _yearly) ~/ 100;
    return '\$$value / ${_yearly ? 'year' : 'month'}';
  }

  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.of(context);
    final theme = Theme.of(context);
    final choice = _choice ?? settings.plan;
    final isCurrent = choice == settings.plan;

    return SettingsPage(
      title: 'Subscription',
      bottom: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: FilledButton(
            onPressed: isCurrent
                ? null
                : () {
                    settings.setPlan(choice);
                    showMessage(context, 'Switched to ${choice.label}');
                  },
            child: Text(
              isCurrent ? 'Current plan' : 'Switch to ${choice.label}',
            ),
          ),
        ),
      ),
      children: [
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: false, label: Text('Monthly')),
            ButtonSegment(value: true, label: Text('Yearly: 2 months free')),
          ],
          selected: {_yearly},
          onSelectionChanged: (value) =>
              setState(() => _yearly = value.first),
        ),
        const SizedBox(height: 16),
        for (final plan in Plan.values)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                width: 2,
                color: plan == choice
                    ? theme.colorScheme.primary
                    : Colors.transparent,
              ),
            ),
            child: InkWell(
              onTap: () => setState(() => _choice = plan),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            plan.label,
                            style: theme.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ),
                        Text(_price(plan), style: theme.textTheme.titleMedium),
                      ],
                    ),
                    const SizedBox(height: 8),
                    for (final feature in plan.features)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Row(
                          children: [
                            Icon(Icons.check_rounded,
                                size: 18, color: theme.colorScheme.primary),
                            const SizedBox(width: 8),
                            Expanded(child: Text(feature)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
