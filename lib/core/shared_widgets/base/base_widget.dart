import 'package:flutter/material.dart';

import 'once_future_builder.dart';

class BaseWidget extends StatelessWidget {
  final Function? initFunction;
  final PreferredSizeWidget? appBar;
  final Widget? body;
  final Widget? bottomWidget;
  final Widget? floatingActionButton;
  final Color? backgroundColor;

  const BaseWidget({
    super.key,
    this.initFunction,
    this.appBar,
    this.body,
    this.bottomWidget,
    this.floatingActionButton,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return OnceFutureBuilder(
      future: () async {
        if (initFunction != null) {
          initFunction!();
        }
      },
      builder: (context, snapshot) {
        return SafeArea(
          top: false,
          bottom: false,
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: backgroundColor,
            extendBody: true,
            appBar: appBar,
            body: body,
            bottomNavigationBar: bottomWidget,
            floatingActionButton: floatingActionButton,
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          ),
        );
      },
    );
  }
}
