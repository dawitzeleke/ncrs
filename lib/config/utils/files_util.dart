import 'dart:io';
import 'dart:math';


class FilesUtil {
  static Future<String> getFileSize(String filepath, int decimals) async {
    var file = File(filepath);
    int bytes = await file.length();
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB", "PB", "EB", "ZB", "YB"];
    var i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
  }

  static bool isFileLargerThan(String filepath, int sizeInmB) {
    File file = File(filepath);
    int fileSizeInBytes = file.lengthSync();
    double fileSizeInMB = fileSizeInBytes / (1024 * 1024);

    if (fileSizeInMB > sizeInmB) {
      return true;
    } else {
      return false;
    }
  }


  static String byteToString(int bytes, int decimals) {
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB", "PB", "EB", "ZB", "YB"];
    var i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
  }

  static bool isFileImage(String filepath) {
    bool isFileImage = false;

    try {
      String fileType = filepath
          .split('.')
          .last
          .toLowerCase();

      if (fileType == 'jpg' || fileType == 'png' || fileType == 'jpeg') {
        isFileImage = true;
      }
      // ignore: empty_catches
    } catch (e) {}

    return isFileImage;
  }

  static isNetworkImage(String filepath) {
    bool isNetworkImage = false;

    try {
      String fileType = filepath
          .split('.')
          .last
          .toLowerCase();

      if (fileType == 'jpg' || fileType == 'png' || fileType == 'jpeg') {
        isNetworkImage = true;
      }
      // ignore: empty_catches
    } catch (e) {}

    return isNetworkImage;
  }

}
