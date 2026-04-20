import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/add_sale_order/add_sale_order.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/add_sale_order/desktop/d_add_sale_order.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/desktop/des_sale_order_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/mobile/m_sale_order_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/tablet/t_sale_order_widget.dart';import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import 'cubit/sale_order_cubit.dart';


class SaleOrder extends StatefulWidget {
  const SaleOrder({Key? key}) : super(key: key);

  @override
  State<SaleOrder> createState() => _SaleOrderState();
}

class _SaleOrderState extends State<SaleOrder> {
  late InfiniteScrollHelper _scrollHelper;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var cubit = SaleOrderCubit.get(context);
    cubit.getSaleOrderInit();
    if (cubit.saleOrderList.length == 0) {
      cubit.getsaleOrder();
    }
    _scrollHelper = InfiniteScrollHelper(
      onLoadMore: () async {
        cubit.currentPage += 1;
        await cubit.getsaleOrder(

          pageNumber: cubit.currentPage,
          pageSize: cubit.pageSize,
          isLoadingMore: true,
        );
      },
    );
  }

  DateTime? _fromDate;
  DateTime? _toDate;

  @override
  void dispose() {
    _scrollHelper.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOrderCubit, SaleOrderState>(
      listener: (context, state) {
        if (state is GetSaleOrderErrorState) {
          Utils.snackBarFailed(context, message: state.error);
        }
      },
      builder: (context, state) {
        var cubit = SaleOrderCubit.get(context);
        return Scaffold(
          floatingActionButton: Utils.floatingActionButton(context, onTap: () {
            if(MediaQuery.of(context).size.width > 1100){
              Utils.navigateTo(context, DAddSaleOrder());           }
            else{
            Utils.navigateTo(context, AddSaleOrder());}
          }, icon: Icons.add, label: AppLocalizations.of(context)!.translate(keyString.add_sale_order)),
          appBar: Utils.appBar(
              title: AppLocalizations.of(context)!.translate(keyString.sale_order),
              context: context,
              actions:
              MediaQuery.of(context).size.width > 1100
                  ? [
                IconButton(
                  onPressed: () {
                    cubit.changeView('table');
                  },
                  icon: Icon(
                    Icons.table_chart,
                    color: cubit.isTable == true && cubit.isGride == false
                        ? AppColors.mainColor
                        : AppColors.white,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    cubit.changeView('gride');
                  },
                  icon: Icon(
                    Icons.grid_view,
                    color:  cubit.isTable == false && cubit.isGride == true
                        ? AppColors.mainColor
                        : AppColors.white,
                  ),
                ),

                IconButton(
                  onPressed: () {
                    print(BrId);
                    cubit.currentPage = 1; // Reset to first page
                    cubit.getsaleOrder(

                    );
                  },
                  icon: Icon(
                    Icons.refresh,
                    color: AppColors.mainColor,
                  ),
                ),
                IconButton(
                  onPressed: () async {
                    await selectDate(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now().add(Duration(days: 1)),
                      helpText: '${AppLocalizations.of(context)!.translate(keyString.from)}',
                      onDateSelected: (pickedDate) {
                        setState(() {
                          _fromDate = pickedDate;
                        });
                      },
                    );

                    await selectDate(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now().add(Duration(days: 1)),
                      helpText: '${AppLocalizations.of(context)!.translate(keyString.to)}',
                      onDateSelected: (pickedDate) {
                        setState(() {
                          _toDate = pickedDate;
                        });
                      },
                    );

                    if (_fromDate != null && _toDate != null) {
                      cubit.currentPage = 1; // Reset to first page
                      cubit.getsaleOrder(

                        fromDate: intl.DateFormat('yyyy-MM-dd')
                            .format(_fromDate!),
                        toDate: intl.DateFormat('yyyy-MM-dd')
                            .format(_toDate!),
                      );
                    }
                  },
                  icon: Icon(
                    Icons.date_range,
                    color: AppColors.mainColor,
                  ),
                ),
              ]
                  :
              [
                IconButton(
                  onPressed: () {
                    print(BrId);
                    cubit.currentPage = 1; // Reset to first page
                    cubit.getSaleOrderInit();

                    cubit.getsaleOrder(

                    );
                  },
                  icon: Icon(
                    Icons.refresh,
                    color: AppColors.mainColor,
                  ),
                ),
                IconButton(
                  onPressed: () async {
                    await selectDate(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now().add(Duration(days: 1)),
                      helpText: '${AppLocalizations.of(context)!.translate(keyString.from)}',
                      onDateSelected: (pickedDate) {
                        setState(() {
                          _fromDate = pickedDate;
                        });
                      },
                    );

                    await selectDate(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now().add(Duration(days: 1)),
                      helpText: '${AppLocalizations.of(context)!.translate(keyString.to)}',
                      onDateSelected: (pickedDate) {
                        setState(() {
                          _toDate = pickedDate;
                        });
                      },
                    );

                    if (_fromDate != null && _toDate != null) {
                      cubit.currentPage = 1; // Reset to first page
                      cubit.getsaleOrder(

                        fromDate: intl.DateFormat('yyyy-MM-dd')
                            .format(_fromDate!),
                        toDate: intl.DateFormat('yyyy-MM-dd')
                            .format(_toDate!),
                      );
                    }
                  },
                  icon: Icon(
                    Icons.date_range,
                    color: AppColors.mainColor,
                  ),
                ),
              ]),
          body: state is GetSaleOrderLoadingState && !state.isLoadingMore ||state is DeleteSaleOrderLoadingState

              ? Center(
            child: CircularProgressIndicator(),
          )
              : Builder(
                builder: (context) {
                  if (
                      cubit.saleOrderList.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(30.0.sp),
                        child: Text('${AppLocalizations.of(context)!.translate(keyString.no_search_results)}'),
                      ),
                    );
                  } else {
                    return AdaptiveLayout(
                        mobileLayout: (context) => MSaleOrderWidget(
                            scrollHelper: _scrollHelper),
                        tabletLayout: (context) => TSaleOrderWidget(
                          scrollHelper: _scrollHelper,
                        ),
                        desktopLayout: (context) =>
                            DesktopSaleOrderWidget(
                              scrollHelper: _scrollHelper,
                            ));
                  }
                },
              ),
        );
      },
    );
  }
}
