import 'dart:io';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/widgets/update_alert.dart';
import 'package:aljadco_open_balance/view/accounent_future/account_statement_feature/cubit/account_statement_cubit.dart';
import 'package:aljadco_open_balance/view/accounent_future/account_statement_feature/repository/account_statement_repository.dart';

import 'package:aljadco_open_balance/view/client_feature/cubit/client_cubit.dart';
import 'package:aljadco_open_balance/view/client_feature/repository/client_repository.dart';

import 'package:aljadco_open_balance/view/general_settings/my_tasks_feature/cubit/my_tasks_cubit.dart';
import 'package:aljadco_open_balance/view/general_settings/my_tasks_feature/repository/my_tasks_repository.dart';

import 'package:aljadco_open_balance/view/home_feture/dashboard_layout.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:aljadco_open_balance/view/login_feture/repository/login_repositroy.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/cubit/return_invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/repository/return_invoice_repository.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/repository/invoice_repository.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/repository/sale_offer_price_repository.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/cubit/sale_order_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/repository/sale_order_repository.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/offline_page_feature/view/offline_page_view.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/support/widgets/smart_assistant/cubit/smart_assistant_state.dart';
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
import 'package:screen_recorder/screen_recorder.dart';
import 'package:screenshot/screenshot.dart';
import 'package:window_size/window_size.dart';
import 'Bloc_Observer.dart';
import 'core/local_service/local_service.dart';
import 'core/network/local/casheHelper.dart';
import 'core/network/local/connectivty_service.dart';
import 'core/shorebird_helper/cubit/update_cubit.dart';
import 'core/utils/printer_feature/printer_feature.dart';
import 'core/utils/utils.dart';
import 'view/base_url_feature/base_url_feature.dart';
import 'view/settings_feature/widgets/support/widgets/smart_assistant/cubit/smart_assistant_cubit.dart';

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
              create: (context) => ReturnInvoiceCubit(
                  ReturnInvoiceRepository(dioService: DioService())),
            ),
            BlocProvider(
              create: (context) =>
                  InvoiceCubit(InvoiceRepository(dioService: DioService())),
            ),

            BlocProvider(
              create: (context) => PrinterCubit(),
            ),
            BlocProvider(
              create: (context) => SaleOfferPriceCubit(
                  SaleOfferPriceRepository(dioService: DioService())),
            ),


            BlocProvider(
              create: (context) =>
                  MyTasksCubit(repository: MyTasksRepository(dioService: DioService())),
            ),

            BlocProvider(
                create: (context) =>
                    AccountStatementCubit(AccountStatementRepository(
                      dioService: DioService(),
                    ))),


            BlocProvider(
              create: (context) => ClientCubit(ClientRepository(
                dioService: DioService(),
              )),
            ),

            BlocProvider(
              create: (context) => SaleOrderCubit(SaleOrderFeatureRepository(
                dioService: DioService(),
              )),
            ),

            BlocProvider<UpdateCubit>(create: (_) => UpdateCubit()), //  👈 NEW
            BlocProvider<SmartAssistantCubit>(create: (_) => SmartAssistantCubit()), //  👈 NEW

            //BlocProvider(create: (context) => AdvanceCubit(AdvanceRepository(dioService: DioService())),),
          ],
          child: BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              LoginCubit.get(context).getDashboardData();
              return BlocListener<SmartAssistantCubit, SmartAssistantState>(
  listener: (context, state) {
    if (state is SmartAssistantScreenshotReady)
      debugPrint('screenshot ready with ${state.imageBytes.length} bytes');
    // if (state is SmartAssistantError) {
    //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    //     content: Text(state.error),
    //     backgroundColor: Colors.red,
    //     behavior: SnackBarBehavior.floating,
    //   ));
    // }
    //
    // if (state is SmartAssistantScreenshotReady) {
    //   // dialog already closed by _closeAndRun — just push preview
    //   _openPreview(context,
    //       type: _PreviewType.screenshot,
    //       screenshotBytes: state.imageBytes,
    //       cubit: cubit);
    // }
    //
    // if (state is SmartAssistantAudioReady) {
    //   _openPreview(context,
    //       type: _PreviewType.audio,
    //       audioPath: state.path,
    //       cubit: cubit);
    // }
    //
    // if (state is SmartAssistantVideoReady) {
    //   _openPreview(context,
    //       type: _PreviewType.video,
    //       videoPath: state.path,
    //       cubit: cubit);
    // }
  },
   child: StreamBuilder<bool>(
                  stream: ConnectivityService().connectionChange,
                  builder: (context, snapshot) {
                    bool isConnected =
                        snapshot.data ?? ConnectivityService().hasConnection;

                    return MaterialApp(
                      title: 'Invoice App',
                      navigatorKey: navigatorKey,
                      builder:(context, child) {
                         final appChild = _AppUpdateListener(
                           userLogedIn: widget.userLogedIn,
                           child: child ?? const SizedBox.shrink(),
                         );
                        return  Overlay(
                          initialEntries: [
                            OverlayEntry(
                              builder: (context) => Stack(
                                children: [
                                  // ✅ Screenshot widget يغلف التطبيق فقط — بدون الـ draggable button
                                  Screenshot(
                                    controller: appScreenshotController,
                                    child:ScreenRecorder(
                                        controller: appScreenRecorderController,
                                        background: Colors.white,
                                         width: MediaQuery.sizeOf(context).width, height:  MediaQuery.sizeOf(context).height,
                                         child: appChild),
                                  ),

                                  // ✅ الـ button فوق الـ Screenshot = مش هيظهر في اللقطة
                              //  const GlobalDraggableButton(),
                                ],
                              ),
                            ),
                          ],
                        ); // ← بدل الـ Overlay القديم
                      },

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
                      home:kIsWeb?  AppUpateashboar()
                      :
                      isConnected == true
                          ? (Utils.base_url == ''
                              ? BaseUrlFeature()
                              : widget.userLogedIn
                                  ? (Platform.isWindows || Platform.isMacOS
                                      ? DashboardLayout()
                                      : HomeView())

                                  // PrinterScreen()
                                  : LoginForm())
                          : OfflinePage(),

                      //  home:CustomTable(),
                    );
                  },
                ),

);
            },
          ),
        );
      },
    );
  }
}

class AppUpateashboar extends StatelessWidget {
  const AppUpateashboar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('App Update Dashboard'),
      ),
      body: Center(),
    );
  }
}


class _AppUpdateListener extends StatefulWidget {
  const _AppUpdateListener({
    required this.child,
    required this.userLogedIn,
  });

  final Widget child;
  final bool userLogedIn;

  @override
  State<_AppUpdateListener> createState() => _AppUpdateListenerState();
}

class _AppUpdateListenerState extends State<_AppUpdateListener> {
  @override
  Widget build(BuildContext context) {
    // ✅ This listener is DISABLED - UpdateManager handles dialog display
    // Dialog is shown directly from UpdateManager in login_form.dart and home_view.dart
    return widget.child;
  }
}
//
// class CustomTable extends StatefulWidget {
//   @override
//   _CustomTableState createState() => _CustomTableState();
// }
//
// class _CustomTableState extends State<CustomTable> {
//   List<double> columnWidths = [150.0, 150.0, 150.0]; // Initial column widths
//   List<List<String>> tableData = [
//     ["Row 1, Col 1", "Row 1, Col 2", "Row 1, Col 3"],
//     ["Row 2, Col 1", "Row 2, Col 2", "Row 2, Col 3"],
//     ["Row 3, Col 1", "Row 3, Col 2", "Row 3, Col 3"],
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Custom Responsive Table')),
//       body: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Column(
//           children: [
//             Row(
//               children: List.generate(columnWidths.length, (index) {
//                 return MouseRegion(
//                   cursor: SystemMouseCursors.resizeColumn,
//                   child: GestureDetector(
//                     onHorizontalDragUpdate: (details) {
//                       setState(() {
//                         columnWidths[index] += details.delta.dx;
//                         if (columnWidths[index] < 50.0)
//                           columnWidths[index] = 50.0; // Minimum width
//                       });
//                     },
//                     child: Container(
//                       width: columnWidths[index],
//                       color: Colors.grey.shade200,
//                       alignment: Alignment.center,
//                       child: Text("Header ${index + 1}"),
//                     ),
//                   ),
//                 );
//               }),
//             ),
//             ...tableData.asMap().entries.map((entry) {
//               int rowIndex = entry.key;
//               List<String> rowData = entry.value;
//
//               return Row(
//                 children: List.generate(rowData.length, (colIndex) {
//                   return Container(
//                     width: columnWidths[colIndex],
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.black26),
//                     ),
//                     padding:
//                         EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
//                     child: GestureDetector(
//                       onTap: () {
//                         // Focus and Edit Behavior (if needed)
//                       },
//                       child: EditableCell(
//                         initialValue: rowData[colIndex],
//                         onChanged: (value) {
//                           setState(() {
//                             tableData[rowIndex][colIndex] = value;
//                           });
//                         },
//                       ),
//                     ),
//                   );
//                 }),
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class EditableCell extends StatefulWidget {
//   final String initialValue;
//   final ValueChanged<String> onChanged;
//
//   const EditableCell({required this.initialValue, required this.onChanged});
//
//   @override
//   _EditableCellState createState() => _EditableCellState();
// }
//
// class _EditableCellState extends State<EditableCell> {
//   late TextEditingController _controller;
//   bool _isEditing = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = TextEditingController(text: widget.initialValue);
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return _isEditing
//         ? TextField(
//             controller: _controller,
//             autofocus: true,
//             onSubmitted: (value) {
//               setState(() {
//                 _isEditing = false;
//               });
//               widget.onChanged(value);
//             },
//             onEditingComplete: () {
//               setState(() {
//                 _isEditing = false;
//               });
//             },
//           )
//         : GestureDetector(
//             onDoubleTap: () {
//               setState(() {
//                 _isEditing = true;
//               });
//             },
//             child: SelectableText(
//               _controller.text,
//               style: TextStyle(fontSize: 16.0),
//             ),
//           );
//   }
// }
