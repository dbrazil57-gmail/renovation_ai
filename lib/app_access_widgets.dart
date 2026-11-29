import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'app_access.dart';
import 'samsung_access.dart';
import 'context_help.dart';

class AppAccessSettingsCard extends StatefulWidget {
  final AppAccess access;
  final SamsungBilling? billing;
  final int? projectCount, roomCount;
  final bool initiallyExpanded;
  const AppAccessSettingsCard({
    super.key,
    required this.access,
    this.billing,
    this.projectCount,
    this.roomCount,
    this.initiallyExpanded = false,
  });
  @override
  State<AppAccessSettingsCard> createState() => _AppAccessSettingsCardState();
}

class _AppAccessSettingsCardState extends State<AppAccessSettingsCard> {
  bool checkoutAvailable = false, working = false;
  String? message;
  late SamsungAppAccess samsung;
  @override
  void initState() {
    super.initState();
    samsung = SamsungAppAccess(
      access: widget.access,
      billing: widget.billing ?? SamsungMethodChannel(),
    );
    // Other Settings rows also listen to access. Finish mounting the rows before
    // load() can notify them, including when Settings is restored at startup.
    unawaited(Future<void>.microtask(_load));
  }

  Future<void> _load() async {
    if (!mounted) return;
    await widget.access.load();
    final available = await samsung.available();
    if (mounted) setState(() => checkoutAvailable = available);
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      working = true;
      message = null;
    });
    try {
      await action();
    } catch (error) {
      if (mounted) {
        setState(
          () => message = error is AccessFailure
              ? error.message
              : 'App access could not be updated. Try again later.',
        );
      }
    } finally {
      if (mounted) setState(() => working = false);
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.access,
    builder: (context, _) {
      final access = widget.access;
      final permissions = access.permissions;
      final disabled = working || access.busy;
      return ExpansionTile(
        initiallyExpanded: widget.initiallyExpanded,
        leading: const Icon(Icons.verified_user_outlined),
        title: const Text('App access'),
        subtitle: Text(access.status),
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  access.simulatingTier
                      ? 'Private tier simulation, not a purchase or licence check. AI provider charges are separate.'
                      : access.privateBuild
                      ? 'This private test build has no software expiry. AI provider charges are separate.'
                      : 'Free and Standard use the same app. Free has no expiry. Saved projects remain available to view and export when paid access ends. Your own AI key and provider charges are separate.',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(fontSize: 13, height: 1.45),
                ),
                const SizedBox(height: 8),
                Text('Current plan: ${permissions.label}'),
                Text(permissions.workspaceSummary),
                if (widget.projectCount != null && widget.roomCount != null)
                  Text(
                    'On this device: ${widget.projectCount} active projects · ${widget.roomCount} active rooms',
                  ),
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: const Text('Plans & feature access'),
                  children: [
                    HelpContent(
                      sections: [
                        HelpSection(
                          'Free allowance',
                          'Free: ${access.freePolicy.projectLimit} active project${access.freePolicy.projectLimit == 1 ? '' : 's'}, ${access.freePolicy.roomLimit} active room${access.freePolicy.roomLimit == 1 ? '' : 's'} and ${access.freePolicy.originalPhotoLimit} chosen original photo${access.freePolicy.originalPhotoLimit == 1 ? '' : 's'} per installation. Try different models, multiple ideas and refinements.\n\nDeleting, archiving or renaming work does not reset the photo allowance. Another original photo requires Standard.',
                        ),
                        const HelpSection(
                          'Free project files',
                          'Free project files reopen for editing on their original installation. After reinstalling or moving to a different installation, Standard is needed to resume work.\n\nViewing and image export remain available. The local installation code is random; no IMEI or serial number is used.',
                        ),
                        const HelpSection(
                          'Standard',
                          'Standard includes all current tools, additional projects, rooms and original photos, plus reference research. No separate add-ons at launch. Prices and renewal terms are not configured yet.',
                        ),
                      ],
                    ),
                    for (final feature in AppFeature.values)
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          permissions.allows(feature)
                              ? Icons.check_circle_outline
                              : Icons.lock_outline,
                          size: 20,
                        ),
                        title: Text(feature.label),
                        subtitle: Text(
                          feature.includedInFree
                              ? 'Included in Free for its chosen photo and workspace limits'
                              : permissions.allows(feature)
                              ? 'Included with current access'
                              : 'Standard or an activated feature pack',
                        ),
                      ),
                    const ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text('Future add-ons'),
                      subtitle: Text(
                        'None offered at launch. Future features can be included in Standard or unlocked by a separately verified purchase. Existing Standard tools stay included.',
                      ),
                    ),
                    for (final id in permissions.addOns)
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.extension_outlined, size: 20),
                        title: Text(
                          'Active add-on: ${id.replaceAll('_', ' ')}',
                        ),
                      ),
                  ],
                ),
                if (access.grant case final grant?) ...[
                  const SizedBox(height: 8),
                  if (grant.plan != AccessPlan.free)
                    Text(
                      'Paid access ends: ${grant.expires.toLocal().toString().split(".").first}',
                    ),
                  Text(
                    'Offline access until: ${grant.refreshBy.toLocal().toString().split(".").first}',
                  ),
                  const Text(
                    'One active installation. Changing phones requires verified recovery or transfer.',
                  ),
                ],
                if (!access.privateBuild) ...[
                  const SizedBox(height: 8),
                  if (!access.configuration.configured)
                    const Text(
                      'Standard activation service setup is pending. Checkout is unavailable in this build. Free remains available.',
                    ),
                  if (access.configuration.configured && !checkoutAvailable)
                    const Text(
                      'Samsung checkout setup is pending. No purchase can be made from this build.',
                    ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (access.grant == null &&
                          access.configuration.offerStandardTrial)
                        OutlinedButton(
                          onPressed:
                              disabled || !access.configuration.configured
                              ? null
                              : () => _run(access.startTrial),
                          child: const Text('Request trial'),
                        ),
                      if (access.grant != null)
                        OutlinedButton(
                          onPressed:
                              disabled || !access.configuration.configured
                              ? null
                              : () => _run(access.refresh),
                          child: const Text('Refresh access'),
                        ),
                      OutlinedButton(
                        onPressed: disabled || !checkoutAvailable
                            ? null
                            : () => _run(samsung.restore),
                        child: const Text('Restore Samsung purchase'),
                      ),
                    ],
                  ),
                  // Checkout stays out of the UI until the SDK, server and live
                  // product/price/renewal disclosure have passed store acceptance.
                ],
                if (disabled) const LinearProgressIndicator(),
                if (message ?? access.notice case final String notice) ...[
                  const SizedBox(height: 8),
                  Text(notice),
                ],
              ],
            ),
          ),
        ],
      );
    },
  );
}

Future<void> showAppAccessDetails(BuildContext context, AppAccess access) =>
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Plans & access')),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                AppAccessSettingsCard(access: access, initiallyExpanded: true),
              ],
            ),
          ),
        ),
      ),
    );

/// Use around a paid section as well as checking the operation in the store.
/// This changes presentation only; signed permissions remain the authority.
class AppFeatureGate extends StatelessWidget {
  final AppAccess access;
  final AppFeature feature;
  final Widget child;
  const AppFeatureGate({
    super.key,
    required this.access,
    required this.feature,
    required this.child,
  });
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: access,
    builder: (context, _) => access.permissions.allows(feature)
        ? child
        : Card(
            child: ListTile(
              leading: const Icon(Icons.lock_outline),
              title: Text(feature.label),
              subtitle: const Text(
                'Available with Standard or an activated feature pack.',
              ),
              onTap: () => showAppAccessDetails(context, access),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
  );
}
