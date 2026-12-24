import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storageService = await StorageService.create();
  runApp(MindoraApp(storageService: storageService));
}
