import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/view/accounent_future/account_statement_feature/widget/account_statement_view_types/add_account_statement.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'cubit/account_statement_cubit.dart';

class AccountStatementView extends StatefulWidget {
  const AccountStatementView({Key? key}) : super(key: key);

  @override
  State<AccountStatementView> createState() => _AccountStatementViewState();
}

class _AccountStatementViewState extends State<AccountStatementView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    AccountStatementCubit.get(context).getAccountReportInit();
    AccountStatementCubit.get(context).getTransactionInit();
  }
  @override
  Widget build(BuildContext context) {


    return BlocConsumer<AccountStatementCubit, AccountStatementState>(builder: (context, state) {

      return Scaffold(


        appBar: Utils.appBar(title: '${AppLocalizations.of(context)?.translate(keyString.account_statement)}', context: context),
        body: state is GetAccountReportInitLoadingState
            ? Center(
          child: CircularProgressIndicator(),
        )
            :AddAccountStatement()

        // AdaptiveLayout(mobileLayout: (context) => AddAccountStatement(),
        //   tabletLayout: (context) =>ListView.builder(
        //       itemCount: cubit.accountStatementList.length,
        //       itemBuilder: (context, index) {
        //         var item =  cubit.accountStatementList[index];
        //         return Card(
        //           child: ListTile(
        //             title: Column(
        //               crossAxisAlignment: CrossAxisAlignment.start,
        //
        //               children: [
        //                 Text(
        //                     '${AppLocalizations.of(context)?.translate(keyString.arabic_name)}: {item.nameAr}'), Text(
        //                     '${AppLocalizations.of(context)?.translate(keyString.english_name)}: {item.nameEn}'),
        //               ],
        //             ),
        //             subtitle: Column(
        //               crossAxisAlignment: CrossAxisAlignment.start,
        //               children: [
        //                 Text('${AppLocalizations.of(context)?.translate(keyString.create_date)}: ${intl.DateFormat('yyyy/MM/dd').format(DateTime.parse('item.createdDate' ?? ''))}'),
        //                 Text('${AppLocalizations.of(context)?.translate(keyString.notes)}: {item.notes}'),
        //               ],
        //             ),
        //             trailing: Row(
        //               mainAxisSize: MainAxisSize.min,
        //               children: [
        //                 IconButton(
        //                   icon: Icon(
        //                     Icons.edit,
        //                     color: Colors.grey,
        //                   ),
        //                   onPressed: () {
        //                     // Utils.navigateTo(context, AccountStatementDetailsView());
        //                   },
        //                 ),
        //                 IconButton(
        //                   icon: Icon(Icons.delete,color: Colors.red,),
        //                   onPressed: () {
        //                    // cubit.deleteAccountStatement(item.id);
        //                   },
        //                ),
        //               ],
        //             ),
        //           ),
        //         );
        //       },
        //     ) , desktopLayout: (context) =>AccountStatementTable(accountStatementList:
        //     cubit.accountStatementList) ,)

            ,
      );
    }, listener: (context, state) {


    },);
  }
}
