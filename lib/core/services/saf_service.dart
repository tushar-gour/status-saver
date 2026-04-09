import 'package:file_picker/file_picker.dart';

class SafService {
  const SafService();

  Future<String?> pickStatusFolder() async {
    final String? path = await FilePicker.getDirectoryPath(
      dialogTitle: 'Select WhatsApp .Statuses folder',
      lockParentWindow: true,
    );
    return path;
  }
}
