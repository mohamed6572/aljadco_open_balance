import 'package:aljadco_open_balance/core/widgets/add_client_screen/widgets/client_group.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DAddClient extends StatelessWidget {
  const DAddClient({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomFormField(  controller: cubit.address,
                    lines: 2,
                    label: 'العنوان',
                    hint: 'العنوان',
                    validator: (v) {
                      if (v!.isEmpty) {
                        return 'يجب ادخال العنوان';
                      }
                    },
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: CustomFormField(  controller: cubit.phoneN,
                    label: 'رقم الهاتف',
                    hint: 'رقم الهاتف',
                    validator: (v) {
                      if (v!.isEmpty) {
                        return 'يجب ادخال رقم الهاتف';
                      }
                    },
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                  Expanded(
                  child: CustomFormField(  controller: cubit.nameEN,
                    label: 'اسم العميل باللغة الانجليزية',
                    hint: 'اسم العميل باللغة الانجليزية',
                    validator: (v) {
                      if (v!.isEmpty) {
                        return 'يجب ادخال اسم العميل باللغة الانجليزية';
                      }
                    },
                  ),
                ),
                SizedBox(
                  width: 10,
                ),

                Expanded(
                  child: CustomFormField(
                    controller: cubit.nameAR,
                    label: 'اسم العميل باللغة العربية',
                    hint: 'اسم العميل باللغة العربية',
                    validator: (v) {
                      if (v!.isEmpty) {
                        return 'يجب ادخال اسم العميل باللغة العربية';
                      }
                    },
                  ),
                ),

              ],
            ),

            Row(
              children: [
                Expanded(
                  child: CustomFormField(  controller: cubit.taxN,
                    label: 'الرقم الضريبي',
                    hint: 'الرقم الضريبي',
                    validator: (v) {
                      if (v!.isEmpty) {
                        return 'يجب ادخال الرقم الضريبي';
                      }
                    },
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: CustomFormField(  controller: cubit.descountN,
                    label: 'نسبة الخصم',
                    hint: 'نسبة الخصم',
                    validator: (v) {},
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'مجموعة العملاء',
                        style: TextStyle(
                          color: Colors.black,

                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      ClientGroup(),
                    ],
                  ),
                ),
              ],
            )
          ],
        );
      }, listener: (context, state) {

    },);
  }
}
