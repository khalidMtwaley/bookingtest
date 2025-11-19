import 'package:bookingtest/core/services/injection_container.dart';
import 'package:bookingtest/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:bookingtest/features/booking/presentation/cubit/booking_cubit.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_cubit.dart';
import 'package:bookingtest/features/classes/presentation/cubit/classes_cubit.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/routes/app_routers_import.dart';
import 'core/routes/routes_name.dart';
import 'core/theme/style.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:country_picker/country_picker.dart';

class Bookingtest extends StatefulWidget {
  const Bookingtest({super.key});

  static void setMyAppState(BuildContext context) async {
    _BookingtestState? state = context
        .findAncestorStateOfType<_BookingtestState>();
    state?.setMyAppState();
  }

  @override
  State<Bookingtest> createState() => _BookingtestState();
}

class _BookingtestState extends State<Bookingtest> {
  void setMyAppState() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => sl<AuthCubit>()),
            BlocProvider(create: (context) => sl<BookingCubit>()),
            BlocProvider(create: (context) => sl<BusinessCubit>()..loadBusinesses()),
            BlocProvider(create: (context) => sl<ClassesCubit>()),
          ],
          child: MaterialApp(
            localizationsDelegates: [
              ...context.localizationDelegates,
              CountryLocalizations.delegate,
            ],
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            theme: appThemeData(context),
            builder: BotToastInit(),
            navigatorObservers: [BotToastNavigatorObserver()],
            initialRoute: RoutesName.loginScreen,
            onGenerateRoute: AppRouters.onGenerateRoute,
            navigatorKey: AppRouters.navigatorKey,
          ),
        );
      },
    );
  }
}
