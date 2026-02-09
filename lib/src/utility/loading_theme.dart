import 'package:flutter/material.dart';
import 'another_loading_container.dart';
import 'package:another_easyloading/src/animations/animation.dart';
import 'package:another_easyloading/src/animations/opacity_animation.dart';
import 'package:another_easyloading/src/animations/offset_animation.dart';
import 'package:another_easyloading/src/animations/scale_animation.dart';
import 'enums.dart';

class AnotherEasyLoadingTheme {
  /// Colors
  static Color get indicatorColor => _getColor(Colors.black, Colors.white);
  static Color get progressColor => _getColor(Colors.black, Colors.white);
  static Color get backgroundColor => _getBackgroundColor(
      AnotherEasyLoading.instance.backgroundColor ?? Colors.white,
      Colors.black.withValues(alpha: 0.9));
  static Color get textColor => _getColor(Colors.black, Colors.white);
  static Color get successContainerColor =>
      AnotherEasyLoading.instance.successContainerColor ?? Colors.green;
  static Color get errorContainerColor =>
      AnotherEasyLoading.instance.errorContainerColor ?? Colors.red;
  static Color get infoContainerColor =>
      AnotherEasyLoading.instance.infoContainerColor ?? Colors.blue;
  static Color get warningContainerColor =>
      AnotherEasyLoading.instance.warningContainerColor ?? Colors.orange;

  /// Box Shadow
  static List<BoxShadow>? get boxShadow =>
      AnotherEasyLoading.instance.loadingStyle == LoadingStyle.custom
          ? AnotherEasyLoading.instance.boxShadow
          : null;

  /// Mask Color
  static Color maskColor(MaskType? maskType) {
    maskType ??= AnotherEasyLoading.instance.maskType;
    return maskType == MaskType.custom
        ? AnotherEasyLoading.instance.maskColor!
        : maskType == MaskType.black
            ? Colors.black.withValues(alpha: 0.5)
            : Colors.transparent;
  }

  /// Loading Animation
  static CustomLoadingAnimation get loadingAnimation {
    switch (AnotherEasyLoading.instance.animationStyle) {
      case LoadingAnimationStyle.custom:
        return AnotherEasyLoading.instance.customAnimation!;
      case LoadingAnimationStyle.offset:
        return OffsetAnimation();
      case LoadingAnimationStyle.scale:
        return ScaleAnimation();
      default:
        return OpacityAnimation();
    }
  }

  /// Other Properties
  static double get fontSize => AnotherEasyLoading.instance.fontSize;
  static double get indicatorSize => AnotherEasyLoading.instance.indicatorSize;
  static double get progressWidth => AnotherEasyLoading.instance.progressWidth;
  static double get lineWidth => AnotherEasyLoading.instance.lineWidth;
  static IndicatorType get indicatorType => AnotherEasyLoading.instance.indicatorType;
  static Position get position => AnotherEasyLoading.instance.position;
  static Duration get displayDuration => AnotherEasyLoading.instance.displayDuration;
  static Duration get animationDuration =>
      AnotherEasyLoading.instance.animationDuration;
  static EdgeInsets get contentPadding => AnotherEasyLoading.instance.contentPadding;
  static EdgeInsets get textPadding => AnotherEasyLoading.instance.textPadding;
  static TextAlign get textAlign => AnotherEasyLoading.instance.textAlign;
  static TextStyle? get textStyle => AnotherEasyLoading.instance.textStyle;
  static double get radius => AnotherEasyLoading.instance.radius;
  static bool? get dismissOnTap => AnotherEasyLoading.instance.dismissOnTap;

  /// Determines if user interactions are ignored
  static bool ignoring(MaskType? maskType) {
    maskType ??= AnotherEasyLoading.instance.maskType;
    return AnotherEasyLoading.instance.userInteractions ?? (maskType == MaskType.none);
  }

  /// Alignment based on position
  static AlignmentGeometry alignment(Position position) {
    return position == Position.bottom
        ? AlignmentDirectional.bottomCenter
        : (position == Position.top
            ? AlignmentDirectional.topCenter
            : AlignmentDirectional.center);
  }

  /// Helper function to get the color based on the loading style
  static Color _getColor(Color light, Color dark) {
    return AnotherEasyLoading.instance.loadingStyle == LoadingStyle.custom
        ? AnotherEasyLoading.instance.textColor!
        : AnotherEasyLoading.instance.loadingStyle == LoadingStyle.dark
            ? dark
            : light;
  }

  static Color _getBackgroundColor(Color light, Color dark) {
    return AnotherEasyLoading.instance.loadingStyle == LoadingStyle.custom
        ? AnotherEasyLoading.instance.backgroundColor!
        : AnotherEasyLoading.instance.loadingStyle == LoadingStyle.dark
            ? dark
            : light;
  }
}
