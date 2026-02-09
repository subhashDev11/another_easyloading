import 'package:flutter/material.dart';
import 'package:another_easyloading/another_easyloading.dart';

class CustomAnimation extends CustomLoadingAnimation {
  @override
  Widget buildWidget(
    Widget child,
    AnimationController controller,
    AlignmentGeometry alignment,
  ) {
    return Opacity(
      opacity: controller.value,
      child: RotationTransition(
        turns: controller,
        child: child,
      ),
    );
  }
}
