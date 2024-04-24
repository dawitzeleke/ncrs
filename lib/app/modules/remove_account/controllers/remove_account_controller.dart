import 'package:ecis/app/modules/remove_account/model/removal_reasons.dart';


import 'package:flutter/material.dart';


import 'package:get/get.dart';


class RemoveAccountController extends GetxController {

  var showTextField = false.obs;


  var selectedValue = "No longer needed".obs;


  var selectedValueId = "".obs;


  List<DropdownMenuItem<String>> items = [

    DropdownMenuItem<String>(

      value: 'No longer needed'.tr,

      child: Text('No longer needed'.tr),

    ),


    DropdownMenuItem<String>(

      value: 'Privacy concern'.tr,

      child: Text('Privacy concern'.tr),

    ),


    DropdownMenuItem<String>(

      value: 'Account security concerns'.tr,

      child: Text('Account security concerns'.tr),

    ),


    DropdownMenuItem<String>(

      value: 'Too many notifications'.tr,

      child: Text('Too many notifications'.tr),

    ),


    DropdownMenuItem<String>(

      value: 'Difficulty using the app'.tr,

      child: Text('Difficulty using the app'.tr),

    ),


    DropdownMenuItem<String>(

      value: 'Other'.tr,

      child: Text('Other'.tr),

    ),


    // Add more options as needed

  ];


  RxList<DropdownMenuItem<AccountRemovalReason>> dropdownItems =

      RxList<DropdownMenuItem<AccountRemovalReason>>();

}

