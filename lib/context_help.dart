import 'package:material_ui/material_ui.dart';

import 'walkthrough_screen.dart';
import 'feedback_widgets.dart';

class HelpSection {
  final String heading, text;
  const HelpSection(this.heading, this.text);
}

/// Shared readable content for information dialogs, including saved details.
class HelpContent extends StatelessWidget {
  final String message;
  final List<HelpSection> sections;
  const HelpContent({super.key, this.message = '', this.sections = const []});

  @override
  Widget build(BuildContext context) {
    final bodyStyle = Theme.of(context).textTheme.bodySmall
        ?.copyWith(fontSize: 13, height: 1.45);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (sections.isEmpty)
          for (final paragraph
              in message
                  .split(RegExp(r'\n\s*\n'))
                  .where((p) => p.trim().isNotEmpty))
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SelectableText(paragraph, style: bodyStyle),
            ),
        for (final section in sections) ...[
          Semantics(
            header: true,
            child: Text(
              section.heading,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 4),
          for (final paragraph in section.text.split(RegExp(r'\n\s*\n')))
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SelectableText(paragraph, style: bodyStyle),
            ),
          const SizedBox(height: 4),
        ],
      ],
    );
  }
}

Future<void> showContextHelp(
  BuildContext context, {
  required String title,
  required String message,
  List<HelpSection> sections = const [],
}) {
  Tooltip.dismissAllToolTips();
  final feedback = FeedbackScope.maybeOf(context);
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      scrollable: true,
      titleTextStyle: Theme.of(dialogContext).textTheme.titleMedium
          ?.copyWith(fontWeight: FontWeight.bold),
      content: SizedBox(
        width: 560,
        child: HelpContent(message: message, sections: sections),
      ),
      actions: [
        if (feedback != null)
          TextButton.icon(
            onPressed: () {
              Navigator.pop(dialogContext);
              openFeedback(context, feedback.drafts);
            },
            icon: const Icon(Icons.feedback_outlined),
            label: const Text('Feedback'),
          ),
        TextButton.icon(
          onPressed: () {
            Navigator.pop(dialogContext);
            showAppWalkthroughs(context);
          },
          icon: const Icon(Icons.play_circle_outline),
          label: const Text('Sample walkthroughs'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}

/// Hover on desktop; tap, keyboard-activate or use a screen reader for details.
class HelpIcon extends StatelessWidget {
  final String title;
  final String message;
  final List<HelpSection> sections;
  const HelpIcon({
    super.key,
    required this.title,
    required this.message,
    this.sections = const [],
  });
  @override
  Widget build(BuildContext context) => Tooltip(
    message: message,
    excludeFromSemantics: true,
    triggerMode: TooltipTriggerMode.manual,
    waitDuration: const Duration(milliseconds: 400),
    showDuration: const Duration(seconds: 20),
    constraints: const BoxConstraints(maxWidth: 320),
    margin: const EdgeInsets.symmetric(horizontal: 16),
    child: Semantics(
      label: '$title information',
      child: IconButton(
        icon: const Icon(Icons.info_outline, size: 21),
        onPressed: () => showContextHelp(
          context,
          title: title,
          message: message,
          sections: sections,
        ),
      ),
    ),
  );
}

class HelpHeading extends StatelessWidget {
  final String title;
  final String message;
  final List<HelpSection> sections;
  final TextStyle? style;
  const HelpHeading({
    super.key,
    required this.title,
    required this.message,
    this.sections = const [],
    this.style,
  });
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          title,
          style: style ?? Theme.of(context).textTheme.titleLarge,
        ),
      ),
      HelpIcon(title: title, message: message, sections: sections),
    ],
  );
}
