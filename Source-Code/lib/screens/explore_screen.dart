import 'package:material_ui/material_ui.dart';

import '../data/heritage_sites_data.dart';

/// Offline heritage site explorer tab (completed in Milestone M5).
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: heritageSitesData.length,
      itemBuilder: (context, index) {
        final site = heritageSitesData[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Card(
            child: ListTile(
              leading: Icon(site.category.icon),
              title: Text(site.name),
              subtitle: Text('${site.location} • ${site.era}'),
            ),
          ),
        );
      },
    );
  }
}
