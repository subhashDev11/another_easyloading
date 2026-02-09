import 'dart:async';
import 'package:another_easyloading/another_easyloading.dart';
import 'package:example/enhanced_demo.dart';
import 'package:example/tutorial_demo.dart';
import 'package:example/dialog_demo.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

void main() {
  runApp(MyApp());
}

void configLoading() {
  // AnotherEasyLoading.instance
  //   ..displayDuration = const Duration(milliseconds: 2000)
  //   ..indicatorType = IndicatorType.fadingCircle
  //   ..loadingStyle = LoadingStyle.dark
  //   ..indicatorSize = 45.0
  //   ..radius = 10.0
  //   ..progressColor = Colors.yellow
  //   ..backgroundColor = Colors.green
  //   ..indicatorColor = Colors.yellow
  //   ..textColor = Colors.yellow
  //   ..maskColor = Colors.blue.withValues(alpha: 0.5)
  //   ..userInteractions = true
  //   ..dismissOnTap = false
  //   ..customAnimation = CustomAnimation();
  AnotherEasyLoading.instance
    ..userInteractions = true
    ..displayDuration = const Duration(milliseconds: 1000)
    ..indicatorType = IndicatorType.wave
    ..loadingStyle = LoadingStyle.custom
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..backgroundColor = Colors.cyan
    ..indicatorColor = Colors.white
    ..textColor = Colors.white
    ..textStyle = TextStyle(
      fontWeight: FontWeight.w900,
      fontSize: 15,
      color: Colors.white,
    );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SnackNLoad Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: _MyHomePage(title: 'SnackNLoad Example'),
      builder: AnotherEasyLoading.init(),
    );
  }
}

class _MyHomePage extends StatefulWidget {
  const _MyHomePage({this.title});

  final String? title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<_MyHomePage> {
  Timer? _timer;
  late double _progress;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((v) {
      configLoading();
      AnotherEasyLoading.addStatusCallback((status) {
        if (status == LoadingStatus.dismiss) {
          _timer?.cancel();
        }
      });
      AnotherEasyLoading.showSuccess('Use in initState');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ?? ''),
      ),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 30,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Wrap(
                runAlignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  TextButton(
                    child: Text('Dialogs'),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DialogDemoPage(),
                        ),
                      );
                    },
                  ),
                  TextButton(
                    child: Text('Tutorial'),
                    onPressed: () async {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TutorialDemoPage(),
                        ),
                      );
                    },
                  ),
                  TextButton(
                    child: Text('Enhanced V2 Demo'),
                    onPressed: () async {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EnhancedDemoPage(),
                        ),
                      );
                    },
                  ),
                  TextButton(
                    child: Text('Dismiss'),
                    onPressed: () async {
                      _timer?.cancel();
                      await AnotherEasyLoading.dismiss();
                    },
                  ),
                  TextButton(
                    child: Text('Show'),
                    onPressed: () async {
                      _timer?.cancel();
                      await AnotherEasyLoading.show(
                        status: 'loading...',
                        maskType: MaskType.black,
                        dismissOnTap: true,
                      );
                    },
                  ),
                  TextButton(
                    child: Text('Show Toast'),
                    onPressed: () {
                      _timer?.cancel();
                      AnotherEasyLoading.showToast(
                        'Toast',
                      );
                    },
                  ),
                  TextButton(
                    child: Text('Show Snackbar'),
                    onPressed: () {
                      _timer?.cancel();
                      AnotherEasyLoading.showSnackBar(
                        'Welcome in year 2025!\nMay this year will full fill your all dreams and provide you happiness moment',
                        type: MessageType.success,
                        showIcon: true,
                        position: Position.top,
                      );
                    },
                  ),
                  TextButton(
                    child: Text('Show Dialog'),
                    onPressed: () {
                      _timer?.cancel();
                      AnotherEasyLoading.showDialog(
                        title: "Hello",
                        dismissOnTap: true,
                        useAdaptive: true,
                        contentWidget: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 12,
                          ),
                          child: Text(
                              "I'm dialog content powered by AnotherEasyLoading. SnackNLoad is an flutter package published by Subhash Chandra Shukla."),
                        ),
                        actionConfigs: [
                          ActionConfig(
                            label: "OK",
                            onPressed: () {
                              print("action tap");
                            },
                          ),
                        ],
                      );
                    },
                  ),
                  TextButton(
                    child: Text('Show Success'),
                    onPressed: () async {
                      _timer?.cancel();
                      await AnotherEasyLoading.showSuccess('Great Success!');
                    },
                  ),
                  TextButton(
                    child: Text('Show Error'),
                    onPressed: () {
                      _timer?.cancel();
                      AnotherEasyLoading.showError('Failed with Error');
                    },
                  ),
                  TextButton(
                    child: Text('Show Info'),
                    onPressed: () {
                      _timer?.cancel();
                      AnotherEasyLoading.showInfo('Useful Information.');
                    },
                  ),
                  TextButton(
                    child: Text('Show Progress'),
                    onPressed: () {
                      _progress = 0;
                      _timer?.cancel();
                      _timer = Timer.periodic(const Duration(milliseconds: 100),
                          (Timer timer) {
                        AnotherEasyLoading.showProgress(_progress,
                            status: '${(_progress * 100).toStringAsFixed(0)}%');
                        _progress += 0.03;

                        if (_progress >= 1) {
                          _timer?.cancel();
                          AnotherEasyLoading.dismiss();
                        }
                      });
                    },
                  ),
                  TextButton(
                    child: Text('Show No Shadow'),
                    onPressed: () async {
                      _timer?.cancel();

                      // Save current config
                      final oldStyle = AnotherEasyLoading.instance.loadingStyle;
                      final oldMaskType = AnotherEasyLoading.instance.maskType;
                      final oldBoxShadow =
                          AnotherEasyLoading.instance.boxShadow;
                      final oldBgColor =
                          AnotherEasyLoading.instance.backgroundColor;
                      final oldTextColor =
                          AnotherEasyLoading.instance.textColor;

                      // Apply no shadow config
                      AnotherEasyLoading.instance
                        ..maskType = MaskType.custom
                        ..maskColor = Colors.black45
                        ..loadingStyle = LoadingStyle.custom
                        ..textColor = Colors.transparent
                        ..backgroundColor = Colors.transparent
                        ..indicatorColor = Colors.white
                        ..boxShadow = [] // This should remove the shadow
                        ..userInteractions = false
                        ..dismissOnTap = true; // Allow tap to dismiss for demo

                      await AnotherEasyLoading.show(status: "No Shadow");

                      // Wait for dismiss or manual dismiss
                      await Future.delayed(const Duration(seconds: 2));
                      await AnotherEasyLoading.dismiss();

                      // Restore config
                      AnotherEasyLoading.instance
                        ..loadingStyle = oldStyle
                        ..maskType = oldMaskType
                        ..boxShadow = oldBoxShadow
                        ..backgroundColor = oldBgColor
                        ..textColor = oldTextColor;
                    },
                  ),
                ],
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.all(
                  30,
                ),
                child: Column(
                  children: <Widget>[
                    Text('Style'),
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: CupertinoSegmentedControl<LoadingStyle>(
                        selectedColor: Colors.blue,
                        children: {
                          LoadingStyle.dark: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('dark'),
                          ),
                          LoadingStyle.light: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('light'),
                          ),
                          LoadingStyle.custom: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('custom'),
                          ),
                        },
                        onValueChanged: (value) {
                          AnotherEasyLoading.instance.loadingStyle = value;
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.all(
                  30,
                ),
                child: Column(
                  children: <Widget>[
                    Text('Mask Type'),
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: CupertinoSegmentedControl<MaskType>(
                        selectedColor: Colors.blue,
                        children: {
                          MaskType.none: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('none'),
                          ),
                          MaskType.clear: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('clear'),
                          ),
                          MaskType.black: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('black'),
                          ),
                          MaskType.custom: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('custom'),
                          ),
                        },
                        onValueChanged: (value) {
                          AnotherEasyLoading.instance.maskType = value;
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.all(
                  30,
                ),
                child: Column(
                  children: <Widget>[
                    Text('Toast Position'),
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: CupertinoSegmentedControl<Position>(
                        selectedColor: Colors.blue,
                        children: {
                          Position.top: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('top'),
                          ),
                          Position.center: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('center'),
                          ),
                          Position.bottom: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('bottom'),
                          ),
                        },
                        onValueChanged: (value) {
                          AnotherEasyLoading.instance.position = value;
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.all(
                  30,
                ),
                child: Column(
                  children: <Widget>[
                    Text('Animation Style'),
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: CupertinoSegmentedControl<LoadingAnimationStyle>(
                        selectedColor: Colors.blue,
                        children: {
                          LoadingAnimationStyle.opacity: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('opacity'),
                          ),
                          LoadingAnimationStyle.offset: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('offset'),
                          ),
                          LoadingAnimationStyle.scale: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('scale'),
                          ),
                          LoadingAnimationStyle.custom: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('custom'),
                          ),
                        },
                        onValueChanged: (value) {
                          AnotherEasyLoading.instance.animationStyle = value;
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.all(
                  30,
                ),
                child: Column(
                  children: <Widget>[
                    Text('IndicatorType(total: 23)'),
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: CupertinoSegmentedControl<IndicatorType>(
                        selectedColor: Colors.blue,
                        children: {
                          IndicatorType.circle: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('circle'),
                          ),
                          IndicatorType.wave: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('wave'),
                          ),
                          IndicatorType.ring: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('ring'),
                          ),
                          IndicatorType.pulse: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('pulse'),
                          ),
                          IndicatorType.cubeGrid: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('cubeGrid'),
                          ),
                          IndicatorType.threeBounce: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Text('threeBounce'),
                          ),
                        },
                        onValueChanged: (value) {
                          AnotherEasyLoading.instance.indicatorType = value;
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
