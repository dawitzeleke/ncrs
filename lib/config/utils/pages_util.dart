import 'package:ecis/config/utils/exceptions.dart';
import 'package:flutter/material.dart';

class PagesUtil {
  static String removeSpecialChars(String text) {
    return text.replaceAll(RegExp('[^A-Za-z0-9]'), '');
  }

  static bool isValidUrl(String url) {
    final RegExp urlRegExp = RegExp(
        r"^(http(s)?:\/\/.)[-a-zA-Z0-9@:%._\+~#=]{2,256}\.[a-z]{2,6}\b([-a-zA-Z0-9@:%_\+.~#?&//=]*)$");
    return urlRegExp.hasMatch(url);
  }

  static bool validatePassword(String password) {
    String pattern =
        r'^(?=.*[0-9])(?=.*[a-zA-Z])(?=.*[@$!%*?&])[a-zA-Z0-9@$!%*?&]{10,}$';
    RegExp regExp = RegExp(pattern);
    return regExp.hasMatch(password);
  }

  static bool isValidEmail(String email) {
    String pattern = r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(email);
  }

  static bool isPhoneValidEthiopian(String text) {
    // Remove any non-digit characters from the input text
    text = text.replaceAll(RegExp(r'\D'), '');

    if (text.startsWith('09') && text.length == 10) {
      return true;
    }

    if (text.startsWith('9') && text.length == 9) {
      return true;
    }

    if (text.startsWith('+251') && text.length == 9) {
      return true;
    }

    if (text.startsWith('251') && text.length == 12) {
      return true;
    }

    return false;
  }

  static String formatPhoneNumber(String text) {
    ///VALIDATE PHONE NUMBER FIRST
    if (!isPhoneValidEthiopian(text)) {
      throw PhoneNumberValidationError();
    }

    String formattedPhoneNumber = "";

    if (text.length == 13) {
      formattedPhoneNumber = text;
    }

    if (text.length == 12) {
      formattedPhoneNumber = '+$text';
    }

    if (text.length == 10) {
      formattedPhoneNumber = '+251${text.substring(1)}';
    }

    if (text.length == 9) {
      formattedPhoneNumber = '+251$text';
    }

    return formattedPhoneNumber;
  }

  static void hideKeyboard(BuildContext context) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus) {
      currentFocus.unfocus();
    }
  }

  static String getHumanReadableDifference(DateTime dateTime) {
    // Get the current date and time
    DateTime now = DateTime.now();

    // Calculate the difference between the current date and the given date
    Duration difference = now.difference(dateTime);

    // Check if the difference is negative
    if (difference.isNegative) {
      return 'in the future';
    }

    // Format the duration as a string based on the difference in days
    if (difference.inDays >= 365) {
      int years = (difference.inDays / 365).floor();
      return '$years year${years > 1 ? 's' : ''} ago';
    } else if (difference.inDays >= 30) {
      int months = (difference.inDays / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    } else if (difference.inDays >= 1) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    }

    // Format the duration as a string based on the difference in hours
    if (difference.inHours >= 1) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    }

    // Format the duration as a string based on the difference in minutes
    if (difference.inMinutes >= 1) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    }

    // If the difference is less than a minute, return 'just now'
    return 'just now';
  }

  static String safeParse({required String Function() toParse}) {
    try {
      return toParse();
    } catch (e) {
      return "null";
    }
  }
}
