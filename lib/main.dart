// ignore_for_file: non_constant_identifier_names

import 'package:bot_toast/bot_toast.dart';
import 'package:ecis/app/app_language/translations.dart';
import 'package:ecis/config/utils/lang_util.dart';

import 'package:ecis/config/utils/prefrence_utility.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:sizer/sizer.dart';

import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:upgrader/upgrader.dart';

import 'app/routes/app_pages.dart';

import 'services/graphql_conf.dart';

GraphQLConfiguration graphQLConfiguration = GraphQLConfiguration();
late String selectedLocale;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await PreferenceUtils.init();
  selectedLocale = LanUtil.getSelecctedLanguage();
  await Future<void>.delayed(const Duration(milliseconds: 5000));

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => GraphQLProvider(
        client: GraphQLConfiguration().client,
        child: UpgradeAlert(
          child: GetMaterialApp(
            builder: BotToastInit(),
            navigatorObservers: [BotToastNavigatorObserver()],
            debugShowCheckedModeBanner: false,
            theme: ThemeData(primaryColor: Colors.white),
            title: "Ethiopia Corruption Information System (ECIS)",
            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,
            translations: MainTranslations(),
            locale: Locale(
              selectedLocale,
            ),
          ),
        ),
      ),
    );
  }
}
