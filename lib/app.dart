import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/fonts.gen.dart';
import 'core/utils/app_router.dart';
import 'core/utils/cubit_setup.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: cubits,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Nitag Flutter Task',
        theme: ThemeData(
          fontFamily: FontFamily.urbanist,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
