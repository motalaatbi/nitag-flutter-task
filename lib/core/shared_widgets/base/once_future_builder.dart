import 'package:flutter/widgets.dart';

typedef GetFuture<T> = Future<T> Function();

class OnceFutureBuilder<T> extends StatefulWidget {
  final GetFuture<T>? future;
  final AsyncWidgetBuilder<T>? builder;

  const OnceFutureBuilder({super.key, this.future, this.builder});

  @override
  State<OnceFutureBuilder<T>> createState() => _OnceFutureBuilderState<T>();
}

class _OnceFutureBuilderState<T> extends State<OnceFutureBuilder<T>> {
  Future<T>? _future;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.future != null && _future == null && mounted) {
        setState(() {
          _future = widget.future!();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: widget.builder ?? (_, __) => const SizedBox(),
    );
  }
}
