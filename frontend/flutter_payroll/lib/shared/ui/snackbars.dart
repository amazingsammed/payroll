import 'package:flutter/material.dart';
import 'package:get/get.dart';


Future<void> showErrorSnackbar({required String message}) async {
  Get
    ..closeAllSnackbars()
    ..snackbar(
      "Error",
      message,
      backgroundColor: Get.theme.colorScheme.errorContainer,
      colorText: Get.theme.colorScheme.onErrorContainer,
      shouldIconPulse: true,
      barBlur: 10,
      icon: const Icon(Icons.warning,color: Colors.white,),
      maxWidth: 500
    );
}

Future<void> showSuccessSnackbar({required String message}) async {
  Get
    ..closeAllSnackbars()
    ..snackbar(
      "Success",

      message,
      backgroundColor: Get.theme.colorScheme.primaryContainer,
      colorText: Get.theme.colorScheme.onPrimaryContainer,
      icon: const Icon(Icons.check,color: Colors.white,),
      shouldIconPulse: true,
      maxWidth: 500
    );
}

Future<void> showLoadingSnackbar({required String message, bool isPersistent = false, String title = "Loading"}) async {
  Get
    ..closeAllSnackbars()
    ..snackbar(
      title,
      message,
      backgroundColor: Get.theme.colorScheme.primaryContainer,
      colorText: Get.theme.colorScheme.onPrimaryContainer,
      showProgressIndicator: true,
      icon: const Icon(Icons.upload),
      duration: isPersistent ? const Duration(days: 365) : const Duration(seconds: 5),
      isDismissible: !isPersistent,
      shouldIconPulse: true,
    );
}
