import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/widgets/custom_button.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/all_product_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/items_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../../../../../../../core/network/local/connectivty_service.dart';
import '../../../../../../../core/utils/utils.dart';
import '../../../../../../../core/widgets/image_from_base64.dart';

class MProductList extends StatefulWidget {
   MProductList({Key? key, required this.items, required this.searchItems}) : super(key: key);
  final List<ItemGroups> items;
  final List<ItemsUnits> searchItems ;

  @override
  State<MProductList> createState() => _MProductListState();
}

class _MProductListState extends State<MProductList> {
  late TextEditingController priceController;
  List<ItemsUnits>? itemUnits = [];

  @override
  void initState() {
    super.initState();
    var cubit =  InvoiceCubit.get(context);
    cubit.getInvoiceInit(context);
    // if(cubit.offlineMode ){
    // getOffline();
    // }
    priceController = TextEditingController();

    // 2. Process the data ONLY ONCE when the widget is created
    prepareData();
  }

  void prepareData() {
    itemUnits = []; // Reset local list

    // 1. Handle search items (no modification to preserve search integrity)
    if (widget.searchItems.isNotEmpty) {
      itemUnits?.addAll(widget.searchItems);
    }

    // 2. Handle main items with "Safe Formatting"
    if (widget.items.isNotEmpty) {
      for (var element in widget.items) {
        element.item?.forEach((e) {
          e.itemUnits?.forEach((value) {
            String itemNameAr = e.nameAr ?? '';
            String unitNameAr = value.nameAr ?? '';
            String itemNameEn = e.nameEn ?? '';
            String unitNameEn = value.nameEn ?? '';

            // SAFE CHECK: Only add prefix if it's not already there
            if (!unitNameAr.startsWith('$itemNameAr -')) {
              value.nameAr = '$itemNameAr - $unitNameAr';
            }
            if (!unitNameEn.startsWith('$itemNameEn -')) {
              value.nameEn = '$itemNameEn - $unitNameEn';
            }

            value.HasBonus = e.HasBonus;
            itemUnits?.add(value);
          });
        });
      }
    }
  }

  List<ItemsUnits> getDisplayList(InvoiceCubit cubit) {
    if (widget.searchItems.isNotEmpty) {
      return widget.searchItems;
    }

    if (cubit.selectedGroup != null && cubit.isSelected) {
      List<ItemsUnits> groupItems = [];
      cubit.selectedGroup?.item?.forEach((element) {
        String itemNameAr = element.nameAr ?? '';
        String itemNameEn = element.nameEn ?? '';

        element.itemUnits?.forEach((unit) {
          // ALSO APPLY SAFE CHECK HERE for Category Selection
          // Safely get names or default to empty string
          String currentNameAr = unit.nameAr ?? '';
          String itemNameAr = element.nameAr ?? '';

// Check if it already starts with the prefix to avoid duplication
          if (!currentNameAr.startsWith('$itemNameAr -')) {
            unit.nameAr = '$itemNameAr - $currentNameAr';
          }

// Do the same for English
          String currentNameEn = unit.nameEn ?? '';
          String itemNameEn = element.nameEn ?? '';

          if (!currentNameEn.startsWith('$itemNameEn -')) {
            unit.nameEn = '$itemNameEn - $currentNameEn';
          }
          groupItems.add(unit);
        });
      });
      return groupItems;
    }

    return itemUnits ?? [];
  }

  @override
  void dispose() {
    priceController.dispose();
    itemUnits= [];
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
        // if(InvoiceCubit.get(context).offlineMode&&state is GetInvoiceInitSuccessState ){
        //   getOffline ();
        //   InvoiceCubit.get(context).updatePaymentControllers();
        // }
        if(state is GetItemOfferLoadingState){
          Utils.showLoadingScreen(context);
        }
        if(state is GetItemOfferErrorState){
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if (state is GetInvoiceInitSuccessState && InvoiceCubit.get(context).offlineMode) {
          InvoiceCubit.get(context).getOffline();
        }

        if(state is GetItemOfferSuccessState){
          Utils.hideLoadingScreen(context);
        }
        if(state is GetProductQuntityLoadingState){
          Utils.showLoadingScreen(context);
        }
        if(state is GetProductQuntityErrorState){
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.message);
        }

        if(state is GetProductQuntitySuccessState){
          Utils.hideLoadingScreen(context);
        }
      },
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        final List<ItemsUnits> displayList = getDisplayList(cubit);

        if(widget.searchItems.isNotEmpty){

          widget.searchItems.forEach((element) {
            itemUnits?.add(element);
          });
        }
        // if(widget.items.isNotEmpty) {
        //   widget.items.forEach((element) {
        //     element.item?.forEach((e) {
        //       e.itemUnits?.forEach((value) {
        //         // if(value.nameEn == null || value.nameEn==''||value.nameEn=='undefined - Unit'||value.nameEn=='undefined') {
        //         // print('------------------------------------');
        //         // print('value name ${value.nameEn}');
        //         // print('e name ${e.nameEn}');
        //         // print('------------------------------------');
        //         //
        //         // value.nameEn = e.nameEn;
        //         // }
        //        var unit= value.nameAr;
        //         value.nameAr = ('${e.nameAr} - ${unit.toString()}');
        //         var uniten= value.nameEn;
        //         value.nameEn = ('${e.nameEn} - ${uniten.toString()}');
        //         value.HasBonus = e.HasBonus;
        //         itemUnits.add(value);
        //       });
        //     });
        //   });
        // }
        List itemGrooup = [];
        cubit.selectedGroup?.item?.forEach((element) {
          element.itemUnits?.forEach((e) {
            itemGrooup.add(e);
          });
        });
        return Expanded(
          child: MediaQuery.of(context).size.width < 720 ?ListView.builder(
            itemCount:displayList.length,
            // cubit.selectedGroup != null && cubit.isSelected
            //     ? itemGrooup.length
            //     : itemUnits?.length,
            itemBuilder: (context, index) {
              ItemsUnits item = displayList[index];

              // cubit.selectedGroup != null && cubit.isSelected
              //     ? itemGrooup[index]
              //     : itemUnits?[index];

              return InkWell(
                // onLongPress: (){
                //   showDialog(context: context, builder: (context){
                //     return bottomWidget(item, cubit,context);
                //   });
                // },
                onTap: () async{
                  if(cubit.selectedClient==null){
                    Utils.snackBarFailed(context, message: 'من فضلك اختر العميل اولا');
                    return;
                  }
                  cubit.quantityController.text = '1';
                  cubit.selectedItemUnit = item;
                  //cubit.selectedItemUnit?.price=12;


                  if (!ConnectivityService().hasConnection ||cubit.noConnection) {
                  print('offline');
                    cubit.D_AddItemToList(); // بدون API
                    return;
                  }else  {
                          if (item.barcode == null)
                            await cubit
                                .getItemPrice(cubit.selectedItemUnit?.id);
                          if (item.barcode != null)
                            cubit.getItemOffer(item.barcode!,cubit.selectedItemUnit?.id);
                        }

                        print('client id  ${cubit.selectedClient?.id}');
                  print('item barcode ${item.barcode}');
                  print('item barcode ${item.code}');
                  print('item id${item.id}');
                  print('item id${item.unitId}');
                  print('item vat${item.vat}');
                  print('price${cubit.dSelectedItems.length}');
                  print('price${cubit.dSelectedItems.length}');

                  print('disc ${cubit.discountController.text}');
                  print('total price ${cubit.totalPrice}');
                  print('quantity ${cubit.quantityController.text}');
                },
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: Offset(0, 3), // changes position of shadow
                      ),
                    ],
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child:(item.itemImages!=null &&item.itemImages!.isNotEmpty)?  base64ToImage(item.itemImages?[0].image??''):

                      Image.asset(
                        'assets/images/product_bg.jpg',
                        fit: BoxFit.cover,
                        width: 60, // Set width for leading image
                        height: 60, // Set height for leading image
                      ),
                    ),

                    // title: Text(
                    //
                    //        item.nameAr ?? '',
              title: Text(
                      context.read<LocaleCubit>().state == Locale('en')
                          ? item.nameEn ?? ''
                          : item.nameAr ?? '',
                      maxLines: 3, // Adjusting title text to fit
                      overflow: TextOverflow.ellipsis, // Prevent overflow
                    ),
                    subtitle: Text(
                      '${item.price} ${AppLocalizations.of(context)!.translate(keyString.ryial)}',
                      style: AppStyles.regular14(context).copyWith(color: AppColors.selectedColor),
                    ),
                  ),
                ),
              );
            },
          ):GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount:MediaQuery.sizeOf(context).width > 1659 ? 3 : 2,
              childAspectRatio:
              MediaQuery.sizeOf(context).width > 550 ? 0.75 : 0.64,
              crossAxisSpacing: 5.w,
              mainAxisSpacing: 5.h,
            ),
            itemCount:displayList.length,
            // cubit.selectedGroup != null && cubit.isSelected
            //     ? itemGrooup.length
            //     : itemUnits?.length,
            itemBuilder: (context, index) {
              print(MediaQuery.sizeOf(context).width);
              ItemsUnits item = displayList[index];

              // cubit.selectedGroup != null && cubit.isSelected
              //     ? itemGrooup[index]
              //     : itemUnits?[index];

              return InkWell(
                onTap: () {
                  if(cubit.selectedClient==null){
                    Utils.snackBarFailed(context, message: 'من فضلك اختر العميل اولا');
                    return;
                  }
                  cubit.selectedItemUnit = item;
                  cubit.quantityController.text = '1';
if(item.barcode==null) {
                          cubit.D_AddItemToList();
                          cubit.getProductQuntity();
                        }
                        if(item.barcode!=null)
                    cubit.getItemOffer(item.barcode!,cubit.selectedItemUnit?.id);




                  print('client id  ${cubit.selectedClient?.id}');
                  print('item barcode ${item.barcode}');
                  print('item barcode ${item.code}');
                  print('item id ${item.id}');
                  print('item id ${item.unitId}');
                  print('item vat${item.vat}');
                  print('price${cubit.dSelectedItems.length}');

                  print('disc ${cubit.discountController.text}');
                  print('total price ${cubit.totalPrice}');
                  print('quantity ${cubit.quantityController.text}');
                },
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: Offset(0, 3), // changes position of shadow
                      ),
                    ],
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'assets/images/product_bg.jpg',
                          fit: BoxFit.cover,
                          width: double.infinity, // Set width for leading image
height:MediaQuery.sizeOf(context).width > 1659 ? 90:null,
                        ),
                      ),
                      ListTile(

                        title: Text(
                          //context.read<LocaleCubit>().state == Locale('en')
                          //? item.nameEn ?? ''
                          // :
                          item.nameAr ?? '',
                          maxLines: 3, // Adjusting title text to fit
                          overflow: TextOverflow.ellipsis, // Prevent overflow
                        ),
                        subtitle: Text(
                          '${item.price} ${AppLocalizations.of(context)!.translate(keyString.ryial)}',
                          style: AppStyles.regular14(context).copyWith(color: AppColors.selectedColor),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          /// the gire view
          // child: GridView.builder(
          //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //     crossAxisCount: 2,
          //     childAspectRatio:
          //         MediaQuery.sizeOf(context).width > 550 ? 0.7 : 0.64,
          //     crossAxisSpacing: 5.w,
          //     mainAxisSpacing: 5.h,
          //   ),
          //   itemCount: cubit.selectedGroup != null && cubit.isSelected
          //       ? itemGrooup.length
          //       : itemUnits.length,
          //   itemBuilder: (context, index) {
          //     ItemsUnits item = cubit.selectedGroup != null && cubit.isSelected
          //         ? itemGrooup[index]
          //         : itemUnits[index];
          //     return InkWell(
          //       onTap: () {
          //         cubit.selectedItemUnit = item;
          //         cubit.quantityController.text = '1';
          //
          //         cubit.D_AddItemToList();
          //
          //         print('item id${item.itemId}');
          //         print('item id${item.id}');
          //         print('item id${item.unitId}');
          //         print('item vat${item.vat}');
          //         print('price${cubit.dSelectedItems.length}');
          //
          //         print('disc ${cubit.discountController.text}');
          //         print('total price ${cubit.totalPrice}');
          //         print('quintity ${cubit.quantityController.text}');
          //       },
          //       child: Container(
          //         margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          //         decoration: BoxDecoration(
          //           color: Colors.white,
          //           borderRadius: BorderRadius.circular(10),
          //           boxShadow: [
          //             BoxShadow(
          //               color: Colors.grey.withOpacity(0.5),
          //               spreadRadius: 1,
          //               blurRadius: 2,
          //               offset: Offset(0, 3), // changes position of shadow
          //             ),
          //           ],
          //           border: Border.all(color: Colors.grey[300]!),
          //         ),
          //         child: Column(
          //           children: [
          //             Expanded(
          //               child: Image.asset(
          //                 'assets/images/product_bg.jpg',
          //                 fit: BoxFit.cover,
          //               ),
          //             ),
          //             ListTile(
          //               title: Text(
          //                 context.read<LocaleCubit>().state == Locale('en')
          //                     ? item.nameEn ?? ''
          //                     : item.nameAr ?? '',
          //                 maxLines: 4,
          //               ),
          //               subtitle: Text(
          //                 '${item.price} ${AppLocalizations.of(context)!.translate(keyString.ryial)}',
          //                 style: AppStyles.regular14(context)
          //                     .copyWith(color: AppColors.selectedColor),
          //               ),
          //             ),
          //           ],
          //         ),
          //       ),
          //     );
          //   },
          // ),
        );
      },
    );
  }Widget bottomWidget(ItemsUnits item, InvoiceCubit cubit, context) {
    final _formKey = GlobalKey<FormState>();

    return StatefulBuilder(
      builder: (context, setStateDialog) {
        return AlertDialog(
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(item.nameAr ?? ''),
                const SizedBox(height: 20),

                /// PRICE FIELD
                Row(
                  children: [
                    Expanded(
                      child: CustomFormField(
                        controller: priceController,
                        keyboardType:
                         TextInputType.number,

                        label: AppLocalizations.of(context)!
                            .translate(keyString.price),
                        hint: item.price.toString().isEmpty?'':item.price.toString(),
                        validator: (v) {
                          final value = num.tryParse(v ?? '');
                          if (value == null) {
                            return 'Price is required';
                          }
                          if (value <= 0) {
                            return 'Price must be greater than 0';
                          }
                          return null;
                        },
                        onFieldSubmitted: (v) {
                          final value = num.tryParse(v);
                          if (value == null) {
                            Utils.snackBarFailed(context, message: 'Price is required');
                          }
                          if (value! <= 0) {
                            Utils.snackBarFailed(context, message: 'Price must be greater than 0');

                          }
                          item.price = value;

                          /// تحديث حالة الزر
                         cubit. isPriceValid.value = value != null && value >= 0;

                          setStateDialog(() {});
                        },
                      ),
                    ),
                    SizedBox(width: 10,),
                    Container(
                      padding: EdgeInsets.only(top:22),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:priceController.text!=''? AppColors.mainColor:AppColors.grey,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed:priceController.text!=''? () {
                            final value = num.tryParse(priceController.text);



                              if (value == null) {
                                Utils.snackBarFailed(context, message: 'Price is required');
                              }
                              if (value! <= 0) {
                                Utils.snackBarFailed(context, message: 'Price must be greater than 0');

                              }


                            print(value);
                            item.price = value;


                            /// تحديث حالة الزر
                            cubit. isPriceValid.value = value != null && value > 0;

                            setStateDialog(() {});
                          }:null,
                          child: Icon(
                            Icons.done,
                            color: AppColors.white,
                          )),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// QUANTITY
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {
                        final q =
                            int.tryParse(cubit.quantityController.text) ?? 1;
                        cubit.quantityController.text = (q + 1).toString();
                        setStateDialog(() {});
                      },
                      icon: const Icon(Icons.add, color: Colors.green),
                    ),
                    Text(
                      cubit.quantityController.text,
                      style: AppStyles.bold20(context)
                          .copyWith(color: AppColors.black),
                    ),
                    IconButton(
                      onPressed: () {
                        final q =
                            int.tryParse(cubit.quantityController.text) ?? 1;
                        if (q > 1) {
                          cubit.quantityController.text = (q - 1).toString();
                          setStateDialog(() {});
                        }
                      },
                      icon: const Icon(Icons.remove, color: Colors.red),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// SAVE BUTTON
                ValueListenableBuilder<bool>(
                  valueListenable:  cubit.isPriceValid,
                  builder: (context, isValid, _) {
                    return CustomButton(
                      height: 50,
                      text: AppLocalizations.of(context)!
                          .translate(keyString.save),
                      color: isValid
                          ? AppColors.mainColor
                          : Colors.grey,
                      onTap: isValid
                          ? () {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }

                        if (item.barcode == null) {
                          cubit.D_AddItemToList();
                        } else {
                          cubit.getItemOffer(item.barcode!,cubit.selectedItemUnit?.id);
                        }

                        Navigator.pop(context);
                      }
                          : (){}, // ❌ disabled
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }}
