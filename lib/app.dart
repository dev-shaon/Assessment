import 'package:assessment/core/theme/app_colors.dart';
import 'package:assessment/features/notices/presentation/screens/notice_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const NoticeScreen()),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.cFFFFFF,
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.cFFFFFF,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
            ),
          ),
          routerConfig: appRouter,
        );
      },
    );
  }
}
