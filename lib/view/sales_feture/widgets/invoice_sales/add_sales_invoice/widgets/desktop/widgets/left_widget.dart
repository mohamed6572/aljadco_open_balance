import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../../core/local_service/local_service.dart';
class LeftWidget extends StatelessWidget {
  const LeftWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
        // TODO: implement listener if needed
      },
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);

        return Expanded(
          child: state is GetAllItemsByGroupLoadingState || cubit.allItemsByGroupsList == null||cubit.allItemsByGroupsList == []
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
            itemCount: (cubit.allItemsByGroupsList?.length ?? 0) + 1, // +1 for the "All" option
            itemBuilder: (context, index) {
              // "All" option
              if (index == 0) {
                return InkWell(
                  onTap: () {
                    print(cubit.allItemsByGroupsList?.length);
                    print(cubit.getAllItemsByGroup());
                    print(cubit.allItemsByGroupsList?.length);
                    cubit.selectAllItems(); // Select all items
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20.0),
                    margin: EdgeInsets.only(right: 10.0, top: 5.0, bottom: 5),
                    decoration: BoxDecoration(
                      color: cubit.isAllSelected
                          ? AppColors.selectedColor
                          : AppColors.white, // Highlight if selected
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 3), // Changes position of shadow
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '${AppLocalizations.of(context)!.translate(keyString.all)}', // Arabic for "All"
                        style: AppStyles.bold18(context).copyWith(
                          color: cubit.isAllSelected
                              ? AppColors.white
                              : AppColors.black, // Change text color if selected
                        ),
                      ),
                    ),
                  ),
                );
              }

              // For other items in the list
              var item = cubit.allItemsByGroupsList?[index - 1]; // Adjust the index for actual data
              bool isSelected = cubit.selectedGroup == item; // Check if this item is selected

              return InkWell(
                onTap: () {
                  cubit.selectItemByGroup(item); // Select individual item
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.0),
                  margin: EdgeInsets.only(right: 10.0, top: 5.0, bottom: 5),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.selectedColor
                        : AppColors.white, // Highlight if selected
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 3), // Changes position of shadow
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      '${
                         // context.read<LocaleCubit>().state == Locale('en') ?item?.nameEn :
                          item?.nameAr}',
                      style: AppStyles.bold18(context).copyWith(
                        color: isSelected
                            ? AppColors.white
                            : AppColors.black, // Change text color if selected
                      ),
                    ),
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


