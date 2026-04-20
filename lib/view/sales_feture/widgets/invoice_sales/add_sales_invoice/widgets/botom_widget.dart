
import 'dart:async';
import 'dart:io';

import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/view/home_feture/dashboard_layout.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/local_service/cubit/local_cubit.dart';

class BotomWidget extends StatefulWidget {
  BotomWidget({Key? key}) : super(key: key);

  @override
  State<BotomWidget> createState() => _BotomWidgetState();
}

class _BotomWidgetState extends State<BotomWidget> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Timer? debounce;
  final discountFormatter = NumberFormat('#.###', 'en_US');

  FocusNode focusNode = FocusNode();

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }
  Widget _paymentItem({
    required BuildContext context,
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.selectedColor
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 20,
                color: isSelected ? Colors.white : Colors.grey,
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        double totalAmount = cubit.totalPrice;
        return Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Divider(
                color: AppColors.mainColor,
                height: 1,
              ),
             // if(userData?.allowToGiveDiscount==true)
              ///
        //       if(cubit.invoiceInit?.obj?.allowToGiveDiscount==true)
        //       Padding(padding: EdgeInsets.all(8.0),
        //
        //       child: Row(
        //     children: [
        //
        //       Icon(Icons.warning, color: AppColors.error),
        //       Expanded(
        //         child: Text(
        //           '${AppLocalizations.of(context)!.translate(keyString.note_This_discount_is_applied_to_the_total_bill)}',
        //           textAlign: TextAlign.center,
        //           style: AppStyles.bold18(context)
        //               .copyWith(color: AppColors.error),
        //         ),
        //       ),
        //       Icon(Icons.warning, color: AppColors.error),
        //
        //     ],
        // )
        //       ),
              ///
            //  if(userData?.allowToGiveDiscount==true)
              ///need to fix the discount for all of the invoice



              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    if(cubit.invoiceInit?.obj?.allowToGiveDiscount==true)
                      Expanded(
                      child: CustomFormField(
                      label: '${AppLocalizations.of(context)!.translate(keyString.discount_percentage)}',
                        controller: cubit.allDiscountPersentageController,
                        keyboardType: TextInputType.number,
                      hint: '${AppLocalizations.of(context)!.translate(keyString.discount)}',

                        onChanged: (value) {
                          if (debounce?.isActive ?? false) debounce?.cancel();
                          debounce = Timer(Duration(milliseconds: 300), () {
                            //cubit.clearDiscountsFromItems();
                           cubit.m_clearDiscountsFromItemsWithPresentage();
                          });

                        },
                        validator: (value) {

                          if (double.parse(value!.isNotEmpty ? value : '0.0')  > totalAmount) {
                            return '${AppLocalizations.of(context)!.translate(keyString.discount_higher_than_total)}';
                          }
                          if (double.parse(value.isNotEmpty ? value : '0.0')< 0) {
                            return '${AppLocalizations.of(context)!.translate(keyString.discount_lower_than_zero)}';
                          }

                          if (double.parse(value.isNotEmpty ? value : '0.0') < totalAmount) {
                            return null;
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 10,),
                    if(cubit.invoiceInit?.obj?.allowToGiveDiscount==true)

                      Expanded(
                        child: CustomFormField(
                          label:'${AppLocalizations.of(context)!.translate(keyString.discount)}' ,

                          controller: TextEditingController(
                            text: cubit.displayNum(
                              cubit.allDiscountController.text.isNotEmpty
                                  ? double.tryParse(cubit.allDiscountController.text) ?? 0
                                  : 0
                            ),
                          ),
                          //  textDirection: TextDirection.rtl,
                          keyboardType: TextInputType.number,
                          // decoration: InputDecoration(
                          // hintTextDirection: TextDirection.rtl,
                          hint: '${AppLocalizations.of(context)!.translate(keyString.discount)}',
                          //   border: OutlineInputBorder(),
                          // ),
                          onChanged: (value) {
                            if (debounce?.isActive ?? false) debounce?.cancel();
                            debounce = Timer(Duration(milliseconds: 300), () {
                              //cubit.clearDiscountsFromItems();
                              cubit.m_clearDiscountsFromItems();
                            });

                          },
                          validator: (value) {

                            if (double.parse(value!.isNotEmpty ? value : '0.0')  > totalAmount) {
                              return '${AppLocalizations.of(context)!.translate(keyString.discount_higher_than_total)}';
                            }
                            if (double.parse(value.isNotEmpty ? value : '0.0')< 0) {
                              return '${AppLocalizations.of(context)!.translate(keyString.discount_lower_than_zero)}';
                            }

                            if (double.parse(value.isNotEmpty ? value : '0.0') < totalAmount) {
                              return null;
                            }
                            return null;
                          },
                        ),
                      ),
                  ],
                ),
              ),
            // if(userData?.isSalesRepresentative==false)

                if(cubit.invoiceInit?.obj?.possibilityOfChangingPaymentType==true)
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 8),
                    child: Container(
                      padding:  EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.selectedColor,)
                      ),
                      child: Row(
                        children: [
                          _paymentItem(
                            context: context,
                            title: AppLocalizations.of(context)!
                                .translate(keyString.cash),
                            icon: Icons.payments_rounded,
                            isSelected: cubit.paymentType == 1,
                            onTap: () {
                              cubit.changePaymentType(1);
                              cubit.debtController.clear();
                              cubit.updateFieldValues( totalAmount, 'cash');
                            },
                          ),
                          _paymentItem(
                            context: context,
                            title: AppLocalizations.of(context)!
                                .translate(keyString.credit),
                            icon: Icons.credit_card_rounded,
                            isSelected: cubit.paymentType == 2,
                            onTap: () {
                              cubit.changePaymentType(2);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
              // Padding(
              //   padding: EdgeInsets.symmetric(horizontal: 8.0),
              //   child: DropdownButtonFormField<int>(
              //     decoration: InputDecoration(
              //       labelText: '${AppLocalizations.of(context)!.translate(keyString.paymentType)}',
              //       border: OutlineInputBorder(),
              //     ),
              //     value: (cubit.paymentType == 1 || cubit.paymentType == 2)
              //         ? cubit.paymentType
              //         : 1,
              //
              //     onChanged: (int? value) {
              //       cubit.changePaymentType(value);
              //       if (value == 1) {
              //         cubit.debtController.clear();
              //         cubit.updateFieldValues(cubit, totalAmount, 'cash');
              //       }
              //     },
              //     items: [
              //       DropdownMenuItem<int>(
              //         value: 1,
              //         child: Text('${AppLocalizations.of(context)!.translate(keyString.cash)}'),
              //       ),
              //       DropdownMenuItem<int>(
              //         value: 2,
              //         child: Text('${AppLocalizations.of(context)!.translate(keyString.credit)}'),
              //       ),
              //     ],
              //   ),
              // ),
              SizedBox(height: 10.h),

              // Row with Cash, Visa, and Debt fields
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                   // if(userData?.isSalesRepresentative==false)

                    //  if(cubit.invoiceInit?.obj?.isSalesPerson==false)
                    Expanded(
                      child: TextFormField(
                        controller: cubit.cashController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: '${AppLocalizations.of(context)!.translate(keyString.cash)}',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) {
                          cubit.updateFieldValues( totalAmount, 'cash');
                        },
                      ),
                    ),
                  //  if(userData?.isSalesRepresentative==false)

                   // if(cubit.invoiceInit?.obj?.isSalesPerson==false)
                    SizedBox(width: 10.w),
                 //   if(userData?.isSalesRepresentative==false)

                 //   if(cubit.invoiceInit?.obj?.isSalesPerson==false)
                    Expanded(
                      child: TextFormField(
                        controller: cubit.visaController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: '${AppLocalizations.of(context)!.translate(keyString.visa)}',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) {
                          cubit.updateFieldValues( totalAmount, 'visa');
                        },
                      ),
                    ),
                    SizedBox(width: 10.w),
                    if (cubit.paymentType == 2
                    //||
                       // userData?.isSalesRepresentative==true
        //cubit.invoiceInit?.obj?.isSalesPerson==true
                    )
                      Expanded(
                        child: TextFormField(
                          controller: cubit.debtController,
                          keyboardType: TextInputType.number,


                          decoration: InputDecoration(
                            labelText: '${AppLocalizations.of(context)!.translate(keyString.credit)}',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (value) {
                            cubit.updateFieldValues( totalAmount, 'debt');
                          },
                        ),
                      ),
                  ],
                ),
              ),




              Divider(
                color: AppColors.mainColor,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
        '${AppLocalizations.of(context)!.translate(keyString.totalAmount)} : ${((cubit.dSelectedItems.fold(0.0, (p, e) => p + e.totalAfterVat) * 100).truncateToDouble() / 100.0)}',
                    style: AppStyles.bold18(context)
                        .copyWith(color: AppColors.black),
                  ),   ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        print(cubit.paymentType);
                        // print('depit ${cubit.debtController.text}');
                        // print('cash ${cubit.cashController.text}');
                        if (formKey.currentState!.validate()) {
                          // if (cubit.selectedItems.isNotEmpty) {
                          //   print('selectedItems');
                          //   cubit.createInvoice();
                          // }
                          if (cubit.dSelectedItems.isNotEmpty) {
                            cubit.dSelectedItems.forEach((element) {
                              print('price ${element.pricePerPiece}');
                              print('price w vat ${element.priceIncludeVat}');
                              print('price not vat ${element.priceWithoutVat}');
                              print(' vat ${element.vatAmount}');
                              print(' p after de ${element.priceAfterDiscount}');
                              print(' t p after vat ${element.totalAfterVat}');
                              print(' qty ${element.quantity}');
                              print(' dis ${element.discount}');
                              print(' dis per ${element.discountPersentage}');
                            });

            cubit.D_createInvoice();
                          }
                        }
                      },
                      child: state is CreateInvoiceLoadingState
                          ? CircularProgressIndicator(
                              color: AppColors.white,
                            )
                          : Icon(
                              Icons.done,
                              color: AppColors.white,
                            )),

                ],
              ),
              SizedBox(
                height: 10.h,
              )
            ],
          ),
        );
      },
      listener: (context, state) {
        if (state is CreateInvoiceLoadingState) {
          Utils.showLoadingScreen(context);
        }
       if(Platform.isWindows||Platform.isMacOS){
         var cubit = InvoiceCubit.get(context);
         // if(state is CreateInvoiceSuccessState){
         //    print('state is $state');
         //    print('state is ${state is CreateInvoiceSuccessState}');
         //    print('state is ${IfInvoideApproved}');
         //    print('state is ${state.invoiceId}');
         //  }
         if(state is GetProductQuntityErrorState){
           Utils.snackBarFailed(context, message: state.message);
         }
         if (state is CreateInvoiceSuccessState) {


           print(' ==============done=====================');
           print(' m Print Invoice ${state.invoiceId}');
           print('  ${cubit.invoiceInit?.obj?.printInvAuto==true}');
           print(' ==============done=====================');

           Utils.hideLoadingScreen(context);

           if(
           // IfInvoideApproved==true
           cubit.invoiceInit?.obj?.printInvAuto==true
               &&state.invoiceId != 'تحت الاعتماد') {
             Utils.snackBarSuccess(context,
                 message: '${AppLocalizations.of(context)!.translate(
                     keyString.invoice_added_successfully)}');


             showDialog(
               context: context,
               barrierDismissible: false,
               builder: (BuildContext context) {
                 return Center(
                   child: Column(
                     mainAxisSize: MainAxisSize.min,
                     children: [
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Container(
                             width: 127,
                             child: Center(
                                 child:

                                 Row(
                                   mainAxisAlignment: MainAxisAlignment.spaceAround,
                                   children: [
                                     GestureDetector(
                                       onTap: () async {
                                         print('Print Invoice ${state.invoiceId}');

                                         Utils.printLayout(
                                             context,
                                             await cubit.printInvoice(
                                                 context: context,
                                                 printType: 1,
                                                 id: num.parse(state.invoiceId)));
                                         BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
                                       },
                                       child: Column(
                                         mainAxisSize: MainAxisSize.min,
                                         mainAxisAlignment: MainAxisAlignment.center,
                                         crossAxisAlignment: CrossAxisAlignment.center,
                                         children: [
                                           SizedBox(height: 10,),
                                           Icon(
                                             Icons.print,
                                             color: AppColors.mainColor,
                                           ),
                                           Text('A4',style: TextStyle(
                                               fontSize: 12,
                                               color: AppColors.mainColor,
                                               fontWeight: FontWeight.bold
                                           ),)
                                         ],
                                       ),),
                                     GestureDetector(
                                       onTap: () async {
                                         print('Print Invoice ${state.invoiceId}');

                                         Utils.printLayout(
                                             context,
                                             await cubit.printInvoice(
                                                 context: context,
                                                 printType: 2,
                                                 id: num.parse(state.invoiceId)));
                                         BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
                                       },
                                       child: Column(
                                         mainAxisSize: MainAxisSize.min,
                                         mainAxisAlignment: MainAxisAlignment.center,
                                         crossAxisAlignment: CrossAxisAlignment.center,
                                         children: [
                                           SizedBox(height: 10,),
                                           Icon(
                                             Icons.print,
                                             color: AppColors.mainColor,
                                           ),
                                           Text('Ibson',style: TextStyle(
                                               fontSize: 12,
                                               color: AppColors.mainColor,
                                               fontWeight: FontWeight.bold
                                           ),)
                                         ],
                                       ),),
                                     GestureDetector(
                                       onTap: () async {
                                         print('Print Invoice ${state.invoiceId}');

                                         Utils.printLayout(
                                             context,
                                             await cubit.printInvoice(
                                                 context: context,
                                                 printType: 3,
                                                 id: num.parse(state.invoiceId)));
                                         BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
                                       },
                                       child: Column(
                                         mainAxisSize: MainAxisSize.min,
                                         mainAxisAlignment: MainAxisAlignment.center,
                                         crossAxisAlignment: CrossAxisAlignment.center,
                                         children: [
                                           SizedBox(height: 10,),
                                           Icon(
                                             Icons.print,
                                             color: AppColors.mainColor,
                                           ),
                                           Text('Small',style: TextStyle(
                                               fontSize: 12,
                                               color: AppColors.mainColor,
                                               fontWeight: FontWeight.bold
                                           ),)
                                         ],
                                       ),),
                                   ],
                                 )
                             ),
                             decoration: BoxDecoration(
                                 borderRadius: BorderRadius.only(
                                   topLeft: context
                                       .read<LocaleCubit>()
                                       .state ==
                                       Locale('en')
                                       ? Radius.circular(10)
                                       : Radius.circular(0),
                                   topRight: context
                                       .read<LocaleCubit>()
                                       .state ==
                                       Locale('en')
                                       ? Radius.circular(0)
                                       : Radius.circular(10),
                                 ),
                                 color: Colors.white),
                             padding: EdgeInsets.all(10),
                           ),
                           Container(
                             width: 2,
                             height: 68,
                             child: Container(
                               width: 1,
                               color: AppColors.mainColor,
                             ),
                           ),

                           Container(
                             width: 70,
                             child: Center(
                               child: IconButton(
                                   onPressed: () async {
                                     await sharePdf(
                                         context,
                                         await cubit.printInvoice(
                                             context: context,
                                             id: num.parse(state.invoiceId)));
                                     BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
                                   },
                                   icon: Icon(
                                     Icons.share,
                                     color: AppColors.mainColor,
                                   )),
                             ),
                             decoration: BoxDecoration(
                                 borderRadius: BorderRadius.only(
                                   topLeft: context
                                       .read<LocaleCubit>()
                                       .state ==
                                       Locale('en')
                                       ? Radius.circular(0)
                                       : Radius.circular(10),
                                   topRight: context
                                       .read<LocaleCubit>()
                                       .state ==
                                       Locale('en')
                                       ? Radius.circular(10)
                                       : Radius.circular(0),
                                 ),
                                 color: Colors.white),
                             padding: EdgeInsets.all(10),
                           ),
                         ],
                       ),
                       SizedBox(
                         width: 150,
                         child: Divider(
                           height: 0,
                           thickness: 2,
                           color: AppColors.mainColor,
                         ),
                       ),
                       Container(
                         padding: EdgeInsets.only(bottom: 10, top: 10),
                         width: 200,
                         decoration: BoxDecoration(
                             borderRadius: BorderRadius.only(
                                 bottomLeft: Radius.circular(10),
                                 bottomRight: Radius.circular(10)),
                             color: Colors.white),
                         child: Center(
                           child: ElevatedButton(
                             onPressed: () {
                               cubit.getInvoices(
                                   branchID: BrId ?? 1,
                                   screenSetingId: cubit.selectedScreenSetting?.id
                               );
                               cubit.D_clearSelectedItems();
                               //BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
                               Utils.navigateTo(context, DashboardLayout());
                             },
                             child: Text(
                               '${AppLocalizations.of(context)!.translate(
                                   keyString.close)}',
                               style: AppStyles.bold16(context)
                                   .copyWith(color: AppColors.white),
                             ),
                           ),
                         ),
                       ),
                     ],
                   ),
                 );
               },
             );
           }

           if(
           //IfInvoideApproved==true
           cubit.invoiceInit?.obj?.printInvAuto==true
               &&state.invoiceId == 'تحت الاعتماد'){

             Utils.snackBarSuccess(context, message: '${AppLocalizations.of(context)!.translate(keyString.invoice_added_successfully_to_waiting)}');
             cubit.D_clearSelectedItems();
             BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
           }
           if(
           //IfInvoideApproved==false
           cubit.invoiceInit?.obj?.printInvAuto==false
           ) {
             Utils.snackBarSuccess(context,
                 message: '${AppLocalizations.of(context)!.translate(
                     keyString.invoice_added_successfully_to_waiting)}');
             cubit.D_clearSelectedItems();
             BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
           }
           cubit.offlineMode=false;
           cubit.deleteOfflineInvoice( cubit.offlineindex);


         }

         if(state is CreateInvoiceErrorState){
           Utils.hideLoadingScreen(context);
           BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
           Utils.snackBarFailed(context, message: state.error);
         }

        }
      },
    );
  }
}
