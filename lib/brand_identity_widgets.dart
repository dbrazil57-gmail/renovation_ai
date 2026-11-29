import 'package:material_ui/material_ui.dart';

import 'app_brand.dart';
import 'brand_mark.dart';

class AppBrandHeader extends StatelessWidget {
  final double markSize;
  const AppBrandHeader({super.key, required this.markSize});
  @override
  Widget build(BuildContext context) => Row(
    children: [
      ExcludeSemantics(
        child: SizedBox(
          width: markSize,
          height: markSize,
          child: const CustomPaint(painter: AppBrandGlyphPainter()),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: SizedBox(
          height: 44,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DefaultTextStyle.merge(
                  style: const TextStyle(
                    color: brandWhite,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  child: const AppBrandWordmark(),
                ),
                const SizedBox(height: 2),
                const Text(
                  appDescriptor,
                  style: TextStyle(
                    color: brandEucalyptus,
                    fontSize: 9,
                    letterSpacing: 1.3,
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

class AppBrandSignature extends StatelessWidget {
  final bool compact;
  const AppBrandSignature({super.key, this.compact = false});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(compact ? 16 : 22),
    decoration: BoxDecoration(
      color: brandForest,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(
          child: SizedBox(
            width: compact ? 112 : 152,
            height: compact ? 98 : 132,
            child: const CustomPaint(painter: AppBrandGlyphPainter()),
          ),
        ),
        const SizedBox(height: 16),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: DefaultTextStyle.merge(
            style: TextStyle(
              color: brandWhite,
              fontSize: compact ? 28 : 32,
              fontWeight: FontWeight.w600,
            ),
            child: const AppBrandWordmark(),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          appDescriptor,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: brandWhite,
            fontSize: 11,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 16),
        const SizedBox(width: 96, child: Divider(color: brandEucalyptus)),
        const SizedBox(height: 10),
        Text(
          appTagline,
          textAlign: TextAlign.center,
          style: TextStyle(color: brandWhite, fontSize: compact ? 14 : 16),
        ),
        const SizedBox(height: 8),
        const Text(
          appDescription,
          textAlign: TextAlign.center,
          style: TextStyle(color: Color(0xFFC4CDBF), fontSize: 12),
        ),
      ],
    ),
  );
}

Future<void> showAppBrandAbout(BuildContext context) => showDialog<void>(
  context: context,
  builder: (context) => AlertDialog(
    title: const Text('About $appName'),
    titleTextStyle: Theme.of(context).textTheme.titleMedium
        ?.copyWith(fontWeight: FontWeight.bold),
    scrollable: true,
    content: const SizedBox(width: 380, child: AppBrandSignature()),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Close'),
      ),
    ],
  ),
);

class AppBrandAboutCard extends StatelessWidget {
  const AppBrandAboutCard({super.key});
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      minVerticalPadding: 8,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(7),
        child: ColoredBox(
          color: brandForest,
          child: SizedBox.square(
            dimension: 27,
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: const ExcludeSemantics(
                child: CustomPaint(painter: AppBrandGlyphPainter()),
              ),
            ),
          ),
        ),
      ),
      title: const Text('About $appName'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => showAppBrandAbout(context),
    ),
  );
}
