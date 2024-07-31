import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> checkConnection() async {
  final connectivityResult = await Connectivity().checkConnectivity();
  if (connectivityResult == ConnectivityResult.none) {
    //  prevent from navigating into the next page
  } else {
    //  allow navigation
  }
}

void openPhoneCaller(String phoneNumber) async {
  final phoneNumberString = 'tel:$phoneNumber';
  Uri uri = Uri.parse(phoneNumberString);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    throw 'Could not launch $uri';
  }
}

void openLink(String map) async {
  Uri uri = Uri.parse(map);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    throw 'Could not launch $uri';
  }
}
