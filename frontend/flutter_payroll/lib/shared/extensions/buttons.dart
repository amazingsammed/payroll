import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../ui/spinner.dart';
import '../widgets/button_c.dart';


extension LoadingElevatedButtonExtension on ElevatedButton {
  Widget withLoading({RxBool? loading, Icon? icon, String? text}) {
    var loadState = loading ?? RxBool(false);

    assert(icon == null && text == null || icon != null && text != null,
        'ElevatedButton must have both icon and label, or neither.');

    if (icon != null) {
      return Obx(() => loadState.value
          ? ElevatedButton.icon(
              onPressed: null,
              label: Text(text ?? ''),
              icon: const Spinner(
                size: SpinnerSize.sm,
              ),
            )
          : this);
    }
    return Obx(() => loadState.value
        ? const SizedBox(
      height: 100,
          width: 100,
          child: ElevatedButton(
              onPressed: null,
              child: Spinner(
                size: SpinnerSize.sm,
              ),
            ),
        )
        : this);
  }
}


extension LoadingPrimaryButton on PrimaryButton{
  Widget withLoading({RxBool? loading, String? text}) {
    var loadState = loading ?? RxBool(false);

    return Obx(() => loadState.value
        ? const SizedBox(
      height: 50,
      width: 100,
          child: ElevatedButton(
                onPressed: null,
                child: SizedBox( width: 30,height:30,child: CircularProgressIndicator()),
              ),
        )
        : this);
  }
}
