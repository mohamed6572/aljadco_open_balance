import 'dart:io';

import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/network/local/casheHelper.dart';
import 'package:aljadco_open_balance/core/shorebird_helper/update_manager.dart';
import 'package:aljadco_open_balance/core/widgets/custom_button.dart';
import 'package:aljadco_open_balance/core/widgets/widget.dart';
import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/view/home_feture/widgets/dashboard_data_widget.dart';
import 'package:aljadco_open_balance/view/home_feture/widgets/drawer_widget.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/home_feture/widgets/home_app_bar.dart';
import 'package:aljadco_open_balance/view/home_feture/widgets/home_tab_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/sales_feture.dart';

import '../accounent_future/acountent_future.dart';
import '../client_feature/client_view.dart';
import '../general_settings/general_settings_feature.dart';
import '../sales_feture/widgets/invoice_sales/models/invoice_init_model.dart';
import '../settings_feature/widgets/offline_page_feature/view/widgets/offline_invoice_sales_widget/offline_invoice_sales.dart';

class HomeView extends StatefulWidget {
  HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  /// Load cached invoice and client data
  _loadCachedData() async {
    invoiceInitLocal = InvoiceInit.fromJson(
      await AuthLocalDataSource.getCachedData(key: keyString.invoiceInit),
    );

    selectedClientLocal = clientName_Obj.fromJson(
      await AuthLocalDataSource.getCachedData(key: keyString.defClientCashed),
    );
    clientsLocal = List<clientName_Obj>.from(
      (await AuthLocalDataSource.getCachedData(key: keyString.clientsCash))
              ?.map((x) => clientName_Obj.fromJson(x)) ??
          [],
    );
    debugPrint('==> Cached invoiceInit: $invoiceInitLocal');
    debugPrint('==> Cached selectedClient: $selectedClientLocal');
    debugPrint('==> Cached clients: $clientsLocal');
  }

  Future<void> _checkForUpdates() async {
    debugPrint('🔄 [HomeView] Checking for app updates...');
    await const UpdateManager().checkForUpdates(context);
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      debugPrint('🚀 [HomeView] initState callback started');
      
      // ✅ Load allowToUpdate from cache first
      await Utils.loadAllowToUpdateFromCache();
      debugPrint('✅ [HomeView] allowToUpdate loaded: ${Utils.allowToUpdate}');
      
      if (mounted) {
        _checkForUpdates();
        debugPrint('🔄 [HomeView] Calling _checkForUpdates()');
      }
    });

    LoginCubit.get(context).getUserRoles();
    LoginCubit.get(context).getDashboardData();
    LoginCubit.get(context).getAppInit(context);
    InvoiceCubit.get(context).getOfflineInvoices();
    InvoiceCubit.get(context).noConnection = false;
    InvoiceCubit.get(context).getClients();
    _loadCachedData();
  }

  @override
  Widget build(BuildContext context) {
    var loginCubit = LoginCubit.get(context);

    return BlocListener<InvoiceCubit, InvoiceState>(
  listener: (context, state) {
    if (state is GetClientsLoading) {
      Utils.showLoadingScreen(context);
    }
    if (state is GetClientsError) {
     Utils.hideLoadingScreen(context);
      Utils.snackBarFailed(context, message: state.error);
    }
    if(state is GetClientsSuccess){
      Utils.hideLoadingScreen(context);
    }
  },
  child: BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is GetUserDataLoadingState) {
          Utils.showLoadingScreen(context);
        }
        if (state is GetUserRolesErrorState) {
          if(state.error=='الجلسة غير صالحة أو تم تسجيل الدخول من مكان آخر')
            LoginCubit.get(context).logout(context);
          Utils.snackBarFailed(context, message: state.error);        }
      },
      builder: (context, state) {
        List<HomeTabWidget> tabsList = [
          if ((isScreenAllowed(
              loginCubit.userRoles.obj?.screens, 'clients', 'العملاء')))
            HomeTabWidget(imageUrl: 'https://cdn-icons-png.flaticon.com/512/3126/3126647.png',


              text: AppLocalizations.of(context)!.translate(keyString.clients),
              onTap: () {
                Utils.navigateTo(context, ClientView());
              },
            ),

          if ((isScreenAllowed(
              loginCubit.userRoles.obj?.screens, 'sales', 'المبيعات')))
            HomeTabWidget(
             imageUrl: 'https://cdn-icons-png.flaticon.com/512/942/942748.png',
              text: AppLocalizations.of(context)!.translate(keyString.sales),
              onTap: () {
                Utils.navigateTo(context, SalesFeture());
              },
            ),


          if ((isScreenAllowed(
              loginCubit.userRoles.obj?.screens, 'accounts', 'الحسابات')))
            HomeTabWidget(imageUrl: 'https://cdn-icons-png.flaticon.com/512/2652/2652234.png',

              text: AppLocalizations.of(context)!.translate(keyString.accounts),
              onTap: () {
                Utils.navigateTo(context, AcountentFuture());
              },
            ),


          if ((isScreenAllowed(
              loginCubit.userRoles.obj?.screens, 'generalSettings', "الإعدادات العامة")))
            HomeTabWidget(
             imageUrl: 'https://cdn-icons-png.flaticon.com/512/3524/3524639.png',
              text: AppLocalizations.of(context)!
                  .translate(keyString.general_settings),
              onTap: () {
                //manufacturing_feuture
                Utils.navigateTo(context, GeneralSettingsFeature());
              },
            ),
           // HomeTabWidget(
           //   icon: Icons.settings,
           //   text:
           //       AppLocalizations.of(context)!.translate(keyString.maintenance),
           //   onTap: () {
           //     Utils.navigateTo(context, RequstFeutureTest());
           //   },
           // ),
         ];
         var cubit = LoginCubit.get(context);
         return Scaffold(
             key: scaffoldKey,
             drawer: DrawerWidget(
               cubit: cubit,
             ),

             appBar: Platform.isWindows
                 ? null
                 : HomeAppBar(
                     scaffoldKey: scaffoldKey,
                     name: ' ${userData?.userName ?? ''}',
                     context: context,
                   ),
             body: Center(
               child: state is GetUserRolesLoadingState ||
                       state is GetDashboardDataLoadingState
                   ? CircularProgressIndicator()
                   : GridListView(
                       tabsList,
                       loginCubit.dashboardModel?.obj,
                       (isScreenAllowed(loginCubit.userRoles.obj?.screens,
                           'dashboard', 'لوحة المعلومات'))),
             ));
       },
     ),
   );
  }

  Widget GridListView(tabsList, obj, ifDash) {
    return Padding(
      padding: EdgeInsets.all(10.0),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Row(
              children: [
                if(InvoiceCubit.get(context).offlineList.isNotEmpty)
                Expanded(
                    child: CustomButton(
                  onTap: () {
                    InvoiceCubit.get(context).noConnection=true;
                    Utils.navigateTo(context, OfflineInvoiceSales());
                  },
                  widget: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.wifi_protected_setup,
                          color: AppColors.white,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          AppLocalizations.of(context)!
                              .translate(keyString.invoice_sales_synchronization),
                          style: AppStyles.bold18(context),
                        )
                      ],
                    ),
                  ),
                  height: 50,
                )),
                // SizedBox(
                //   width: 10,
                // ),
                // Expanded(
                //     child: CustomButton(
                //       onTap: () {},
                //       widget: Padding(
                //         padding: const EdgeInsets.symmetric(horizontal: 8.0),
                //         child: Row(
                //           children: [
                //             Icon(
                //               Icons.wifi_protected_setup,
                //               color: AppColors.white,
                //             ),
                //             SizedBox(
                //               width: 5,
                //             ),
                //             Text(
                //               AppLocalizations.of(context)!
                //                   .translate(keyString.invoice_sales_synchronization),
                //               style: AppStyles.bold18(context),
                //             )
                //           ],
                //         ),
                //       ),
                //       height: 50,
                //     )),
              ],
            ),
          ),
          if (obj != null && ifDash)
            SliverToBoxAdapter(child: DashboardScreen(model: obj)),
          SliverGrid.count(
            crossAxisCount: crossAxisCount(context).toInt(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2 / 1.85,
            children: tabsList,
          )
        ],
      ),
    );
  }
}
//XtraAndPos_TreasuryManagement/GetPagedTreasuryTransactionOutList
//XtraAndPos_TreasuryManagement/GetPagedTreasuryTransactionOutReqList