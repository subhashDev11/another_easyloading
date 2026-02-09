import 'package:flutter/material.dart';
import 'package:another_easyloading/src/utility/another_loading_container.dart';
import './overlay_entry.dart';

class LoadingWidget extends StatefulWidget {
  final Widget? child;

  const LoadingWidget({
    super.key,
    required this.child,
  }) : assert(child != null);

  @override
  _LoadingWidgetState createState() => _LoadingWidgetState();
}

class _LoadingWidgetState extends State<LoadingWidget> {
  late AnotherEasyLoadingOverlayEntry _overlayEntry;

  @override
  void initState() {
    super.initState();
    _overlayEntry = AnotherEasyLoadingOverlayEntry(
        builder: (BuildContext context) => ExcludeFocus(
                child: ExcludeSemantics(
              child: Material(
                type: MaterialType.transparency,
                child: AnotherEasyLoading.instance.w ?? const SizedBox.shrink(),
              ),
            )));
    AnotherEasyLoading.instance.overlayEntry = _overlayEntry;
  }

  @override
  void dispose() {
    AnotherEasyLoading.instance.overlayEntry = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Overlay(
      initialEntries: [
        AnotherEasyLoadingOverlayEntry(
          builder: (BuildContext context) {
            return widget.child ?? const SizedBox.shrink();
          },
        ),
        _overlayEntry,
      ],
    );
  }
}
