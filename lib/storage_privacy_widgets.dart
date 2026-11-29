import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'store.dart';
import 'context_help.dart';

class StoragePrivacyCard extends StatelessWidget {
  final RenovisionStore store;
  const StoragePrivacyCard({super.key, required this.store});

  String get _location => kIsWeb
      ? 'Browser: ${Uri.base.origin}\nProject data and photos: this Chrome/browser profile’s IndexedDB storage.'
      : 'Project data: ${store.records.path ?? 'app-private data folder'}\nPhotos and designs: ${store.photos.path ?? 'app-private photo store'}';

  @override
  Widget build(BuildContext context) => Card(
    child: ExpansionTile(
      key: const ValueKey('storage-privacy-details'),
      leading: const Icon(Icons.folder_outlined),
      title: const Text('Storage and privacy'),
      subtitle: const Text('Locations, backups and protection'),
      childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HelpContent(
          sections: [
            HelpSection('On this device', _location),
            const HelpSection(
              'Portable files',
              'Save project keeps your working file. Save project as chooses another location or makes a normal extra copy. Both contain the same rooms, photos, designs and saved choices.\n\nIf your browser downloads files, its Downloads setting controls the folder. App-local saving stays in the app/browser store.',
            ),
            const HelpSection(
              'Optional exported-copy protection',
              'Normal .renovision.json files are readable project copies. Advanced encrypted export protects only the exported .renovision file.\n\nIt does not encrypt or remove local photos, local project records or any existing plain copies. Passwords and AI keys are excluded from project exports.',
            ),
            HelpSection(
              'Local data and AI key',
              'Local photos and project records do not yet have an app-level encryption layer. ${kIsWeb ? 'Remembered API keys use a separate encrypted vault in this browser/profile/address.' : 'On Android, remembered API keys are encrypted with Android Keystore.'}',
            ),
            const HelpSection(
              'Cloud AI',
              'Analysis and generation send selected images and your brief to the connected AI after confirmation. Live video stays on the device. Manual AI handoff is also available.',
            ),
            if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android)
              const HelpSection(
                'Uninstalling',
                'A normal uninstall removes private projects, photos, designs, settings, saved keys and the local Free allowance. Automatic Android cloud backup and device transfer are disabled.\n\nExport a project file first if you want to keep it. Exported or shared files, gallery originals and provider copies are separate and are not deleted by uninstalling.',
              ),
          ],
        ),
        TextButton.icon(
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: _location));
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  persist: false,
                  content: Text('Storage location details copied.'),
                ),
              );
            }
          },
          icon: const Icon(Icons.copy_outlined),
          label: const Text('Copy storage locations'),
        ),
      ],
    ),
  );
}
