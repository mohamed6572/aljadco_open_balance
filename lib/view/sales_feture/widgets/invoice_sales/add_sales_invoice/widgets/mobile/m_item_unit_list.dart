import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/const/styles.dart';
import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';

class MItemUnitList extends StatelessWidget {
  const MItemUnitList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = context.read<InvoiceCubit>();
        if (state is GetAllItemsByGroupLoadingState ) {
          return Center(child: CircularProgressIndicator());
        }
        if (
        cubit.allItemsByGroupsList == null ||
        cubit.allItemsByGroupsList!.isEmpty&&state is GetAllItemsByGroupErrorState) {
          return Center(child: Text('${AppLocalizations.of(context)!.translate(keyString.no_results)}'));
        }

        return SizedBox(
          height: 40,
          width: double.infinity,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cubit.allItemsByGroupsList!.length + 1, // +1 for the "All" option
            itemBuilder: (context, index) {
              if (index == 0) {
                return InkWell(
                  onTap: () {
                    cubit.selectAllItems();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 2.0,horizontal: 10),
                    margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
                    decoration: BoxDecoration(
                      color: cubit.isAllSelected ? AppColors.selectedColor : AppColors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 2,
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '${AppLocalizations.of(context)!.translate(keyString.all)}',
                        style: AppStyles.bold18(context).copyWith(
                          color: cubit.isAllSelected ? AppColors.white : AppColors.black,
                        ),
                      ),
                    ),
                  ),
                );
              }

              var item = cubit.allItemsByGroupsList![index - 1];
              bool isSelected = cubit.selectedGroup == item;

              return InkWell(
                onTap: () {
                  cubit.selectItemByGroup(item);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 2.0,horizontal: 10),
                  margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.selectedColor : AppColors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 2,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      ( item.nameAr) ?? '',
                      // (context.read<LocaleCubit>().state == Locale('en')?item.nameEn: item.nameAr) ?? '',
                      style: AppStyles.bold18(context).copyWith(
                        color: isSelected ? AppColors.white : AppColors.black,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}

