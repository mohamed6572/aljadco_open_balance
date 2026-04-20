import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/custom_button.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/core/widgets/select_date.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/local_service/key_string.dart';
import '../../../../../core/local_service/local_service.dart';
import '../../cubit/account_statement_cubit.dart';
import '../account_name_widget.dart';
import '../account_statement_client_search.dart';
import '../account_statement_movment_source.dart';
import '../account_statement_treasury_widget.dart';
import '../account_statment_branches_widget.dart';
import '../account_statment_cost_center.dart';
import '../sales_person_widget.dart';

class AddAccountStatement extends StatelessWidget {
  AddAccountStatement({Key? key}) : super(key: key);
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return  BlocConsumer<AccountStatementCubit, AccountStatementState>(
          listener: (context, state) {
           if(state is AccountStatementSuccessState){
             Utils.hideLoadingScreen(context);
          //   AccountStatementCubit.get(context).clearControllers();
            // AccountStatementCubit.get(context).getAccountStatement();
          //   Utils.snackBarSuccess(context, message: state.message);
           }
           if(state is AccountStatementErrorState){
             Utils.hideLoadingScreen(context);
             Utils.snackBarFailed(context, message: state.error);
           }
           if(state is AccountStatementLoadingState){
             Utils.showLoadingScreen(context);
           }

           if(state is AccountNamesErrorState){
             Utils.hideLoadingScreen(context);
             Utils.snackBarFailed(context, message: state.error);
           }


          },
          builder: (context, state) {
            var cubit = AccountStatementCubit.get(context);
            return  SingleChildScrollView(
                    child: Padding(
                      padding:  EdgeInsets.all(8.0),
                      child: Column(
                        //spacing: 10,
                        children: [

                        MediaQuery.sizeOf(context).width>750?  Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Text('*${AppLocalizations.of(context)?.translate(keyString.account_name)}'),
                                          ],
                                        ),
                                        AccountNameWidget(),
                                      ],
                                    ),
                                  ), SizedBox(
                                    width: 20,
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Text('${AppLocalizations.of(context)?.translate(keyString.clientName)}'),
                                          ],
                                        ),
                                        AccountStateClientSearchWidget(),
                                      ],
                                    ),
                                  ), SizedBox(
                                    width: 20,
                                  ),


                                  Expanded(child: AccountStatementCostCenterWidget()), SizedBox(
                                    width: 20,
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Text('${AppLocalizations.of(context)?.translate(keyString.sales_person)}'),
                                          ],
                                        ),
                                        SalesPersonWidget(
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Row(
                                children: [
                                  Expanded(child: AccountStatementTreasuryWidget()), SizedBox(
                                    width: 20,
                                  ),





                                  Expanded(child: AccountStatmentBranchesWidget()), SizedBox(
                                    width: 20,
                                  ),



                                  Expanded(child: AStatMovementsSourceWidget()), SizedBox(
                                    width: 20,
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Text('${AppLocalizations.of(context)?.translate(keyString.from)}'),
                                          ],
                                        ),
                                        SelectDateWidget(
                                          labelText: '${AppLocalizations.of(context)?.translate(keyString.from)}',
                                          initialDate: DateTime.now(),
                                          onDateSelected: (date) {
                                            cubit.selectedFirstDate = date!;
                                            print(cubit.selectedFirstDate);
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Text('${AppLocalizations.of(context)?.translate(keyString.to)}'),
                                          ],
                                        ),
                                        SelectDateWidget(
                                          labelText: '${AppLocalizations.of(context)?.translate(keyString.to)}',
                                          initialDate: DateTime.now(),
                                          onDateSelected: (date) {
                                            cubit.selectedSecoundDate = date!;
                                            print(cubit.selectedSecoundDate);
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 20,
                                  ),



                                  Expanded(
                                    child: CustomButton(
                                        height: 50,
                                        text: '${AppLocalizations.of(context)?.translate(keyString.confirm)}',
                                        onTap: () {


                                              cubit.getAccountStatement();


                                        }),
                                  ),
                                ],
                              ),
                            ],
                          ):Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('*${AppLocalizations.of(context)?.translate(keyString.account_name)}'),
                                ],
                              ),
                              AccountNameWidget(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('${AppLocalizations.of(context)?.translate(keyString.clientName)}'),
                                ],
                              ),
                              AccountStateClientSearchWidget(),


                              AccountStatementCostCenterWidget(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('${AppLocalizations.of(context)?.translate(keyString.sales_person)}'),
                                ],
                              ),
                              SalesPersonWidget(
                              ),

                              AccountStatementTreasuryWidget(),





                              AccountStatmentBranchesWidget(),



                              AStatMovementsSourceWidget(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('${AppLocalizations.of(context)?.translate(keyString.from)}'),
                                ],
                              ),
                              SelectDateWidget(
                                labelText: '${AppLocalizations.of(context)?.translate(keyString.from)}',
                                initialDate: DateTime.now(),
                                onDateSelected: (date) {
                                  cubit.selectedFirstDate = date!;
                                  print(cubit.selectedFirstDate);
                                },
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('${AppLocalizations.of(context)?.translate(keyString.to)}'),
                                ],
                              ),
                              SelectDateWidget(
                                labelText: '${AppLocalizations.of(context)?.translate(keyString.to)}',
                                initialDate: DateTime.now(),
                                onDateSelected: (date) {
                                  cubit.selectedSecoundDate = date!;
                                  print(cubit.selectedSecoundDate);
                                },
                              ),
                              SizedBox(
                                height: 20,
                              ),



                              CustomButton(
                                  height: 50,
                                  text: '${AppLocalizations.of(context)?.translate(keyString.confirm)}',
                                  onTap: () {


                                        cubit.getAccountStatement();


                                  }),
                            ],
                          ),
SizedBox(height: 10,),
if(cubit.accountStatementModel?.balanceGls?.length!=0&&cubit.accountStatementModel?.balanceGls!=null)
MediaQuery.sizeOf(context).width>750?SizedBox(
  height: MediaQuery.sizeOf(context).height/1.5,
child:GridView.builder(
 // physics: NeverScrollableScrollPhysics(),
  //shrinkWrap: true,
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4,childAspectRatio: 1.4),
  itemBuilder: (context, index) => Container(
    margin: EdgeInsets.only(bottom: 5,top: 5),
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.mainColor, width: 1),
      borderRadius: BorderRadius.circular(8),
    ),
    padding: EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${AppLocalizations.of(context)?.translate(keyString.code)}: ${cubit.accountStatementModel?.balanceGls?[index].accTreeCode}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.account_name)}: ${cubit.accountStatementModel?.balanceGls?[index].accTreeName}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.drPrevious)}: ${cubit.accountStatementModel?.balanceGls?[index].drPrevious}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.crPrevious)}: ${cubit.accountStatementModel?.balanceGls?[index].crPrevious}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.previousBalance)}: ${cubit.accountStatementModel?.balanceGls?[index].previousBalance}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.credit)}: ${cubit.accountStatementModel?.balanceGls?[index].drAmount}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.depit)}: ${cubit.accountStatementModel?.balanceGls?[index].crAmount}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.balance)}: ${cubit.accountStatementModel?.balanceGls?[index].balance}'),
      ],
    ),

  ), itemCount: cubit.accountStatementModel?.balanceGls?.length,),

):SizedBox(
  height: 200,
child:ListView.builder(
 // physics: NeverScrollableScrollPhysics(),
  //shrinkWrap: true,
  itemBuilder: (context, index) => Container(
    margin: EdgeInsets.only(bottom: 5,top: 5),
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.mainColor, width: 1),
      borderRadius: BorderRadius.circular(8),
    ),
    padding: EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${AppLocalizations.of(context)?.translate(keyString.code)}: ${cubit.accountStatementModel?.balanceGls?[index].accTreeCode}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.account_name)}: ${cubit.accountStatementModel?.balanceGls?[index].accTreeName}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.drPrevious)}: ${cubit.accountStatementModel?.balanceGls?[index].drPrevious}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.crPrevious)}: ${cubit.accountStatementModel?.balanceGls?[index].crPrevious}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.previousBalance)}: ${cubit.accountStatementModel?.balanceGls?[index].previousBalance}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.credit)}: ${cubit.accountStatementModel?.balanceGls?[index].drAmount}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.depit)}: ${cubit.accountStatementModel?.balanceGls?[index].crAmount}'),
        Text('${AppLocalizations.of(context)?.translate(keyString.balance)}: ${cubit.accountStatementModel?.balanceGls?[index].balance}'),
      ],
    ),

  ), itemCount: cubit.accountStatementModel?.balanceGls?.length,),

),



                        ],
                      ),
                    ),
                  );
          },
        )

    ;
  }
}
