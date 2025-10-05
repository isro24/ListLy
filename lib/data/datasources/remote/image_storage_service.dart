import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class ImageStorageService {
  Future<String> _getPermanentDirectory() async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }


  Future<String> saveImage(File temporaryFile) async {
    try {
      final permanentDirectory = await _getPermanentDirectory();
      final fileName = basename(temporaryFile.path); 
      final newPath = join(permanentDirectory, fileName);

      final permanentFile = await temporaryFile.copy(newPath);
      
      return permanentFile.path;
    } catch (e) {
      throw Exception('Could not save image file.');
    }
  }

  Future<void> deleteImage(String? filePath) async {
    if (filePath == null || filePath.isEmpty) {
      return;
    }

    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      print('Error deleting image: $e');
    }
  }
}