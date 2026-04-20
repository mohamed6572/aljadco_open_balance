import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/desktop_invoice_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/mobile/mobile_invoice_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/tablet/tablet_invoice_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/add_sale_offer_price/desktop/d_add_sale_offer_price.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/desktop/d_sale_offer_price_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/mobile/m_sale_offer_price_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/tablet/t_sale_offer_price_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/add_sales_invoice.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/invoice_sales_widget.dart';

import 'widgets/add_sale_offer_price/add_sale_offer_price.dart';


class SalePriceOffer extends StatefulWidget {
  const SalePriceOffer({Key? key}) : super(key: key);

  @override
  State<SalePriceOffer> createState() => _SalePriceOfferState();
}

class _SalePriceOfferState extends State<SalePriceOffer> {
  late InfiniteScrollHelper _scrollHelper;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var cubit = SaleOfferPriceCubit.get(context);
    cubit.getSaleOfferPriceInit();
    if (cubit.saleOfferList.length == 0) {
      cubit.getSalesOfferPrice();
    }
    _scrollHelper = InfiniteScrollHelper(
      onLoadMore: () async {
        cubit.currentPage += 1;
        await cubit.getSalesOfferPrice(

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
    return BlocConsumer<SaleOfferPriceCubit, SaleOfferPriceState>(
      listener: (context, state) {
        if (state is GetSaleOfferPriceErrorState) {
          Utils.snackBarFailed(context, message: state.error);
        }
      },
      builder: (context, state) {
        var cubit = SaleOfferPriceCubit.get(context);
        return Scaffold(
          floatingActionButton: Utils.floatingActionButton(context, onTap: () {
            if(MediaQuery.of(context).size.width > 1100){
              Utils.navigateTo(context, DAddSaleOfferPrice());           }
            else{
            Utils.navigateTo(context, AddSaleOfferPrice());}
          }, icon: Icons.add, label: AppLocalizations.of(context)!.translate(keyString.add_sale_offer)),
          appBar: Utils.appBar(
              title: AppLocalizations.of(context)!.translate(keyString.sale_offer),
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
                    cubit.getSalesOfferPrice(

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
                      cubit.getSalesOfferPrice(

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
                    cubit.getSaleOfferPriceInit();

                    cubit.getSalesOfferPrice(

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
                      cubit.getSalesOfferPrice(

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
          body: state is GetSaleOfferPriceLoadingState && !state.isLoadingMore ||state is DeleteSaleOfferPriceLoadingState

              ? Center(
            child: CircularProgressIndicator(),
          )
              : Builder(
                builder: (context) {
                  if (
                      cubit.saleOfferList.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(30.0.sp),
                        child: Text('${AppLocalizations.of(context)!.translate(keyString.no_search_results)}'),
                      ),
                    );
                  } else {
                    return AdaptiveLayout(
                        mobileLayout: (context) => MSaleOfferPriceWidget(
                            scrollHelper: _scrollHelper),
                        tabletLayout: (context) => TSaleOfferPriceWidget(
                          scrollHelper: _scrollHelper,
                        ),
                        desktopLayout: (context) =>
                            DesktopSaleOfferPriceWidget(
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
