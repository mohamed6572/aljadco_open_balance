import 'package:aljadco_open_balance/core/widgets/add_client_screen/widgets/client_group.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../local_service/key_string.dart';
import '../../../local_service/local_service.dart';

class MAddClient extends StatelessWidget {
  const MAddClient({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Column(
          children: [
            CustomFormField(
              controller: cubit.nameAR,
              label: '${AppLocalizations.of(context)?.translate(keyString.clinet_name_ar)}',
              hint: '${AppLocalizations.of(context)?.translate(keyString.clinet_name_ar)}',
              keyboardType: TextInputType.text,
              validator: (v) {
                if (v!.isEmpty) {
                  return '${AppLocalizations.of(context)?.translate(keyString.please_enter_client_name_ar)}';
                }
              },
            ),
            CustomFormField(  controller: cubit.nameEN,
              label: '${AppLocalizations.of(context)?.translate(keyString.clinet_name_en)}',
              keyboardType: TextInputType.text,
              hint: '${AppLocalizations.of(context)?.translate(keyString.clinet_name_en)}',
              validator: (v) {

              },
            ),
            CustomFormField(  controller: cubit.phoneN,
              label: '${AppLocalizations.of(context)?.translate(keyString.phone_number)}',
              hint: '${AppLocalizations.of(context)?.translate(keyString.phone_number)}',
              keyboardType: TextInputType.phone,
              validator: (v) {
                if (v!.isEmpty) {
                  return '${AppLocalizations.of(context)?.translate(keyString.please_enter_phone_number)}';
                }
              },
            ),
            CustomFormField(  controller: cubit.address,
              lines: 3,
              label: '${AppLocalizations.of(context)?.translate(keyString.address)}',
              keyboardType: TextInputType.text,
              hint: '${AppLocalizations.of(context)?.translate(keyString.address)}',
              validator: (v) {
                if (v!.isEmpty) {
                  return '${AppLocalizations.of(context)?.translate(keyString.please_enter_address)}';
                }
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  '${AppLocalizations.of(context)?.translate(keyString.clients_group)}',
                  style: TextStyle(
                    color: Colors.black,

                  ),
                ),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            ClientGroup(),
            CustomFormField(  controller: cubit.taxN,
              label: '${AppLocalizations.of(context)?.translate(keyString.tax_number)}',
              hint: '${AppLocalizations.of(context)?.translate(keyString.tax_number)}',
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v!.isEmpty) {
                  return '${AppLocalizations.of(context)?.translate(keyString.please_enter_tax_number)}';
                }
                if(v.length != 15){
                  return '${AppLocalizations.of(context)?.translate(keyString.the_tax_number_must_be_15_digits)}';
                }
                if(!RegExp(r'^[0-9]*$').hasMatch(v)){
                  return '${AppLocalizations.of(context)?.translate(keyString.the_tax_number_must_be_numbers)}';
                }

              },
            ),
            CustomFormField(  controller: cubit.descountN,
              label: '${AppLocalizations.of(context)?.translate(keyString.discount_percentage)}',
              hint: '${AppLocalizations.of(context)?.translate(keyString.discount_percentage)}',
              keyboardType: TextInputType.number,
              validator: (v) {
              if(v==null){
                return '${AppLocalizations.of(context)?.translate(keyString.the_discount_percentage_must_be_between_0_and_100)}';
              }
                if(!RegExp(r'^[0-9]*$').hasMatch(v)){
                  return '${AppLocalizations.of(context)?.translate(keyString.the_discount_percentage_must_be_numbers)}';
                }
                if((double.tryParse(v)??0.0) > 100){
                  return '${AppLocalizations.of(context)?.translate(keyString.the_discount_percentage_must_be_between_0_and_100)}';
                }
              },
            ),
          ],
        );
      }, listener: (context, state) {

    },);
  }
}
