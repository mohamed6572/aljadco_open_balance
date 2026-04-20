import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/local_service/cubit/local_cubit.dart';
import '../../../../../../core/local_service/key_string.dart';
import '../../../../../../core/local_service/local_service.dart';

class SelectedItemsList extends StatelessWidget {
  const SelectedItemsList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var cubit = InvoiceCubit.get(context);
    return BlocBuilder<InvoiceCubit, InvoiceState>(builder: (context, state) {
      return cubit.dSelectedItems.isNotEmpty
          ? MediaQuery
          .sizeOf(context)
          .width > 550
          ? Padding(
        padding: const EdgeInsets.all(8.0),
        child: _buildItem(
          context,
        ),
      )
          : Expanded(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: _buildItem(
            context,
          ),
        ),
      )
          : state is GetProductQuntityLoadingState? Center(
        child: CircularProgressIndicator(),
      ): cubit.dSelectedItems.isEmpty?Center(
        child: Text('No Items'),
      ):Container();
    });
  }

  Widget _buildItem(BuildContext context) {
    var cubit = InvoiceCubit.get(context);

    return ListView.builder(
      shrinkWrap: true,
      itemCount: cubit.dSelectedItems.length,
      itemBuilder: (context, index) {
        final item = cubit.dSelectedItems[index];
        return GestureDetector(
          onTap: () {
            print('tapped');
            print(item.product.vat);
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 5.h),
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: (cubit.invoiceInit?.obj?.saleByMinus == true)
                  ? Colors.white
                  : (item.quantity >
                  (item.availableQuantity).clamp(0, double.infinity))
                  ? Colors.red.shade200
                  : Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 3), // changes position of shadow
                ),
              ],
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if(item.hasBonus && item.isGift)
                  GestureDetector(
                    onTap: () {
//                   cubit.allItemsByGroupsList?.forEach((e){
//                     e.item?.forEach((event){
//                       event.itemUnits?.forEach((item){
//                        cubit. allItems.add(item);
//                       });
//                     });
//                   });
// if(cubit.allItems.isNotEmpty)
//                   _showItemSelectionDialog(context, index, cubit);
                    },
                    child: SizedBox(
                      width: double.infinity,
                      child: CustomFormField(
                          hint:
                          ' ${AppLocalizations.of(context)!.translate(keyString
                              .item)} : ${context
                              .read<LocaleCubit>()
                              .state == Locale('en')
                              ? item.product.nameEn
                              : item.product.nameAr}',
                          validator: (value) {}),
                    ),
                  ),
                if(item.isGift == false)
                  Text(
                    //' ${AppLocalizations.of(context)!.translate(keyString.item)} : ${context.read<LocaleCubit>().state == Locale('en') ? item.product.nameEn : item.product.nameAr}',
                    ' ${AppLocalizations.of(context)!.translate(
                        keyString.item)} : ${ item.product.nameAr}',
                    style: AppStyles.bold18(context)
                        .copyWith(color: AppColors.black),
                  ),
                SizedBox(height: 5.h),

                if (cubit.invoiceInit?.obj?.canChangePrice == true&&item.isGift==false&&cubit.invoiceInit?.obj?.priceIncludeVat==true)
               Text(
                    '${AppLocalizations.of(context)!.translate(
                        keyString.price_without_vat)}:',
                    style: AppStyles.regular14(context)
                        .copyWith(color: AppColors.black),
                  ),
                if (cubit.invoiceInit?.obj?.canChangePrice == true&&item.isGift==false&&cubit.invoiceInit?.obj?.priceIncludeVat==true)
                  TextField(
                    controller: TextEditingController(
                      text:item.priceWithoutVat.toStringAsFixed(2),


                    ),
                    keyboardType:
                    TextInputType.numberWithOptions(decimal: true),
                    onSubmitted: (value) {
                      final newPrice = double.tryParse(value);
                      if (newPrice != null) {
                        cubit.D_updateItemPriceWithoutVat(index, cubit.roundToTwoOnce(newPrice));

                      } else {
                        // Optional: Show error message for invalid input
                        // ScaffoldMessenger.of(context).showSnackBar(
                        //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
                        // );
                      }
                    },
                  ),
                SizedBox(height: 10,),
                if (cubit.invoiceInit?.obj?.canChangePrice == true&&item.isGift==false&&cubit.invoiceInit?.obj?.priceIncludeVat==true)
                  Text(
                    '${AppLocalizations.of(context)!.translate(
                        keyString.price_with_vat)}:',
                    style: AppStyles.regular14(context)
                        .copyWith(color: AppColors.black),
                  ),
                if (cubit.invoiceInit?.obj?.canChangePrice == true&&item.isGift==false&&cubit.invoiceInit?.obj?.priceIncludeVat==true)
                  TextField(
                    controller: TextEditingController(
                      text:item.priceIncludeVat.toString(),


                    ),
                    keyboardType:
                    TextInputType.numberWithOptions(decimal: true),
                    onSubmitted: (value) {
                      final newPrice = double.tryParse(value);
                      if (newPrice != null) {
                        cubit.D_updateItemPriceIncludeVat(index, cubit.roundToTwoOnce(newPrice));
                      } else {
                        // Optional: Show error message for invalid input
                        // ScaffoldMessenger.of(context).showSnackBar(
                        //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
                        // );
                      }
                    },
                  ),
                if (cubit.invoiceInit?.obj?.canChangePrice == true&&item.isGift==false&&cubit.invoiceInit?.obj?.priceIncludeVat==true)
                  SizedBox(height: 10,),
                //  if(userData?.allowToChangePrice==true)
                if (cubit.invoiceInit?.obj?.canChangePrice == true&&item.isGift==false)
                  Text(
                    '${AppLocalizations.of(context)!.translate(
                        keyString.price_per_piece)}:',
                    style: AppStyles.regular14(context)
                        .copyWith(color: AppColors.black),
                  ),
                  if (cubit.invoiceInit?.obj?.canChangePrice == true&&item.isGift==false)

                  TextField(
                    controller: TextEditingController(
                      text: item.pricePerPiece.toString(),
                    ),
                    keyboardType:
                    TextInputType.numberWithOptions(decimal: true),
                    onSubmitted: (value) {
                      final newPrice = double.tryParse(value);
                      if (newPrice != null) {
                        cubit.D_updateItemPricePerPiece(
                          index,
                         cubit.roundToTwoOnce(newPrice),
                          clientHasVat: cubit.selectedClient?.vatClient ?? false,
                          clientVat:  item.product.vat?.toDouble()??0.0,
                        );
                      }
                    },
                  ),

                if (cubit.invoiceInit?.obj?.canChangePrice == false||item.isGift==true)
                  Text(
                    '${AppLocalizations.of(context)!.translate(
                        keyString.price_per_piece)}: ${cubit.displayNum(item.pricePerPiece)}',
                    style: AppStyles.regular14(context)
                        .copyWith(color: AppColors.black),
                  ),

                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${AppLocalizations.of(context)!.translate(
                          keyString.vat)}: ${item.product.vat} %',
                      style: AppStyles.regular14(context)
                          .copyWith(color: AppColors.black),
                    ),
                    if (cubit.invoiceInit?.obj?.allowToGiveDiscount == true)
                      Text(
                        '${AppLocalizations.of(context)!.translate(
                            keyString.discount)}: ${cubit.displayNum(item.discount)}',
                        style: AppStyles.regular14(context)
                            .copyWith(color: AppColors.black),
                      ),
                  ],
                ),
                SizedBox(height: 5.h),
                if(!(MediaQuery
                    .sizeOf(context)
                    .width >
                    550))
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${AppLocalizations.of(context)!.translate(keyString
                              .quantity)}: ',
                          style: AppStyles.regular14(context)
                              .copyWith(color: AppColors.black),
                        ),
                        if(item.isGift==true)
                          Text('${item.quantity}',style: AppStyles.bold20(context).copyWith(color: AppColors.mainColor),),
                        if(item.isGift==false)
                        Container(
                          width: 60,
                          child: TextField(
                            controller: TextEditingController(
                              text: item.quantity.toStringAsFixed(1),
                            ),
                            keyboardType:
                            TextInputType.numberWithOptions(decimal: true),
                            onSubmitted: (value) {
                              final newQuntity = double.tryParse(value);
                              if (newQuntity != null) {
                                cubit.D_updateItemQuantity(index, newQuntity);
                              } else {
                                // Optional: Show error message for invalid input
                                // ScaffoldMessenger.of(context).showSnackBar(
                                //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
                                // );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    //   Container(
                    //   width: 80,
                    //   padding: EdgeInsets.symmetric(horizontal: 5.w, vertical:5.h),
                    //   decoration: BoxDecoration(
                    //     border: Border.all(color: AppColors.mainColor),
                    //     borderRadius: BorderRadius.circular(10),
                    //   ),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //     children: [
                    //       InkWell(
                    //         onTap: () {
                    //           cubit.D_increaseItemQuantityForOne(index);
                    //         },
                    //         child: Icon(
                    //           Icons.add,
                    //
                    //           color: AppColors.mainColor,
                    //         ),
                    //       ),
                    //       InkWell(
                    //         onTap: () {
                    //           cubit.D_decreaseItemQuantityForOne(index);
                    //         },
                    //         child: Icon(
                    //           Icons.remove,
                    //
                    //           color: AppColors.mainColor,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),

                    if (cubit.invoiceInit?.obj?.allowToGiveDiscount == true)
                      Row(
                        children: [
                          Text(
                            '${AppLocalizations.of(context)!.translate(
                                keyString.discount_percentage)}: ',
                            style: AppStyles.regular14(context)
                                .copyWith(color: AppColors.black),
                          ),
                          if(item.isGift==true)
                          Text('${item.discountPersentage.toStringAsFixed(2)}%',style: AppStyles.regular14(context).copyWith(color: AppColors.black),),
                          if(item.isGift==false)
                          Container(
                            width: 60,
                            child: TextField(
                              controller: TextEditingController(
                                text:
                                item.discountPersentage.toStringAsFixed(2),
                              ),
                              keyboardType: TextInputType.numberWithOptions(
                                  decimal: true),
                              onSubmitted: (value) {
                                final newDiscount = double.tryParse(value);
                                if (newDiscount != null) {
                                  cubit.D_updateItemDiscount(
                                      index, newDiscount);
                                } else {
                                  // Optional: Show error message for invalid input
                                  // ScaffoldMessenger.of(context).showSnackBar(
                                  //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
                                  // );
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
                if(MediaQuery
                    .sizeOf(context)
                    .width >
                    550)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            '${AppLocalizations.of(context)!.translate(keyString
                                .quantity)}: ',
                            style: AppStyles.regular14(context)
                                .copyWith(color: AppColors.black),
                          ),
                          if(item.isGift==true)
                            Text('${item.quantity}',style: AppStyles.bold20(context).copyWith(color: AppColors.mainColor),),
                          if(item.isGift==false)
                          Container(
                            width: 90,
                            child: TextField(
                              controller: TextEditingController(
                                text: item.quantity.toStringAsFixed(1),
                              ),
                              keyboardType:
                              TextInputType.numberWithOptions(decimal: true),
                              onSubmitted: (value) {
                                final newQuntity = double.tryParse(value);
                                if (newQuntity != null) {
                                  cubit.D_updateItemQuantity(index, newQuntity);
                                } else {
                                  // Optional: Show error message for invalid input
                                  // ScaffoldMessenger.of(context).showSnackBar(
                                  //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
                                  // );
                                }
                              },
                            ),
                          ),
                        ],
                      ),


                      if (cubit.invoiceInit?.obj?.allowToGiveDiscount == true)
                        Row(
                          children: [
                            Text(
                              '${AppLocalizations.of(context)!.translate(
                                  keyString.discount_percentage)}: ',
                              style: AppStyles.regular14(context)
                                  .copyWith(color: AppColors.black),
                            ),
                            if(item.isGift==true)
                            Text('${item.discountPersentage.toStringAsFixed(2)}%',style: AppStyles.regular14(context).copyWith(color: AppColors.black),),
                            if(item.isGift==false)
                            Container(
                              width: 90,
                              child: TextField(
                                controller: TextEditingController(
                                  text:
                                  item.discountPersentage.toStringAsFixed(2),
                                ),
                                keyboardType: TextInputType.numberWithOptions(
                                    decimal: true),
                                onSubmitted: (value) {
                                  final newDiscount = double.tryParse(value);
                                  if (newDiscount != null) {
                                    cubit.D_updateItemDiscount(
                                        index, newDiscount);
                                  } else {
                                    // Optional: Show error message for invalid input
                                    // ScaffoldMessenger.of(context).showSnackBar(
                                    //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
                                    // );
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
                SizedBox(height: 5.h),

                if (!item.isGift)
                  Text(
                    '${AppLocalizations.of(context)!.translate(keyString.product_quntity)}: '
                        '${item.availableQuantity.toString()}',
                    style: AppStyles.regular14(context).copyWith(
                        color: AppColors.black),
                  ),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text(
                        '${AppLocalizations.of(context)!.translate(keyString
                            .totalVat)}: ${cubit.displayNum(item.vatAmount)}',
                        style: AppStyles.bold16(context)
                            .copyWith(color: AppColors.black),
                      ),
                        Text(
                        '${AppLocalizations.of(context)!.translate(keyString
                            .totalAfterDiscount)}: ${cubit.displayNum(item.priceAfterDiscount)}',
                        style: AppStyles.bold16(context)
                            .copyWith(color: AppColors.black),
                      ),

                        Text(
                          '${AppLocalizations.of(context)!.translate(keyString
                              .totalAfterTax)}: ${cubit.displayNum(item.totalAfterVat)}',
                          style: AppStyles.bold16(context)
                              .copyWith(color: AppColors.black),
                        ),

                      ],
                    ),
                    IconButton(
                        onPressed: () {
                          cubit.D_removeItemFromList(index);
                        },
                        icon: Icon(
                          Icons.delete_outline,
                          color: AppColors.error,
                        )),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showItemSelectionDialog(BuildContext context, int index,
      InvoiceCubit cubit) {
    showDialog(
      context: context,
      builder: (context) {
        TextEditingController searchController = TextEditingController();
        return Dialog(
          child: Padding(
            padding: EdgeInsets.all(20), // Ensures full dialog width
            child: Column(
              mainAxisSize: MainAxisSize.min, // Adapts height to content
              children: [
                // Search Bar
                TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    labelText:
                    '${AppLocalizations.of(context)!.translate(
                        keyString.search)}',
                    suffixIcon: Icon(Icons.search),
                  ),
                  onChanged: (value) {
                    cubit.searchProductLocal(value);
                  },
                ),
                SizedBox(height: 10),

                // Handling Empty State
                if (cubit.allItems.isEmpty)
                  Container(
                    alignment: Alignment.center,
                    height: 200, // Minimum height for empty state
                    child: Text(
                      '${AppLocalizations.of(context)!.translate(
                          keyString.no_results)}',
                      style: AppStyles.bold18(context).copyWith(
                          color: AppColors.black),
                    ),
                  )
                else
                // Product List
                  SizedBox(
                    height: 300, // Fixed height for ListView
                    child: ListView.builder(
                      itemCount: cubit.allItems.length,
                      itemBuilder: (context, itemIndex) {
                        final product = cubit.allItems[itemIndex];
                        return ListTile(
                          leading: Icon(Icons.shopping_bag),
                          title: Text(
                            (context
                                .read<LocaleCubit>()
                                .state == Locale('en')
                                ? product.nameEn
                                : product.nameAr) ??
                                '',
                          ),
                          subtitle: Text('${product.barcode ?? ''}'),
                          onTap: () {
                            cubit.D_replaceGiftItem(index, product, context);
                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }


}
// return ListView.builder(
//   shrinkWrap: true,
//   itemCount: cubit.selectedItems.length,
//   itemBuilder: (context, index) {
//     final item = cubit.selectedItems[index];
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 5.h),
//       padding: EdgeInsets.all(10.w),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.5),
//             spreadRadius: 2,
//             blurRadius: 5,
//             offset:
//             Offset(0, 3), // changes position of shadow
//           ),
//         ],
//         border: Border.all(color: Colors.grey[300]!),
//       ),
//       child: Directionality(
//         textDirection: TextDirection.ltr,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//
//             Text(
//               ' الصنف : ${item.product.nameAr}',
//               style: AppStyles.bold18(context)
//                   .copyWith(color: AppColors.black),
//             ),
//             SizedBox(height: 5.h),
//             Text(
//               'سعر الواحدة: ${item.pricePerPiece.toStringAsFixed(1)}',
//               style: AppStyles.regular14(context)
//                   .copyWith(color: AppColors.black),
//             ),
//             SizedBox(height: 5.h),
//             Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [   Container(
//                 width: 80,
//                 padding: EdgeInsets.symmetric(horizontal: 5.w, vertical:5.h),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: AppColors.mainColor),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     InkWell(
//                       onTap: () {
//                         cubit.increaseItemQuantityForOne(index);
//                       },
//                       child: Icon(
//                         Icons.add,
//
//                         color: AppColors.mainColor,
//                       ),
//                     ),
//                     InkWell(
//                       onTap: () {
//                         cubit.decreaseItemQuantityForOne(index);
//                       },
//                       child: Icon(
//                         Icons.remove,
//
//                         color: AppColors.mainColor,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//
//                 Text(
//                   'الكمية: ${item.quantity}',
//                   style: AppStyles.regular14(context)
//                       .copyWith(color: AppColors.black),
//                 ),
//
//
//               ],
//             ),
//             SizedBox(height: 5.h),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 IconButton(
//                     onPressed: () {
//                       cubit.removeItemFromList(index);
//                     },
//                     icon: Icon(
//                       Icons.delete_outline,
//                       color: AppColors.error,
//                     )),
//                 Text(
//                   'الإجمالي: ${item.priceAfterDiscount.toStringAsFixed(2)}',
//                   style: AppStyles.bold16(context)
//                       .copyWith(color: AppColors.black),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   },
// );
