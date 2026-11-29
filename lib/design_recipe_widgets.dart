import 'package:material_ui/material_ui.dart';

import 'models.dart';
import 'design_styles.dart';
import 'design_palettes.dart';
import 'ai_model_choices.dart';
import 'local_paint.dart';
import 'ai_usage_widgets.dart';
import 'australian_design.dart';
import 'context_help.dart';

Future<bool?> showDesignRecipe(BuildContext context, DesignVersion design) {
  final saved = design.recipe?.toMap();
  final styles = saved?['designStyleIds'] as List? ?? [];
  final palette = paletteById(saved?['colourPaletteId'] as String? ?? '');
  final australianSetting = AustralianDesignSettings.fromMap(
    saved?['australianSetting'] as Map?,
  );
  return showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Saved design settings'),
      titleTextStyle: Theme.of(dialogContext).textTheme.titleMedium
          ?.copyWith(fontWeight: FontWeight.bold),
      scrollable: true,
      content: SizedBox(
        width: 460,
        child: DefaultTextStyle.merge(
          style: Theme.of(dialogContext).textTheme.bodySmall
              ?.copyWith(fontSize: 13, height: 1.45),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                design.title,
                style: Theme.of(dialogContext).textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (design.paintRecipe != null) ...[
                Text(
                  design.paintRecipe!.surfaces.any(
                        (s) => s.finish != LocalFinish.paint,
                      )
                      ? 'Local finishes · no AI request'
                      : 'Local paint · no AI request',
                ),
                const SizedBox(height: 8),
                for (final surface in design.paintRecipe!.surfaces)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      '${surface.name} (${localSurfaceLabels[surface.kind]}): ${localFinishLabels[surface.finish]} #${surface.rgb.toRadixString(16).padLeft(6, '0').toUpperCase()} · ${(surface.coverage * 100).round()}% coverage'
                      '${surface.finish == LocalFinish.paint ? '' : ' · grout #${surface.groutRgb.toRadixString(16).padLeft(6, '0').toUpperCase()}, size ${(surface.tileSize * 100).round()}%, angle ${surface.tileAngle.round()}°'}',
                    ),
                  ),
                const HelpContent(
                  sections: [
                    HelpSection(
                      'Edit these finishes',
                      'Open Colours & tiles on this version to change its selected areas and finishes. The source image and approved baseline are preserved.',
                    ),
                  ],
                ),
              ] else if (saved == null)
                const Text(
                  'This older version has no complete settings snapshot. Its image and recorded prompt are retained.',
                )
              else ...[
                Text(
                  'Design choices',
                  style: Theme.of(dialogContext).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Style: ${styles.map((id) => designStyles[id] ?? id).join(', ')}',
                ),
                Text('Palette: ${palette?.name ?? 'No preset'}'),
                if (australianSetting.enabled) ...[
                  Text('Australian setting: ${australianSetting.label}'),
                  Text(
                    'Prefer native planting: ${australianSetting.preferNativePlants ? 'Yes' : 'No'}',
                  ),
                  if (australianSetting.siteNotes.trim().isNotEmpty)
                    Text('Site context: ${australianSetting.siteNotes}'),
                ],
                Text(
                  'Mode: ${saved['preciseEdit'] == true ? 'Precise correction' : 'New design'}',
                ),
                Text(
                  'Keep layout: ${saved['keepLayout'] != false ? 'Yes' : 'No'}',
                ),
                if (saved['preciseEdit'] != true)
                  Text(
                    'Renovation: ${saved['fullRenovation'] != false ? 'Full room' : 'Partial'}',
                  ),
                if (saved['imageModel'] is String)
                  Text(
                    'Model: ${imageModelLabel(saved['imageModel'] as String)}',
                  ),
                if (saved['imageQuality'] is String)
                  Text(
                    'Quality / resolution: ${imageQualityLabel(AiProvider.fromId(saved['provider'] == 'Gemini' ? 'gemini' : 'openai'), saved['imageQuality'] as String)}',
                  ),
                const SizedBox(height: 12),
                Text(
                  'Your brief',
                  style: Theme.of(dialogContext).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text('Brief: ${saved['instructions'] ?? ''}'),
                if ((saved['correctionInstructions'] ?? '') != '')
                  Text('Correction: ${saved['correctionInstructions']}'),
                Text('Keep: ${saved['protectedFeatures'] ?? ''}'),
                if (design.recipe!.analysis != null)
                  ExpansionTile(
                    title: const Text('Saved photo analysis'),
                    children: [
                      AiUsageSummary(
                        operation: 'Analysis',
                        usage: design.recipe!.analysis!.result.usage,
                        model: design.recipe!.analysis!.result.model,
                      ),
                      SelectableText(
                        design.recipe!.analysis!.result.observations,
                      ),
                    ],
                  ),
                const SizedBox(height: 12),
                const HelpContent(
                  sections: [
                    HelpSection(
                      'Reusing these choices',
                      'Applying these settings replaces current room choices. A saved model is selected only if available on the current connection. No image is generated and the approved baseline stays unchanged. AI credentials stay separate.',
                    ),
                  ],
                ),
              ],
              ExpansionTile(
                title: const Text('Recorded prompt'),
                children: [SelectableText(design.prompt)],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Close'),
        ),
        if (saved != null) ...[
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Use these settings'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Refine this design'),
          ),
        ],
      ],
    ),
  );
}
