import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/models/return_data_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/models/sale_offer_price_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/edit_sale_offer_price/d_edit_sale_offer_price.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/edit_sale_offer_price/edit_sale_offer_price.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/sale_offer_price_details/sale_offer_price_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';

class SaleOfferPriceWidget extends StatelessWidget {
  const SaleOfferPriceWidget({
    Key? key,
    required this.data,
  }) : super(key: key);
  final SaleOfferPriceList data;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOfferPriceCubit, SaleOfferPriceState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = SaleOfferPriceCubit.get(context);
        return GestureDetector(
          onTap: () {
            print(data.nameAr);
            Utils.navigateTo(
                context,
                SaleOfferPirceDetailsScreen(
                  dataList: data,
                ));
          },
          child: Container(
            margin: EdgeInsets.all(8.0),
            //padding: EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 6,horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.mainColor,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10),),
                  ),
                  child: Text('#${data.id}',
                      style: AppStyles.bold20(context)
                          .copyWith(color: AppColors.white)),
                ),

                Padding(
                  padding: EdgeInsets.only(bottom: 8.0,left: 16.0,right: 16.0,top: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${AppLocalizations.of(context)!.translate(keyString.clientName)} : ',
                            style: AppStyles.regular20(context)
                                .copyWith(color: Colors.black54),
                          ),    Expanded(
                            child: Text(
                              '${data.clientName}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppStyles.bold20(context)
                                  .copyWith(color: AppColors.mainColor),
                            ),
                          ),

                        ],
                      ),
                      InvoiceTextWidget(
                        leftText:
                            '${data.paymentType == 1 ? ' ${AppLocalizations.of(context)!.translate(keyString.cash)}' : '${AppLocalizations.of(context)!.translate(keyString.credit)} '}',
                        leftStyle: AppStyles.regular20(context)
                            .copyWith(color: AppColors.black),
                        righttStyle: AppStyles.regular20(context)
                            .copyWith(color: Colors.black54),
                        rightText: '${AppLocalizations.of(context)!.translate(keyString.paymentType)} : ',
                      ),
                      InvoiceTextWidget(
                        leftText: '${data.totalInvoice}',
                        rightText: '${AppLocalizations.of(context)!.translate(keyString.TotalBeforeTax)} : ',
                      ),
                      InvoiceTextWidget(
                        leftText: '${data.totalInvoiceVatAmount}',
                        rightText: '${AppLocalizations.of(context)!.translate(keyString.Tax)} : ',
                      ),
                      InvoiceTextWidget(
                        leftText: '${data.totalInvoiceAfterVat}',
                        rightText: '${AppLocalizations.of(context)!.translate(keyString.totalAfterTax)} : ',
                      ),
                      InvoiceTextWidget(
                        leftText: intl.DateFormat('yyyy/MM/dd')
                            .format(DateTime.parse(data.docDate ?? '')),
                        rightText: '${AppLocalizations.of(context)!.translate(keyString.transaction_date)} : ',
                      ),
                    ],
                  ),
                ),
                Divider(
                  color: AppColors.mainColor,
                  height: 0,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 16.0,left: 16),
                  child: Row(
                    mainAxisAlignment:MainAxisAlignment.spaceEvenly ,
                    crossAxisAlignment: CrossAxisAlignment .center,

                    children: [
                      IconButton(
                          onPressed: () {
                            // print(data.nameAr);
                            if (data.id != null &&
                                state is! DeleteSaleOfferPriceLoadingState)
                              cubit.deleteSaleOfferPrice(data.id ?? 0);
                          },
                          icon: Icon(
                            Icons.delete,
                            color: Colors.red,
                          )),
                      SizedBox(
                        height: 60,
                        child: VerticalDivider(

                          color: AppColors.mainColor,

                        ),
                      ),
                      IconButton(
                          onPressed: () {
                            cubit.searchCustomers(data.clientName ?? '',
                                isEdit: true);
                            cubit.editSaleOfferPriceInit(data);
                            print(cubit.selectedItems);
                            if (MediaQuery.sizeOf(context).width > 600) {
                              Utils.navigateTo(
                                  context, DEditSaleOfferPrice());
                            }
                            if (MediaQuery.sizeOf(context).width < 600) {
                              Utils.navigateTo(context, EditSaleOfferPrice());
                            }
                            //print(cubit.saleOfferList[0].saleOfferPriceDetails![0].toJson());
                          },
                          icon: Icon(
                            Icons.edit,
                            color: AppColors.selectedColor,
                          )),
                      SizedBox(
                        height: 60,
                        child: VerticalDivider(

                          color: AppColors.mainColor,

                        ),
                      ),
                      IconButton(
                        onPressed: () async {
                          Utils.showLoadingScreen(context);

                          final layoutData = await cubit.printSaleOffer(id: data.id ?? 0, context: context);
                          Utils.hideLoadingScreen(context);


                          if (layoutData.isNotEmpty && cubit.state is PrintSaleOfferSuccessState) {
                            // Proceed to print if the data is valid
                            Utils.printLayout(context, layoutData);
                          } else if (cubit.state is PrintSaleOfferErrorState) {
                            // Show error toast with the error message from the API
                            final errorState = cubit.state as PrintSaleOfferErrorState;
                            Utils.snackBarFailed(context, message: errorState.error);
                          }
                        },
                        icon:  Icon(
                          Icons.print,
                          color: AppColors.mainColor,
                        ),
                      ),
                    ],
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
