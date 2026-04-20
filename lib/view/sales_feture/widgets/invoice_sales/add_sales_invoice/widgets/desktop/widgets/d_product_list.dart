import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/all_product_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../../core/local_service/local_service.dart';
import '../../../../models/items_model.dart';

class DProductList extends StatefulWidget {
  final List<ItemGroups> items;

  DProductList({Key? key, required this.items}) : super(key: key);

  @override
  _DProductListState createState() => _DProductListState();
}

class _DProductListState extends State<DProductList> {
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    // Initialize a FocusNode for each grid item
    _focusNodes = List.generate(widget.items.length, (index) => FocusNode());
  }

  @override
  void dispose() {
    // Dispose all focus nodes to avoid memory leaks
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        List<ItemsUnits>? itemUnits = [];

        widget.items.forEach((element) {
          element.item?.forEach((e) {
            e.itemUnits?.forEach((value) {
              itemUnits.add(value);
            });
          });

        });
        List itemGrooup =[];
        cubit.selectedGroup?.item?.forEach((element) {

          itemGrooup.add(element);

        });
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.sizeOf(context).width < 1610 ? 2 : 3,
            childAspectRatio: MediaQuery.sizeOf(context).width > 550 ? 0.74 : 0.81,
            crossAxisSpacing: 5.w,
            mainAxisSpacing: 5.h,
          ),
          itemCount: cubit.selectedGroup != null && cubit.isSelected
              ? itemGrooup.length
              : itemUnits.length,
          itemBuilder: (context, index) {
            ItemsUnits item = cubit.selectedGroup != null && cubit.isSelected
                ? itemGrooup[index]
                : itemUnits[index];

            return Focus(
              focusNode: _focusNodes[index],
              onFocusChange: (isFocused) {
                // Trigger UI update when focus changes
                setState(() {});
              },
              child: GestureDetector(
                onTap: () {
                  // Select item and perform necessary actions
                  cubit.selectedItemUnit = item;
                  cubit.quantityController.text = '1';
                  cubit.D_AddItemToList();
                },
                child: Container(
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
                    border: Border.all(
                      color: _focusNodes[index].hasFocus
                          ? AppColors.mainColor
                          : Colors.grey[300]!,
                      width: _focusNodes[index].hasFocus ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/product_bg.jpg',
                      ),
                      ListTile(
                        title: Text(
                          context.read<LocaleCubit>().state == Locale('en') ?item.nameEn??'':item.nameAr??'',
                          maxLines: 2,
                        ),
                        subtitle: Text(
                          '${item.price} ${AppLocalizations.of(context)!.translate(keyString.ryial)}',
                          style: AppStyles.regular14(context)
                              .copyWith(color: AppColors.selectedColor),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

