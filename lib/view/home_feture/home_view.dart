import 'dart:io';

import 'package:aljadco_open_balance/core/shorebird_helper/update_manager.dart';

import 'package:aljadco_open_balance/view/home_feture/widgets/drawer_widget.dart';
import 'package:aljadco_open_balance/view/home_feture/widgets/open_balance_screen.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/home_feture/widgets/home_app_bar.dart';

class HomeView extends StatefulWidget {
  HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isInvoiceInitLoading = false;
  bool _isOpenBalanceInitLoading = false;


  Future<void> _checkForUpdates() async {
    debugPrint('🔄 [HomeView] Checking for app updates...');
    await const UpdateManager().checkForUpdates(context);
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      debugPrint('🚀 [HomeView] initState callback started');
      debugPrint('✅ [HomeView] allowToUpdate loaded: ${Utils.allowToUpdate}');
      if (mounted) {
     //   _checkForUpdates();
        debugPrint('🔄 [HomeView] Calling _checkForUpdates()');
        InvoiceCubit.get(context).getInvoiceInit();
        InvoiceCubit.get(context).getOpenBalanceInit();
      }
    });

  }

  @override
  Widget build(BuildContext context) {

    return BlocListener<InvoiceCubit, InvoiceState>(
  listener: (context, state) {
    if (state is GetInvoiceInitLoadingState) {
      _isInvoiceInitLoading = true;
    }
    if (state is GetInvoiceInitErrorState) {
      _isInvoiceInitLoading = false;
      Utils.snackBarFailed(context, message: state.error);
    }
    if(state is GetInvoiceInitSuccessState){
      _isInvoiceInitLoading = false;
    }
    if (state is GetOpenBalanceInitLoadingState) {
      _isOpenBalanceInitLoading = true;
    }
    if (state is GetOpenBalanceInitErrorState) {
      _isOpenBalanceInitLoading = false;
      Utils.snackBarFailed(context, message: state.error);
    }
    if(state is GetOpenBalanceInitSuccessState){
      _isOpenBalanceInitLoading = false;
    }

    if (_isInvoiceInitLoading || _isOpenBalanceInitLoading) {
      Utils.showLoadingScreen(context);
    } else {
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
                   : OpeningBalanceScreen(),
             ));
       },
     ),
   );
  }


}