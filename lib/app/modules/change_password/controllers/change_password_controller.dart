import 'package:ecis/app/data/graphql_common_api.dart';


import 'package:flutter/material.dart';


import 'package:get/get.dart';


class ChangePasswordController extends GetxController {

  final GlobalKey<FormState> updatePasswordKey = GlobalKey<FormState>();


  GraphQLCommonApi graphQLCommonApiordercancel = GraphQLCommonApi();


  late TextEditingController oldPasswordController = TextEditingController();

  late TextEditingController newPasswordController = TextEditingController();

  late TextEditingController confirmnewPasswordController =
      TextEditingController();

}

