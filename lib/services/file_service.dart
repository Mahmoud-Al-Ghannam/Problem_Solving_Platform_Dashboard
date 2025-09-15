import 'dart:io';

import 'package:file_picker/file_picker.dart';

class FileService {
  Future<List<File>> pickFiles(FileType fileType) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: fileType,
      allowMultiple: true,
    );
    return result?.files.map((pf) => File(pf.path!)).toList() ?? [];
  }

  Future<List<File>> pickTextFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ["txt"],
      allowMultiple: true,
    );
    return result?.files.map((pf) => File(pf.path!)).toList() ?? [];
  }

  Future<List<String>> readContentOfTextFiles(List<File> files) async {
    List<String> contents = [];
    for (File file in files) {
      String content = await file.readAsString();
      contents.add(content);
    }
    return contents;
  }

  Future<List<String>> pickAndReadTextFiles() async {
    List<File> files = await pickTextFiles();
    return await readContentOfTextFiles(files);
  }
}
