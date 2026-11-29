import 'dart:async';

import 'package:hive_ce/hive_ce.dart';
import 'package:material_ui/material_ui.dart';

import 'ai_service.dart';
import 'app_access.dart';
import 'main.dart' show RenovisionApp;
import 'secret_store.dart';
import 'store.dart';
import 'context_help.dart';

/// These boxes never contain the owner's normal projects or installation state.
/// Tier preferences cannot activate simulation in a licensed/store build.
Future<RenovisionStore> openTierTestStore(
  RenovisionStore owner,
  AppTier tier,
) async {
  if (!owner.access.privateBuild ||
      (tier != AppTier.free && tier != AppTier.standard)) {
    throw const AccessFailure(
      'Tier testing is available only in private builds.',
    );
  }
  final records = await Hive.openBox<dynamic>(
    'renovision_tier_test_records_v1',
  );
  final photos = await Hive.openBox<dynamic>('renovision_tier_test_photos_v1');
  // Copy credentials into session memory only. Testing key changes/removal must
  // never overwrite the owner's remembered keys or connection preferences.
  Future<SecretStore> sessionCopy(SecretStore source) async {
    final result = SessionSecretStore();
    try {
      final key = await source.read();
      if (key != null) await result.write(key);
    } catch (_) {
      /* Local tools remain usable without AI credentials. */
    }
    return result;
  }

  final ai = AiService(
    keyStore: await sessionCopy(owner.ai.keyStore),
    geminiKeyStore: await sessionCopy(owner.ai.geminiKeyStore),
    testerKeyStore: SessionSecretStore(),
  );
  final access = AppAccess(
    configuration: const AccessConfiguration(mode: 'private'),
    freePolicy: owner.access.freePolicy,
  );
  final store = RenovisionStore(
    records: records,
    photos: photos,
    ai: ai,
    access: access,
    tierTestWorkspace: true,
  );
  try {
    await store.setPrivateTestTier(tier);
    final saved =
        records.get('settings:ai_connection') ?? owner.ai.rememberedConnection;
    if (saved is Map && saved['mode'] != 'tester') {
      await ai.restoreConnection(saved);
    }
    return store;
  } catch (_) {
    store.dispose();
    rethrow;
  }
}

class _TierTestScope extends InheritedWidget {
  final Future<void> Function() leave;
  const _TierTestScope({required this.leave, required super.child});
  static _TierTestScope? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_TierTestScope>();
  @override
  bool updateShouldNotify(_TierTestScope oldWidget) => oldWidget.leave != leave;
}

class TierTestControls extends StatefulWidget {
  final RenovisionStore store;
  final Future<bool> Function()? beforeSwitch;
  const TierTestControls({super.key, required this.store, this.beforeSwitch});
  @override
  State<TierTestControls> createState() => _TierTestControlsState();
}

class _TierTestControlsState extends State<TierTestControls> {
  bool working = false;
  String? message;
  Future<void> select(AppTier? tier) async {
    if (working || widget.store.ai.activity.active) return;
    setState(() {
      working = true;
      message = null;
    });
    try {
      if (widget.beforeSwitch != null && !await widget.beforeSwitch!()) return;
      if (!mounted) return;
      if (widget.store.tierTestWorkspace) {
        if (tier == null) {
          await _TierTestScope.of(context)?.leave();
        } else {
          await widget.store.setPrivateTestTier(tier);
        }
      } else if (tier != null) {
        await Navigator.push<void>(
          context,
          MaterialPageRoute(
            builder: (_) =>
                TierTestWorkspacePage(owner: widget.store, initialTier: tier),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        setState(
          () => message = error is AccessFailure ? error.message : 'Tier testing could not be opened. Your normal projects are unchanged.',
        );
      }
    } finally {
      if (mounted) setState(() => working = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.store.access.privateBuild) return const SizedBox.shrink();
    return ListenableBuilder(
      listenable: Listenable.merge([
        widget.store.access,
        widget.store.ai.activity,
      ]),
      builder: (context, _) => Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.science_outlined, size: 20),
                  const SizedBox(width: 8),
                  const Expanded(child: Text('Tier testing · private build')),
                  const HelpIcon(
                    title: 'Tier testing',
                    message: 'Try Free and Standard in a separate workspace. Tap for testing and AI charges.',
                    sections: [
                      HelpSection(
                        'Separate test workspace',
                        'Free and Standard share separate test projects kept between visits. Off returns to normal projects.',
                      ),
                      HelpSection(
                        'What is simulated',
                        'This tests feature access, not purchases, expiry or refunds.',
                      ),
                      HelpSection(
                        'AI charges still apply',
                        'AI requests use your key and cost money.',
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SegmentedButton<AppTier?>(
                segments: const [
                  ButtonSegment(value: null, label: Text('Off')),
                  ButtonSegment(value: AppTier.free, label: Text('Free')),
                  ButtonSegment(
                    value: AppTier.standard,
                    label: Text('Standard'),
                  ),
                ],
                selected: {widget.store.access.testTier},
                onSelectionChanged: working || widget.store.ai.activity.active
                    ? null
                    : (values) => select(values.single),
              ),
              if (widget.store.tierTestWorkspace)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    'Test projects only. Your normal projects and saved API keys are separate.',
                  ),
                ),
              if (working) const LinearProgressIndicator(),
              if (message != null) Text(message!),
            ],
          ),
        ),
      ),
    );
  }
}

class TierTestWorkspacePage extends StatefulWidget {
  final RenovisionStore owner;
  final AppTier initialTier;
  final Future<RenovisionStore> Function(RenovisionStore, AppTier)? loadStore;
  const TierTestWorkspacePage({
    super.key,
    required this.owner,
    required this.initialTier,
    this.loadStore,
  });
  @override
  State<TierTestWorkspacePage> createState() => _TierTestWorkspacePageState();
}

class _TierTestWorkspacePageState extends State<TierTestWorkspacePage> {
  final navigatorKey = GlobalKey<NavigatorState>();
  RenovisionStore? store;
  String? error;
  bool leaving = false;
  bool allowPop = false;
  @override
  void initState() {
    super.initState();
    unawaited(load());
  }

  Future<void> load() async {
    try {
      final loaded = await (widget.loadStore ?? openTierTestStore)(
        widget.owner,
        widget.initialTier,
      );
      await loaded.access.load();
      if (!mounted) {
        loaded.dispose();
        return;
      }
      setState(() => store = loaded);
    } catch (_) {
      if (mounted) {
        setState(
          () => error = 'Tier testing could not open. Your normal projects are unchanged.',
        );
      }
    }
  }

  Future<void> leave() async {
    if (leaving || store?.ai.activity.active == true) return;
    leaving = true;
    try {
      final current = store;
      if (current != null) {
        for (final project in current.storedProjects) {
          if (current.documents.hasPending(project.id)) {
            await current.documents.save(project.id);
          }
        }
        await current.records.flush();
        await current.photos.flush();
      }
      if (!mounted) return;
      setState(() => allowPop = true);
      await WidgetsBinding.instance.endOfFrame;
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            persist: false,
            content: Text(
              'Test work could not finish saving. Retry before leaving.',
            ),
          ),
        );
      }
    } finally {
      leaving = false;
    }
  }

  Future<void> back() async {
    if (store?.ai.activity.active == true) return;
    final handled = await navigatorKey.currentState?.maybePop() ?? false;
    if (!handled) await leave();
  }

  @override
  void dispose() {
    store?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: allowPop,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) unawaited(back());
    },
    child: store == null
        ? Scaffold(
            appBar: AppBar(title: const Text('Tier testing')),
            body: Center(
              child: error == null
                  ? const CircularProgressIndicator()
                  : Text(error!),
            ),
          )
        : _TierTestScope(
            leave: leave,
            child: RenovisionApp(
              store: store!,
              navigatorKey: navigatorKey,
              appBuilder: (context, child) => ListenableBuilder(
                listenable: store!.access,
                builder: (context, _) => SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      Material(
                        color: Theme.of(context).colorScheme.secondaryContainer,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.science_outlined, size: 16),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Private tier test · ${store!.access.permissions.label}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(child: child ?? const SizedBox.shrink()),
                    ],
                  ),
                ),
              ),
            ),
          ),
  );
}
