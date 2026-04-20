import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/custom_button.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/core/widgets/select_date.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/local_service/key_string.dart';
import '../../../../../core/local_service/local_service.dart';
import '../../cubit/account_statement_cubit.dart';

class D_AddAccountStatement extends StatelessWidget {
  D_AddAccountStatement({Key? key}) : super(key: key);
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (result , s) async {

        print('-----------------------------------------------------------');
        AccountStatementCubit.get(context).getAccountStatement();
        print(result);
        print('----------------------------------------------------------');

      },
      child: Scaffold(
        appBar: Utils.appBar(title: '${AppLocalizations.of(context)?.translate(keyString.request_financial_advanced)}', context: context),
        body: BlocConsumer<AccountStatementCubit, AccountStatementState>(
          listener: (context, state) {
            if(state is AddAccountStatementSuccessState){
              AccountStatementCubit.get(context).clearControllers();
              AccountStatementCubit.get(context).getAccountStatement();
              Utils.snackBarSuccess(context, message: state.message);

            }
          },
          builder: (context, state) {
            var cubit = AccountStatementCubit.get(context);
            return state is GetCurrenciesLoadingState
                ? Center(
              child: CircularProgressIndicator(),
            )
                :state is AddAccountStatementLoadingState?Center(child: CircularProgressIndicator(),) : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Form(
                    key: formKey,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                       Row(
                         children: [
                           Expanded(
                             child: Column(
                               children: [
                                 Row(
                                   mainAxisAlignment: MainAxisAlignment.start,
                                   children: [
                                     Text('${AppLocalizations.of(context)?.translate(keyString.currency)}'),
                                   ],
                                 ),
                                 // if (cubit.currencyObj?.currencies?.isNotEmpty ??
                                 //     false)
                                 //   DropdownButtonFormField<String>(
                                 //     value: cubit.selectedCurrency?.id.toString(),
                                 //     items: cubit.currencyObj?.currencies
                                 //         ?.map((e) => DropdownMenuItem(
                                 //       child: Text(e.nameAr ?? ''),
                                 //       value: e.id.toString(),
                                 //     ))
                                 //         .toList(),
                                 //     onChanged: (value) {
                                 //       print(value);
                                 //       cubit.selectedCurrency = cubit
                                 //           .currencyObj?.currencies
                                 //           ?.firstWhere((element) =>
                                 //       element.id.toString() == value);
                                 //       print(cubit.selectedCurrency?.id);
                                 //     },
                                 //   ),

                               ],
                             ),
                           ),
                            SizedBox(width: 10,),
                            Expanded(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text('${AppLocalizations.of(context)?.translate(keyString.installment_start_date)}'),
                                    ],
                                  ),
                                  SelectDateWidget(
                                    labelText: '${AppLocalizations.of(context)?.translate(keyString.installment_start_date)}',
                                    initialDate: DateTime.now(),
                                    onDateSelected: (date) {
                                      // cubit.selectedFirstDate = date;
                                      // print(cubit.selectedFirstDate);
                                    },
                                  ),
                                ],
                              ),
                            ),
                           SizedBox(
                             width: 10,
                           ),
                           Expanded(
                             child: Column(
                               children: [
                                 Row(
                                   mainAxisAlignment: MainAxisAlignment.start,
                                   children: [
                                     Text('${AppLocalizations.of(context)?.translate(keyString.installment_end_date)}'),
                                   ],
                                 ),
                                 SelectDateWidget(
                                   labelText: '${AppLocalizations.of(context)?.translate(keyString.installment_end_date)}',
                                   initialDate: DateTime.now(),
                                   lastDate: DateTime.now().add(Duration(days: 730)),
                                   onDateSelected: (date) {
                                     // cubit.selectedLastDate = date;
                                     // print(cubit.selectedLastDate);
                                   },
                                 ),
                               ],
                             ),
                           ),
                         ],
                       ),


                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: CustomFormField(
                                  controller: cubit.notesController,
                                  label: '${AppLocalizations.of(context)?.translate(keyString.total_installment_amount)}',
                                  hint: '0',
                                  onChanged: (v) {

                                  },
                                  validator: (v) {
                                    if (v!.isEmpty) {
                                      return '${AppLocalizations.of(context)?.translate(keyString.please_enter_the_installment_amount)}';
                                    }
                                  }),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: CustomFormField(
                                  controller: cubit.notesController,
                                  label: '${AppLocalizations.of(context)?.translate(keyString.number_of_installments)}',
                                  hint: '0',
                                  onChanged: (v) {

                                  },
                                  validator: (v) {
                                    if (v!.isEmpty) {
                                      return '${AppLocalizations.of(context)?.translate(keyString.please_enter_the_number_of_installments)}';
                                    }
                                  }),
                            ),
                            SizedBox(
                              width: 10,
                            ),

                            Expanded(
                              child: CustomButton(
                                  height: 50,
                                  text: '${AppLocalizations.of(context)?.translate(keyString.add)}',
                                  onTap: () {
                                    if (formKey.currentState!.validate()) {

                                        //cubit.addAccountStatement();

                                    }
                                  }),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
