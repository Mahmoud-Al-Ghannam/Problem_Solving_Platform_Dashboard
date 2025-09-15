import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'enums.dart';

Future<void> showConfirmDialog({
  required BuildContext context,
  required Widget title,
  Widget? content,
  FutureOr<void> Function()? onConfirm,
}) async {
  await showMessageDialog(
    context: context,
    title: title,
    content: content,
    actions: [
      TextButton(
        onPressed: () async {
          Navigator.of(context).pop();
          await onConfirm?.call();
        },
        child: Text("Yes"),
      ),
      TextButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: Text("No"),
      ),
    ],
  );
}

Future<void> exceptionHandler(
  BuildContext context,
  FutureOr<void> Function() func,
) async {
  try {
    await func.call();
  } on DioException catch (ex) {
    showDioExceptionDialog(context: context, ex: ex);
  } catch (ex) {
    showExceptionDialog(context: context, ex: ex);
  }

  return Future.delayed(Duration());
}

Future<void> showMessageDialog({
  required BuildContext context,
  required Widget title,
  Widget? content,
  List<Widget>? actions,
}) async {
  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(title: title, content: content, actions: actions);
    },
  );
}

Future<void> showDioExceptionDialog({
  required BuildContext context,
  required DioException ex,
}) async {
  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        title: Text("Request Error"),
        content: Text(ex.response?.data.toString() ?? ex.toString()),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("Ok"),
          ),
        ],
      );
    },
  );
}

Future<void> showExceptionDialog({
  required BuildContext context,
  required Object ex,
}) async {
  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        title: Text("Error"),
        content: Text(ex.toString()),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("Ok"),
          ),
        ],
      );
    },
  );
}

String formatDateTime(DateTime datetime, String format) {
  format = format.replaceAll("YYYY", datetime.year.toString());
  format = format.replaceAll("MM", datetime.month.toString());
  format = format.replaceAll("dd", datetime.day.toString());
  format = format.replaceAll("hh", datetime.hour.toString());
  format = format.replaceAll("mm", datetime.minute.toString());
  format = format.replaceAll("ss", datetime.second.toString());

  return format;
}

Future<List<File>?> pickTextFiles() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.any,
    allowMultiple: true,
    allowedExtensions: ['txt'],
  );

  if (result == null) return null;

  return result.paths.map((path) => File(path!)).toList();
}

Future<List<String>> readTextFiles(List<File> files) async {
  var futureStrings = files.where((f) => f.path.endsWith(".txt")).map((f) async {
    return await f.readAsString();
  }).toList();
  
  List<String> strings = [];
  for (var future in futureStrings) {
    strings.add(await future);
  }
  
  return strings;
}

Future<List<String>> pickAndReadTextFiles() async {
  return await readTextFiles(await pickTextFiles() ?? []);
}

Future<File?> pickImageFile() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.image,
    allowedExtensions: ['jpg', 'png'],
  );

  if (result == null) return null;
  return File(result.files.single.path!);
}

String getErrorFromDioException(DioException e) {
  String error = "";
  if (e.response == null) return e.message.toString();

  if (e.response!.statusCode == 400) {
    Map<String, dynamic> data = e.response!.data;
    if (data.containsKey("message")) {
      error = '${data["message"]}';
    } else {
      error = '${e}';
    }
  } else {
    error = '${e}';
  }

  return error;
}
