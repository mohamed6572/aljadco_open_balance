import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:flutter/material.dart';

import '../../core/local_service/key_string.dart';
import '../../core/local_service/local_service.dart';
import '../../core/widgets/widget.dart';
import '../home_feture/widgets/home_tab_widget.dart';
import '../login_feture/cubit/login_cubit.dart';
import 'account_statement_feature/account_statement_view.dart';

class AcountentFuture extends StatelessWidget {
  const AcountentFuture({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var loginCubit = LoginCubit.get(context);
    var tabsList = [




    if(isGrandChildScreenAllowed(loginCubit.userRoles.obj?.screens,'accounts','accountsreports','ledger'))

        HomeTabWidget(
          imageUrl: 'https://cdn-icons-png.flaticon.com/512/3524/3524761.png',
        text: '${AppLocalizations.of(context)!.translate(keyString.account_statement)}', width: 150,
        onTap: () {
          Utils.navigateTo(context, AccountStatementView());
        },
      ),




    ];
    return Scaffold(
      appBar: Utils.appBar(title: '${AppLocalizations.of(context)!.translate(keyString.accounts)}', context: context),
      body: Padding(
        padding: EdgeInsets.all(20),
        child:
        CustomScrollView(
          slivers: [
            SliverGrid.count(
              crossAxisCount:
         crossAxisCount( context),
              crossAxisSpacing:10,
              mainAxisSpacing: 10,
              childAspectRatio: 2 / 1.85,
              children: tabsList,
            )
          ],
        )



      ),
    );
  }
}
