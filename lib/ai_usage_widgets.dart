import 'package:material_ui/material_ui.dart';

import 'ai_usage.dart';
import 'store.dart';
import 'context_help.dart';

class AiUsageSummary extends StatelessWidget {
  final AiUsage? usage;
  final String operation;
  final String? model;
  const AiUsageSummary({
    super.key,
    this.usage,
    required this.operation,
    this.model,
  });
  @override
  Widget build(BuildContext context) {
    final value = usage;
    final sections = [
      if (model != null) HelpSection('Model', model!),
      if (value != null)
        HelpSection(
          'Token usage',
          '${value.inputTokens} input tokens (prompt and photos) · ${value.outputTokens} output tokens',
        ),
      if (value?.estimatedUsd != null) ...[
        HelpSection(
          'Estimated request cost',
          [
            if (value?.estimatedInputUsd != null)
              'Prompt and photo input: ${AiUsage.money(value!.estimatedInputUsd!)}',
            if (value?.estimatedOutputUsd != null)
              'Result output: ${AiUsage.money(value!.estimatedOutputUsd!)}',
            'Estimated request total: ${AiUsage.money(value!.estimatedUsd!)}',
          ].join('\n'),
        ),
        HelpSection(
          'How it is calculated',
          'Standard USD rates checked ${value.ratesDate}. Includes input and output for this request, not only the text prompt.',
        ),
      ] else
        const HelpSection(
          'Cost unavailable',
          'Usage may not have been returned, or this model or pricing is not supported. Older results cannot be priced retrospectively without their usage.',
        ),
      const HelpSection(
        'Provider billing',
        'An estimate is not an invoice or remaining provider balance. Credits, discounts, taxes, exchange rates and other requests can change the bill.',
      ),
      const HelpSection(
        'App budget',
        'The Settings image budget tracks image requests. Analysis costs are shown separately here.',
      ),
    ];
    const details = 'View request usage, estimated cost and billing limits.';
    return Tooltip(
      message: details,
      child: InkWell(
        onTap: () => showContextHelp(
          context,
          title: '$operation cost',
          message: details,
          sections: sections,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '$operation · ${value?.label ?? 'Cost unavailable for this saved result'}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const Icon(Icons.info_outline, size: 15),
            ],
          ),
        ),
      ),
    );
  }
}

class AiUsageCard extends StatelessWidget {
  final RenovisionStore store;
  final String? roomId;
  const AiUsageCard({super.key, required this.store, this.roomId});
  @override
  Widget build(BuildContext context) {
    final all = store.storedDesignsForUsage;
    final designs = all
        .where((d) => roomId == null || d.roomId == roomId)
        .toList();
    final seen = <String>{};
    var total = 0.0, unknown = 0, images = 0;
    for (final d in designs.where((d) => d.aiProvider != null)) {
      if (!seen.add('${d.aiProvider}:${d.providerRequestId ?? d.id}')) continue;
      images++;
      final value = d.recipe?.toMap()['usage'];
      final usage = value is Map ? AiUsage.fromMap(value) : null;
      if (usage?.estimatedUsd == null) {
        unknown++;
      } else {
        total += usage!.estimatedUsd!;
      }
    }
    final rawBudget = store.records.get('settings:image_budget_usd');
    final budget = rawBudget is num ? rawBudget.toDouble() : null;
    return Card(
      child: ExpansionTile(
        title: Text(
          roomId == null
              ? 'AI usage & image budget'
              : 'This room · image usage',
        ),
        subtitle: Text(
          '$images images · estimated US\$${total.toStringAsFixed(4)}${unknown > 0 ? ' + $unknown unpriced' : ''}',
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Image-generation estimates from returned token usage and dated standard USD rates. Not a provider invoice or balance. Analysis, research, failed/interrupted requests, taxes, currency conversion and unpriced models are excluded. Copies with the same provider request ID count once.',
                ),
                if (budget != null)
                  Text(
                    'Tracked image budget: US\$${budget.toStringAsFixed(2)} · estimated remainder US\$${(budget - total).toStringAsFixed(2)}${unknown > 0 ? ' (incomplete: unpriced images)' : ''}',
                  ),
                if (roomId == null)
                  TextFormField(
                    initialValue: budget?.toString() ?? '',
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Optional image budget (USD)',
                      helperText:
                          'Enter an amount and submit; blank removes it.',
                    ),
                    onFieldSubmitted: (text) async {
                      final parsed = double.tryParse(text.trim());
                      if (text.trim().isNotEmpty &&
                          (parsed == null || !parsed.isFinite || parsed < 0)) {
                        return;
                      }
                      try {
                        await store.setImageBudget(parsed);
                      } catch (_) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              persist: false,
                              showCloseIcon: true,
                              content: Text('Image budget could not be saved.'),
                              duration: Duration(seconds: 4),
                            ),
                          );
                        }
                      }
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
