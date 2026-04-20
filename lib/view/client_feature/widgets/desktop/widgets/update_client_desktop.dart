import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/view/client_feature/cubit/client_cubit.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/desktop/desktop_client_widget.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/mobile/mobile_client_widget.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/tablet/tablet_client_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../../../core/local_service/key_string.dart';
import '../../../../../core/local_service/local_service.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_form_field.dart';


class UpdateClientDesktopScreen extends StatefulWidget {
  UpdateClientDesktopScreen({Key? key}) : super(key: key);


  @override
  State<UpdateClientDesktopScreen> createState() => _UpdateClientDesktopScreenState();
}

class _UpdateClientDesktopScreenState extends State<UpdateClientDesktopScreen> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var cubit = ClientCubit.get(context);
    var client= cubit.clientResponse?.obj?.model;
    cubit.getPlaceName(double.tryParse(client?.latitude??'0.0')??0.0, double.tryParse(client?.longitude??'0.0')??0.0);

  }
  @override
  Widget build(BuildContext context) {
    var cubit = ClientCubit.get(context);



    return BlocConsumer<ClientCubit, ClientState>(
      listener: (context, state) {
        if (state is GetClientsError) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }

        if (state is UpdateClientsError) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if(state is UpdateClientsLoading){
          Utils.showLoadingScreen(context);
        }
        if(state is UpdateClientsSuccess){
          Utils.hideLoadingScreen(context);
          Utils.snackBarSuccess(context, message: state.message);
          cubit.getClientInit();
          cubit.getClients(
             // pageNumber: 1, pageSize: 50, isLoadingMore: false
          );
        } if (state is GetLocationNameError) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if(state is GetLocationNameLoading){
          Utils.showLoadingScreen(context);
        }
        if(state is GetLocationNameSuccess){
          Utils.hideLoadingScreen(context);
          // Utils.snackBarSuccess(context, message: state.message);
        }
        if (state is LunchMapError) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if(state is LunchMapLoading){
          Utils.showLoadingScreen(context);
        }
        if(state is LunchMapSuccess){
          Utils.hideLoadingScreen(context);

        }
      },
      builder: (context, state) {
        var client= cubit.clientResponse?.obj?.model;

        return Scaffold(

          appBar: Utils.appBar(
            title: '${client?.nameAr}',
            context: context,),

          body: state is LocationLoading
              ? Center(
            child: CircularProgressIndicator(),
          )
              : Builder(
            builder: (context) { var cubit = ClientCubit.get(context);

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CustomFormField(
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
                        ),
                        SizedBox(width: 10,),
                        Expanded(
                          child: CustomFormField(  controller: cubit.nameEN,
                            label: '${AppLocalizations.of(context)?.translate(keyString.clinet_name_en)}',
                            keyboardType: TextInputType.text,
                            hint: '${AppLocalizations.of(context)?.translate(keyString.clinet_name_en)}',
                            validator: (v) {

                            },
                          ),
                        ), SizedBox(width: 10,),
                        Expanded(
                          child: CustomFormField(  controller: cubit.phoneN,
                            label: '${AppLocalizations.of(context)?.translate(keyString.phone_number)}',
                            hint: '${AppLocalizations.of(context)?.translate(keyString.phone_number)}',
                            keyboardType: TextInputType.phone,
                            validator: (v) {
                              if (v!.isEmpty) {
                                return '${AppLocalizations.of(context)?.translate(keyString.please_enter_phone_number)}';
                              }
                            },
                          ),
                        ), SizedBox(width: 10,),Expanded(
                          child: CustomFormField(  controller: cubit.address,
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
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        Expanded(
                          child: CustomFormField(  controller: cubit.nationalAddress,
                            lines: 3,
                            label: '${AppLocalizations.of(context)?.translate(keyString.national_address)}',
                            keyboardType: TextInputType.text,
                            hint: '${AppLocalizations.of(context)?.translate(keyString.national_address)}',
                            validator: (v) {
                              if (v!.isEmpty) {
                                return '${AppLocalizations.of(context)?.translate(keyString.please_enter_address)}';
                              }
                            },
                          ),
                        ),
                        SizedBox(width: 10,),

                        Expanded(
                          child: CustomFormField(  controller: cubit.taxN,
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
                        ), SizedBox(width: 10,),
                        Expanded(
                          child: CustomFormField(  controller: cubit.descountN,
                            label: '${AppLocalizations.of(context)?.translate(keyString.discount_percentage)}',
                            hint: '${AppLocalizations.of(context)?.translate(keyString.discount_percentage)}',
                            keyboardType: TextInputType.number,
                            validator: (v) {
                              if(!RegExp(r'^[0-9]*$').hasMatch(v!)){
                                return '${AppLocalizations.of(context)?.translate(keyString.the_discount_percentage_must_be_numbers)}';
                              }
                              if(double.tryParse(v)! > 100){
                                return '${AppLocalizations.of(context)?.translate(keyString.the_discount_percentage_must_be_between_0_and_100)}';
                              }
                            },
                          ),
                        ),
                      ],
                    ),

                    if(cubit.placeName!=''||cubit.placeName!=null)
                      Text('${AppLocalizations.of(context)?.translate(keyString.address)} : ${cubit.placeName}' ),

                    SizedBox(height: 10,),

                    Row(
                      children: [
                        if (cubit.latitude != null && cubit.longitude != null &&
                            cubit.latitude != 0.0 && cubit.longitude != 0.0)
                          Expanded(
                            child: GestureDetector(
                              onTap: () => cubit.openMap(cubit.latitude??0.0,cubit.longitude??0.0), // Example Cairo coords
                              child: Container(
                                height: 150,

                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    image: DecorationImage(image: NetworkImage('https://miro.medium.com/v2/1*8ZhgsyCNQRDaKEB7Rk_Udw.jpeg'))
                                ),

                                width: double.infinity,


                              ),
                            ),
                          ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text.rich(

                                    TextSpan(
                                      children: [
                                        WidgetSpan(
                                          child: Text('${cubit.longitude}' ,style: AppStyles.bold18(context).copyWith(color: AppColors.selectedColor),textAlign: TextAlign.center,),
                                        ),
                                      ],
                                      text: 'Long\n',
                                      style: AppStyles.bold18(context).copyWith(color: AppColors.black),

                                    ),
                                    textAlign: TextAlign.center


                                ),  Text.rich(

                                    TextSpan(
                                      children: [
                                        WidgetSpan(
                                          child: Text('${cubit.latitude}' ,style: AppStyles.bold18(context).copyWith(color: AppColors.selectedColor),textAlign: TextAlign.center,),
                                        ),
                                      ],
                                      text: 'lat\n',
                                      style: AppStyles.bold18(context).copyWith(color: AppColors.black),

                                    ),
                                    textAlign: TextAlign.center


                                ),
                              ],
                            ),
                          ),
                        ),
                    ]),
                    SizedBox(height: 20,),
                    Divider(thickness: 1,color: AppColors.mainColor,),
                    Row(
                      children: [
                        Expanded(
                            flex: 2,child: CustomFormField(hint: '${AppLocalizations.of(context)?.translate(keyString.add_branch)}', validator: (v){},controller: cubit.branchName,)),
                        SizedBox(width: 10,),
                        Expanded(

                            child: CustomButton
                              (
                              height: 50,
                              onTap: (){
                                cubit.clientBranchs?.add(client!.copyWith(
                                  nameAr: cubit.branchName.text,
                                  createdBy: userData?.nameAr,
                                ));
                                setState(() {

                                });
                                cubit.branchName.clear();

                              }, text: '${AppLocalizations.of(context)?.translate(keyString.add_branch)}',))
                      ],
                    ),
                    if(cubit.clientBranchs!=null&&cubit.clientBranchs!.isNotEmpty)
                      SizedBox(
                        height: 200.h,
                        child: ListView.separated(

                          separatorBuilder: (context, index) => Divider(color: AppColors.mainColor,),
                          itemCount: cubit.clientBranchs?.length??0,
                          itemBuilder: (context, index) {
                            var branch = cubit.clientBranchs![index];
                            return ListTile(

                              title:  Text('${branch.nameAr}'),
                              trailing: IconButton(icon: const Icon(Icons.delete,color: Colors.red,),onPressed: (){
                                cubit.clientBranchs?.removeAt(index);
                                setState(() {

                                });
                              },),

                            );
                          },
                        ),
                      ),
                    SizedBox(height: 20,),
                    SizedBox(
                      width: 300,
                      child: CustomButton(
                        height: 50,
                        onTap: () {
                          client?.isCollectTypeByInvoice=false;
                          cubit.updateClient(client!);
                        },
                        text: '${AppLocalizations.of(context)?.translate(keyString.update_client)}',),
                    )
                  ],
                ),
              ),
            );
            },
          ),
        );
      },
    );
  }
}
