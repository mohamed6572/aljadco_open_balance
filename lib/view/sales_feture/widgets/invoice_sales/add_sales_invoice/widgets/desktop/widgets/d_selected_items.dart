// import 'package:aljadco_open_balance/core/const/colors.dart';
// import 'package:aljadco_open_balance/core/const/styles.dart';
// import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class DSelectedItemsList extends StatelessWidget {
//   const DSelectedItemsList({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     var cubit = InvoiceCubit.get(context);
//     return Expanded(
//       child: Padding(
//         padding:  EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             Directionality(
//              textDirection: TextDirection.rtl,
//
//               child: Table(
//                 border: TableBorder.all(color: AppColors.mainColor),
//                 children: [
//                   TableRow(
//                     children: [
//                       tableRow(context, 'الصنف'),
//                       tableRow(context, 'سعر الواحدة'),
//                       tableRow(context, 'الكمية'),
//                       tableRow(context, 'الاجمالي'),
//                       tableRow(context, ''),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             _buildItem(context,),
//           ],
//         ),
//       ),
//     );
//   }
//   Widget _buildItem(BuildContext context) {
//     var cubit = InvoiceCubit.get(context);
//     return Expanded(
//       child: ListView.builder(
//         shrinkWrap: true,
//         itemCount: cubit.dSelectedItems.length,
//         itemBuilder: (context, index) {
//           final item = cubit.dSelectedItems[index];
//           return Container(
//             margin: EdgeInsets.symmetric(vertical: 5),
//             padding: EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(10),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.5),
//                   spreadRadius: 2,
//                   blurRadius: 5,
//                   offset:
//                   Offset(0, 3), // changes position of shadow
//                 ),
//               ],
//               border: Border.all(color: Colors.grey[300]!),
//             ),
//             child: Directionality(
//               textDirection: TextDirection.rtl,
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//
//                 children: [
//                   SizedBox(
//                     width: 200,
//                     child: Text(
//                       '${item.product.nameAr}',
//                       style: AppStyles.bold18(context)
//                           .copyWith(color: AppColors.black),
//                     ),
//                   ),
//                   Text(
//                     '${item.pricePerPiece.toStringAsFixed(1)}',
//                     style: AppStyles.regular14(context)
//                         .copyWith(color: AppColors.black),
//                   ),
//
//                   Text(
//                     '${item.quantity}',
//                     style: AppStyles.regular14(context)
//                         .copyWith(color: AppColors.black),
//                   ),
//                   Text(
//                     '${item.priceAfterDiscount.toStringAsFixed(2)}',
//                     style: AppStyles.bold16(context)
//                         .copyWith(color: AppColors.black),
//                   ),
//                   Row(
//                     children: [
//                       InkWell(
//                         onTap: () {
//                           cubit.D_increaseItemQuantityForOne(index);
//                         },
//                         child: Icon(
//                           Icons.add,
//
//                           color: AppColors.mainColor,
//                         ),
//                       ),
//                       InkWell(
//                         onTap: () {
//                           cubit.D_decreaseItemQuantityForOne(index);
//                         },
//                         child: Icon(
//                           Icons.remove,
//
//                           color: AppColors.mainColor,
//                         ),
//                       ),
//                       IconButton(
//                           onPressed: () {
//                             cubit.D_removeItemFromList(index);
//                           },
//                           icon: Icon(
//                             Icons.delete_outline,
//                             color: AppColors.error,
//                           )),
//                     ],
//                   ),
//
//
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//   Widget tableRow(BuildContext context, String title) {
//     return Padding(
//       padding:  EdgeInsets.all(8.0),
//       child: Text(
//         title,
//         style: AppStyles.bold16(context)
//             .copyWith(color: AppColors.black),
//       ),
//     );
//   }
// }
import 'dart:io';

import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:flutter/material.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../../core/const/colors.dart';
import '../../../../../../../../core/const/styles.dart';
import '../../../../../../../../core/widgets/custom_form_field.dart';

class DSelectedItemsList extends StatefulWidget {
  const DSelectedItemsList({Key? key}) : super(key: key);

  @override
  _DSelectedItemsListState createState() => _DSelectedItemsListState();
}

class _DSelectedItemsListState extends State<DSelectedItemsList> {
  late List<String> columnOrder;

  @override
  void initState() {
    super.initState();
    // Initialize other things that don't require context
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _initializeColumnOrder();
  }

  void _initializeColumnOrder() {
    columnOrder = [
      AppLocalizations.of(context)!.translate(keyString.item),
      AppLocalizations.of(context)!.translate(keyString.price_per_piece),
      AppLocalizations.of(context)!.translate(keyString.quantity),
      AppLocalizations.of(context)!.translate(keyString.product_quntity),
      AppLocalizations.of(context)!.translate(keyString.discount),
      AppLocalizations.of(context)!.translate(keyString.totalAmount),
      AppLocalizations.of(context)!.translate(keyString.actions),
    ];
  }

  @override
  Widget build(BuildContext context) {
    // Update the localized values if the context rebuilds

    var cubit = InvoiceCubit.get(context);

    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            child: Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              columnWidths: {
                0: FlexColumnWidth(1.5),
                1: FlexColumnWidth(1.4),
                2: FlexColumnWidth(1),
                3: FlexColumnWidth(1),
                4: FlexColumnWidth(1),
                5: FlexColumnWidth(1.4),
                6: FlexColumnWidth(2),
              },
              // defaultColumnWidth: IntrinsicColumnWidth(),
              border: TableBorder.all(color: Colors.black),
            
              children: [
                /// -------------------------------
                ///              HEADER
                /// -------------------------------
                TableRow(
                  children: columnOrder.map((column) {
                    return DragTarget<String>(
                      onAccept: (receivedColumn) {
                        setState(() {
                          int currentIndex = columnOrder.indexOf(column);
                          int draggedIndex = columnOrder.indexOf(receivedColumn);
            
                          var temp = columnOrder[draggedIndex];
                          columnOrder[draggedIndex] = columnOrder[currentIndex];
                          columnOrder[currentIndex] = temp;
                        });
                      },
                      builder: (context, candidateData, rejectedData) {
                        return Draggable<String>(
                          data: column,
                          feedback: Material(
                            child: Container(
                              padding: EdgeInsets.all(8.0),
                              color: Colors.grey,
                              child: Text(
                                column,
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                          child: tableHeaderCell(context, column),
                        );
                      },
                    );
                  }).toList(),
                ),
            
                /// -------------------------------
                ///              DATA ROWS
                /// -------------------------------
                ...List.generate(cubit.dSelectedItems.length, (index) {
                  final item = cubit.dSelectedItems[index];
            
                  return TableRow(
                    children: columnOrder.map((column) {
                      return _buildTableCell(
                        context: context,
                        cubit: cubit,
                        index: index,
                        item: item,
                        column: column,
                      );
                    }).toList(),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTableCell({
    required BuildContext context,
    required InvoiceCubit cubit,
    required int index,
    required dynamic item,
    required String column,
  }) {
    // هنا بالظبط انسخ كل if(column == ...) اللي عندك كما هي بدون أي تعديل
    // فقط ضعهم مكان ما انت كنت عاملهم في ListView.builder

    if (column ==
        '${AppLocalizations.of(context)!.translate(keyString.actions)}') {
      return Row(
        children: [
          IconButton(
            onPressed: () => cubit.D_updateItemQuantity(
                index, (item.quantity + 1).toDouble()),
            icon: Icon(Icons.add, color: Colors.green),
          ),
          IconButton(
            onPressed: () {
              num newQuantity = item.quantity - 1;
              if (newQuantity >= 1) {
                cubit.D_updateItemQuantity(index, (newQuantity).toDouble());
              } else {
                cubit.D_removeItemFromList(index);
              }
            },
            icon: Icon(Icons.remove, color: Colors.red),
          ),
          IconButton(
            onPressed: () => cubit.D_removeItemFromList(index),
            icon: Icon(Icons.delete_outline, color: Colors.red),
          ),
        ],
      );
    }

    /// ---------- باقي الشروط EXACTLY زي اللي في كودك ----------
    if (column ==
        '${AppLocalizations.of(context)!.translate(keyString.item)}') {
      if (item.hasBonus && item.isGift) {
        return GestureDetector(
          onTap: () {
            cubit.allItemsByGroupsList?.forEach((e) {
              e.item?.forEach((event) {
                event.itemUnits?.forEach((item) {
                  cubit.allItems.add(item);
                });
              });
            });
            if (cubit.allItems.isNotEmpty) {
              _showItemSelectionDialog(context, index, cubit);
            }
          },
          child: Text(
            '${item.product.nameAr}',
            style: TextStyle(
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
        );
      }

      return Text(
        '${item.product.nameAr}',
        textAlign: TextAlign.center,
      );
    }

    if (column ==
        '${AppLocalizations.of(context)!.translate(keyString.price_per_piece)}') {
      return (cubit.invoiceInit?.obj?.canChangePrice == true)
          ? TextField(
              controller: TextEditingController(
                text: cubit.displayNum(item.pricePerPiece),
              ),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                ),
                fillColor: Colors.transparent,
                filled: true,
                contentPadding:
                    EdgeInsets.symmetric(vertical: 1, horizontal: 4),
              ),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              onSubmitted: (value) {
                final newPrice = double.tryParse(value);
                if (newPrice != null) {
                  cubit.D_updateItemPricePerPiece(index, newPrice,
                      clientHasVat: cubit.selectedClient?.vatClient == true,
                      clientVat: item.product.vat?.toDouble() ?? 0);
                }
              },
            )
          : Text(
              cubit.displayNum(item.pricePerPiece),
              textAlign: TextAlign.center,
            );
    }

    if (column ==
        '${AppLocalizations.of(context)!.translate(keyString.product_quntity)}') {
      return Text(
        item.availableQuantity.toStringAsFixed(1),
        textAlign: TextAlign.center,
      );

    }
    if (column ==
        '${AppLocalizations.of(context)!.translate(keyString.quantity)}') {
      return  TextField(
        controller: TextEditingController(
          text: item.quantity.toStringAsFixed(1),
        ),
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(0),
          ),
          fillColor: Colors.transparent,
          filled: true,
          contentPadding:
              EdgeInsets.symmetric(vertical: 1, horizontal: 4),
        ),
        keyboardType: TextInputType.numberWithOptions(decimal: true),
        onChanged:Platform.isMacOS||Platform.isWindows? (value) {
          final newQuantity = double.tryParse(value);
          if (newQuantity != null) {
            cubit.D_updateItemQuantity(index, newQuantity);
          } else {
            // Optional: Show error message for invalid input
            // ScaffoldMessenger.of(context).showSnackBar(
            //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
            // );
          }
        }:null,
        onSubmitted: (value) {
          final newQuantity = double.tryParse(value);
          if (newQuantity != null) {
            cubit.D_updateItemQuantity(index, newQuantity);
          } else {
            // Optional: Show error message for invalid input
            // ScaffoldMessenger.of(context).showSnackBar(
            //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
            // );
          }
        }
        );

    }
    if (column ==
        '${AppLocalizations.of(context)!.translate(keyString.discount)}') {
      return (cubit.invoiceInit?.obj?.allowToGiveDiscount == true)
          ? TextField(
              controller: TextEditingController(
                text: item.discountPersentage.toStringAsFixed(1),
              ),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                ),
                fillColor: Colors.transparent,
                filled: true,
                contentPadding:
                    EdgeInsets.symmetric(vertical: 1, horizontal: 4),
              ),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              onSubmitted: (value) {
                final newDiscount = double.tryParse(value);
                if (newDiscount != null) {
                  cubit.D_updateItemDiscount(index, newDiscount);
                } else {
                  // Optional: Show error message for invalid input
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
                  // );
                }
              },
            )
          : Text(cubit.displayNum(item.discountPersentage),
              textAlign: TextAlign.center);
    }

    if (column ==
        '${AppLocalizations.of(context)!.translate(keyString.totalAmount)}') {
      return Text(cubit.displayNum(item.totalAfterVat),
          textAlign: TextAlign.center);
    }

    return Container();
  }

  // Widget _buildItemsList(BuildContext context, InvoiceCubit cubit) {
  //   return Expanded(
  //     child: ListView.builder(
  //       itemCount: cubit.dSelectedItems.length,
  //       itemBuilder: (context, index) {
  //         final item = cubit.dSelectedItems[index];
  //         return Container(
  //           margin: EdgeInsets.symmetric(vertical: 5),
  //           padding: EdgeInsets.all(10),
  //           decoration: BoxDecoration(
  //             color:  (cubit.invoiceInit?.obj?.saleByMinus == true)
  //                 ? Colors.white
  //                 : (item.quantity > (cubit.productsQuntity[index] ?? 0).clamp(0, double.infinity))
  //                 ? Colors.red.shade200
  //                 : Colors.white,
  //             borderRadius: BorderRadius.circular(10),
  //             boxShadow: [
  //               BoxShadow(
  //                 color: Colors.grey.withOpacity(0.5),
  //                 spreadRadius: 2,
  //                 blurRadius: 5,
  //                 offset: Offset(0, 3),
  //               ),
  //             ],
  //             border: Border.all(color: Colors.grey[300]!),
  //           ),
  //           child: Directionality(
  //             textDirection: TextDirection.rtl,
  //             child: Row(
  //               crossAxisAlignment: CrossAxisAlignment.center,
  //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //               children: columnOrder.map((column) {
  //                 if (column == '${AppLocalizations.of(context)!.translate(keyString.actions)}') {
  //                   return Row(
  //                     children: [
  //                       IconButton(
  //                         onPressed: () {
  //
  //                          cubit. D_updateItemQuantity(index, item.quantity + 1,);
  //                         },
  //                         icon: Icon(Icons.add, color: Colors.green),
  //                       ),
  //                       IconButton(
  //                         onPressed: () {
  //                         double  newQuantity = item.quantity - 1;
  //                             if(newQuantity>=1)
  //                               cubit. D_updateItemQuantity(index, newQuantity);
  //                             if(newQuantity<1)
  //                               cubit.D_removeItemFromList(index);
  //
  //
  //                         },
  //                         icon: Icon(Icons.remove, color: Colors.red),
  //                       ),
  //                       IconButton(
  //                         onPressed: () {
  //                           // Delete item
  //                           cubit.D_removeItemFromList(index);
  //                         },
  //                         icon: Icon(Icons.delete_outline, color: Colors.red),
  //                       ),
  //                     ],
  //                   );
  //                 }
  //                 else if (column == '${AppLocalizations.of(context)!.translate(keyString.item)}') {
  //                    if(item.hasBonus&&item.isGift)
  //                    return GestureDetector(
  //                       onTap: (){
  //                         cubit.allItemsByGroupsList?.forEach((e){
  //                           e.item?.forEach((event){
  //                             event.itemUnits?.forEach((item){
  //                               cubit. allItems.add(item);
  //                             });
  //                           });
  //                         });
  //                         if(cubit.allItems.isNotEmpty)
  //                           _showItemSelectionDialog(context, index, cubit);},
  //                       child: SizedBox(
  //                         width: double.infinity,
  //                         child: CustomFormField(
  //                             hint:
  //                             ' ${AppLocalizations.of(context)!.translate(keyString.item)} : ${context.read<LocaleCubit>().state == Locale('en') ? item.product.nameEn : item.product.nameAr}',
  //                             validator: (value) {}),
  //                       ),
  //                     );
  //                if (item.isGift==false)
  //                  return   Expanded(
  //                     child: Text(
  //                       '${
  //                           //context.read<LocaleCubit>().state == Locale('en')?  item.product.nameEn :
  //                       item.product.nameAr}',
  //                       style: TextStyle(color: Colors.black),
  //                     ),
  //                   );
  //                return Container();
  //                 }
  //                 else if (column == '${AppLocalizations.of(context)!.translate(keyString.price_per_piece)}') {
  //                   return (cubit.invoiceInit?.obj?.canChangePrice == true) ?
  //                   Expanded(
  //                     flex: 2,
  //                     //  width: 70,
  //                     child: Padding(
  //                       padding: EdgeInsets.only(left: 20),
  //                       child: TextField(
  //                         controller: TextEditingController(
  //                           text: item.pricePerPiece.toStringAsFixed(1),
  //                         ),
  //
  //                         keyboardType:
  //                         TextInputType.numberWithOptions(decimal: true),
  //                         onSubmitted: (value) {
  //                           final newPrice = double.tryParse(value);
  //                           if (newPrice != null) {
  //                             cubit.D_updateItemPricePerPiece(index, newPrice, clientHasVat: cubit.selectedClient?.vatClient == true, clientVat: item.product.vat?.toDouble() ?? 0);
  //                           } else {
  //                             // Optional: Show error message for invalid input
  //                             // ScaffoldMessenger.of(context).showSnackBar(
  //                             //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
  //                             // );
  //                           }
  //                         },
  //                       ),
  //                     ),
  //                   ):
  //                   (cubit.invoiceInit?.obj?.canChangePrice == false)?
  //                   Expanded(
  //                     child: Text(
  //                       '${AppLocalizations.of(context)!.translate(keyString.price_per_piece)}: ${item.pricePerPiece.toStringAsFixed(1)}',
  //                       style: AppStyles.regular14(context)
  //                           .copyWith(color: AppColors.black),
  //                     ),
  //                   ):
  //
  //
  //                   Expanded(
  //                     child: Text(
  //                       '${item.pricePerPiece.toStringAsFixed(1)}',
  //                       style: TextStyle(color: Colors.black),
  //                     ),
  //                   );
  //                 }
  //                 else if (column == '${AppLocalizations.of(context)!.translate(keyString.discount)}') {
  //                   return Expanded(
  //                     child:  (cubit.invoiceInit?.obj?.allowToGiveDiscount == true)?
  //                     Container(
  //                       //  padding: EdgeInsets.only(left: 20),
  //                       child: TextField(
  //                         controller: TextEditingController(
  //                           text:
  //                           item.discountPersentage.toStringAsFixed(1),
  //                         ),
  //                         keyboardType: TextInputType.numberWithOptions(
  //                             decimal: true),
  //                         onSubmitted: (value) {
  //                           final newDiscount = double.tryParse(value);
  //                           if (newDiscount != null) {
  //                             cubit.D_updateItemDiscount(
  //                                 index, newDiscount);
  //                           } else {
  //                             // Optional: Show error message for invalid input
  //                             // ScaffoldMessenger.of(context).showSnackBar(
  //                             //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
  //                             // );
  //                           }
  //                         },
  //                       ),
  //                     ):Container(),
  //                   );
  //                 }
  //                 else if (column == '${AppLocalizations.of(context)!.translate(keyString.product_quntity)}') {
  //                   return Expanded(
  //                     child:  Text(
  //                       '${cubit.productsQuntity.isEmpty?0: cubit.productsQuntity[index]?.toStringAsFixed(1)??0}',
  //                       style: AppStyles.regular14(context)
  //                           .copyWith(color: AppColors.black),
  //                     ),
  //                   );
  //                 }
  //                 else if (column == '${AppLocalizations.of(context)!.translate(keyString.quantity)}') {
  //                   return Expanded(
  //                     child: Text(
  //                       '${item.quantity}',
  //                       style: TextStyle(color: Colors.black),
  //                     ),
  //                   );
  //                 }
  //                 else if (column == '${AppLocalizations.of(context)!.translate(keyString.totalAmount)}') {
  //                   return Expanded(
  //                     child: Text(
  //                       '${item.priceAfterDiscount.toStringAsFixed(2)}',
  //                       style: TextStyle(color: Colors.black),
  //                     ),
  //                   );
  //                 }
  //                 else {
  //                   return Container(); // Placeholder for any additional columns
  //                 }
  //               }).toList(),
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }
  void _showItemSelectionDialog(
      BuildContext context, int index, InvoiceCubit cubit) {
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
                        '${AppLocalizations.of(context)!.translate(keyString.search)}',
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
                      '${AppLocalizations.of(context)!.translate(keyString.no_results)}',
                      style: AppStyles.bold18(context)
                          .copyWith(color: AppColors.black),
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
                            (context.read<LocaleCubit>().state == Locale('en')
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

  // Reusable header cell for the table
  Widget tableHeaderCell(BuildContext context, String title) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        textAlign: TextAlign.center,
      ),
    );
  }

// Use the list from the cubit
}
