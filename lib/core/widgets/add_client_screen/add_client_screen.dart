import 'dart:io';

import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/core/widgets/add_client_screen/desktop/d_add_client.dart';
import 'package:aljadco_open_balance/core/widgets/add_client_screen/mobile/m_add_client.dart';
import 'package:aljadco_open_balance/core/widgets/add_client_screen/tablet/t_add_client.dart';
import 'package:aljadco_open_balance/core/widgets/add_client_screen/widgets/client_group.dart';
import 'package:aljadco_open_balance/core/widgets/custom_button.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/view/client_feature/cubit/client_cubit.dart'as clientC;
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../local_service/key_string.dart';
import '../../local_service/local_service.dart';

class AddClientScreen extends StatefulWidget {
  AddClientScreen({Key? key}) : super(key: key);

  @override
  State<AddClientScreen> createState() => _AddClientScreenState();
}

class _AddClientScreenState extends State<AddClientScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (Platform.isIOS || Platform.isAndroid) {
      InvoiceCubit.get(context).getLocationData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(title: '${AppLocalizations.of(context)?.translate(keyString.add_client)}',
            context: context,
            leading: IconButton(onPressed: () {
              cubit.clearClientDetails();
              Navigator.pop(context);
            }, icon: Icon(Icons.arrow_back)),),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Form(key: formKey,
              child: Column(
                children: [
                  AdaptiveLayout(
                    mobileLayout: (context) => MAddClient(),
                    tabletLayout: (context) => TAddClient(),
                    desktopLayout: (context) => DAddClient(),),
                  20.verticalSpace,
                  state is AddClientLoadingState
                      ? CircularProgressIndicator()
                      : CustomButton(onTap: () {
                    if (formKey.currentState!.validate()) {

                      cubit.addClient(
                        nameAR: cubit.nameAR.text,
                        nameEN: cubit.nameEN.text,
                        phoneN: cubit.phoneN.text,
                        address: cubit.address.text,
                        taxN: cubit.taxN.text,
                        latitude: cubit.latitude ?? 24.774265,
                        longitude: cubit.longitude ?? 46.738586,
                        descountN: cubit
                            .descountN.text ,
                      );
                    }
                  }, text: '${AppLocalizations.of(context)?.translate(keyString.add)}', height: 50,),
                ],
              ),
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state is AddClientSuccessState) {
          Utils.snackBarSuccess(context, message: '${AppLocalizations.of(context)?.translate(keyString.saved_done)}');
          clientC.  ClientCubit.get(context).getClientInit();
          clientC.  ClientCubit.get(context).getClients();
          Navigator.pop(context);
        }
        if (state is AddClientErrorState) {
          Utils.snackBarFailed(context, message: state.error);
        }
        if (state is LocationLoaded) {
          print('LocationSuccessState ${state.latitude} ${state.longitude}');
        }
        if (state is LocationError) {
          Utils.snackBarFailed(context, message:context.read<LocaleCubit>().state==Locale('en')? 'Please enable location services': 'يرجى تفعيل الخدمات اللوكيشن');
          Navigator.pop(context);
        }
      },
    );
  }
}
