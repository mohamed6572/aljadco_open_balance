
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../../../core/local_service/key_string.dart';
import '../../../../../core/local_service/local_service.dart';
import '../../cubit/account_statement_cubit.dart';
import '../../models/account_statement_requst_model.dart';


class AccountStatementTable extends StatefulWidget {
  AccountStatementTable({super.key,required this.accountStatementList});
  final List<AccountStatmentRequstModel>  accountStatementList;

  //InfiniteScrollHelper scrollHelper;
  @override
  State<AccountStatementTable> createState() => _AccountStatementTableState();
}

class _AccountStatementTableState extends State<AccountStatementTable> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountStatementCubit, AccountStatementState>(builder: (context, state) {
      var cubit = AccountStatementCubit.get(context);
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            //  controller: widget.scrollHelper.scrollController,
            child: Table(
              border: TableBorder.all(
                  color: AppColors.mainColor),
              defaultVerticalAlignment:
              TableCellVerticalAlignment.middle, columnWidths: {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(1),
              2: FlexColumnWidth(1),
              3: FlexColumnWidth(1),
              4: FlexColumnWidth(1),
              5: FlexColumnWidth(1),

              6: FlexColumnWidth(2),
            },
              children: [

                TableRow(
                  children: [
                    tableRow(context, '${AppLocalizations.of(context)?.translate(keyString.arabic_name)}'),
                    tableRow(context, '${AppLocalizations.of(context)?.translate(keyString.english_name)}'),
                    tableRow(context, '${AppLocalizations.of(context)?.translate(keyString.create_date)}'),
                    tableRow(
                        context, '${AppLocalizations.of(context)?.translate(keyString.notes)}'),
                    tableRow(context, '${AppLocalizations.of(context)?.translate(keyString.actions)}'),
                    // tableRow(
                    //     context, 'الاجمالي بعد الضريبة'),
                    //
                 //   tableRow(context, 'اجراءات',),
                  ],
                ),
                ...widget.accountStatementList
                    .map(
                      (data) =>
                      TableRow(
                        children: [
                          tableCell('#{data.notes}'),
                          tableCell('{data.notes}'),
                          tableCell(intl.DateFormat(
                              'yyyy/MM/dd')
                              .format(DateTime.parse(
                              'data.nameAr' ?? ''))),

                          tableCell('data.notes.toString()'),
                          tableCell('data.no.toString()'),
                          // tableCell(data
                          //     .totalInvoiceAfterVat
                          //     .toString()),

                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.center,
                          //   children: [
                          //
                          //
                          //     // IconButton(
                          //     //     onPressed: () async {
                          //     //       // if (state is! GetTransferProcessDetailsLoading &&
                          //     //       //     state is! TransferProcessInitLoading) {
                          //     //       //   await cubit.getTransferUnderProcessDetails(
                          //     //       //       id: data.id ?? 0);
                          //     //       //   await cubit.getTransferProcessInit();
                          //     //       //   cubit.fillEditTransferProcess();
                          //     //       //
                          //     //       //
                          //     //       //   Utils.navigateTo(
                          //     //       //       context,
                          //     //       //       DEditTransferProcess(
                          //     //       //         id: data.id ?? 0,
                          //     //       //         states: 1,
                          //     //       //       ));
                          //     //       //
                          //     //       //
                          //     //       // }
                          //     //     },
                          //     //     icon: Icon(Icons.edit,color: AppColors.grey,)),
                          //     // IconButton(
                          //     //
                          //     //     onPressed: (){
                          //     //       cubit.deleteAccountStatement(data.id);
                          //     //     }, icon: Icon(Icons.delete,color: AppColors.error,)),
                          //
                          //   ],
                          // ),

                          // Extract date part
                        ],
                      ),
                )
                    .toList(),
              ],
            ),
          ),
        ),
      );
    }, listener: (context, state) {

    },);
  }
}