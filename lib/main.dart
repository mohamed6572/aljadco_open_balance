import 'dart:io';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';

import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:aljadco_open_balance/view/login_feture/repository/login_repositroy.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/repository/invoice_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/theme/theme.dart';
import 'package:aljadco_open_balance/view/login_feture/login_form.dart';
import 'package:aljadco_open_balance/view/home_feture/home_view.dart';
import 'package:window_size/window_size.dart';
import 'Bloc_Observer.dart';
import 'core/local_service/local_service.dart';
import 'core/network/local/casheHelper.dart';
import 'core/network/local/connectivty_service.dart';
import 'core/shorebird_helper/cubit/update_cubit.dart';
import 'core/utils/printer_feature/printer_feature.dart';
import 'core/utils/utils.dart';
import 'view/base_url_feature/base_url_feature.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  await GetStorage.init();
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    setWindowTitle('Aljadco ERP');
    setWindowMinSize(const Size(1230.0, 720));
  }
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.dumpErrorToConsole(details);
    // Optionally log to a file or remote service
  };
  var userData = await AuthLocalDataSource.getUser(boxName: 'user');
  var allowToUpdate =
      await AuthLocalDataSource.getUser(boxName: 'allowToUpdateBox');
  var baseUrl = await AuthLocalDataSource.getUser(boxName: 'base_url');
  var res_code = await AuthLocalDataSource.getUser(boxName: 'c_code');
  var branchMap = await AuthLocalDataSource.getUser(boxName: 'branchId');
  if (branchMap != null) {
    BrId = branchMap['branchId'] as int;

    print('branchMap ${BrId}');
  }
  var IfInvoideApprove =
      await AuthLocalDataSource.getUser(boxName: 'if_invoice_approve');
  if (IfInvoideApprove != null) {
    IfInvoideApproved = IfInvoideApprove['if_invoice_approve'] as bool;

    print('IfInvoideApprove ${IfInvoideApproved}');
  }
  if (allowToUpdate != null) {
    Utils.allowToUpdate = allowToUpdate['allowToUpdate'] as bool;

    print('allowToUpdate ${Utils.allowToUpdate}');
  }
  if (baseUrl != null) {
    Utils.base_url = baseUrl['base_url'] as String;

    print('base ${Utils.base_url}');
  }
  if (res_code != null) {
    Utils.code = res_code['code'] as String;
  }

  runApp(MyApp(userLogedIn: userData != null ? true : false));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.userLogedIn});

  final bool userLogedIn;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ConnectivityService connectivityService = ConnectivityService();

  // Future<void> getAppVersions() async {
  //   var version = await testRequestWithToken(context,code);
  //
  //   print('++----------------------------------------' + version['AppVersion']);
  //   //context.read<UpdateCubit>().checkForUpdate();
  //   checkForUpdateUtils(context, version['AppVersion']!);
  // }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    //   if(!Platform.isWindows)
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   getAppVersions();
    // });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => LocaleCubit(),
            ),
            BlocProvider(
              create: (context) =>
                  LoginCubit(LoginRepository(dioService: DioService()))
                    ..getUserData(),
            ),

            BlocProvider(
              create: (context) => PrinterCubit(),
            ),
            BlocProvider(
              create: (context) =>
                  InvoiceCubit(InvoiceRepository(dioService: DioService()))..getInvoiceInit()..getOpenBalanceInit(),
            ),

            BlocProvider<UpdateCubit>(create: (_) => UpdateCubit()),


          ],
          child: BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return StreamBuilder<bool>(
                stream: ConnectivityService().connectionChange,
                builder: (context, snapshot) {
                  bool isConnected =
                      snapshot.data ?? ConnectivityService().hasConnection;

                  return MaterialApp(
                    title: 'Invoice App',
                    navigatorKey: navigatorKey,

                    darkTheme: ThemeManager.darkTheme,
                    // Your dark theme that uses ScreenUtil
                    theme: ThemeManager.lightTheme,
                    // Your light theme
                    debugShowCheckedModeBanner: false,
                    locale: locale,
                    supportedLocales: const [
                      Locale('en', ''), // English
                      Locale('ar', ''), // Arabic
                    ],
                    localizationsDelegates: const [
                      AppLocalizations.delegate,
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    localeResolutionCallback: (locale, supportedLocales) {
                      for (var supportedLocale in supportedLocales) {
                        if (supportedLocale.languageCode ==
                            locale?.languageCode) {
                          return supportedLocale;
                        }
                      }
                      return supportedLocales.first;
                    },
                    home: (Utils.base_url == ''
                        ? BaseUrlFeature()
                        : widget.userLogedIn
                            ? HomeView()

                            // PrinterScreen()
                            : LoginForm()),

                    //  home:CustomTable(),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
