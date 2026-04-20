import 'package:aljadco_open_balance/core/widgets/widget.dart';
import 'package:flutter/material.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/models/return_data_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales_details/invoice_sales_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../../../models/get_returned_quntity_model.dart';

class DInvoiceSalesWidget extends StatefulWidget {
  DInvoiceSalesWidget(
      {Key? key, required this.data, this.shareOnPressed, this.printSmallOnPressed, this.printIbsonOnPressed, this.printa4OnPressed})
      : super(key: key);
  final Trx data;

  final void Function()? shareOnPressed;

  final void Function()? printa4OnPressed;
  final void Function()? printIbsonOnPressed;
  final void Function()? printSmallOnPressed;
  @override
  State<DInvoiceSalesWidget> createState() => _DInvoiceSalesWidgetState();
}

class _DInvoiceSalesWidgetState extends State<DInvoiceSalesWidget> {
  late Map<int, TextEditingController> quantityControllers;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // Initialize controllers with initial quantities
    quantityControllers = {
      for (var i = 0; i < widget.data.saleInvoiceDetails!.length; i++)
        i: TextEditingController(
            text: widget.data.saleInvoiceDetails![i].quantity.toString())
    };
  }

  @override
  void dispose() {
    // Dispose controllers to avoid memory leaks
    quantityControllers.forEach((key, controller) => controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
        if (state is CreateReturnInvoiceSuccessState) {
          Utils.snackBarSuccess(context, message: '${AppLocalizations.of(context)!.translate(keyString.invoice_returned_successfully)}');
        }
      },
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Container(
          margin: EdgeInsets.all(8.0),
          padding: EdgeInsets.all(16.0),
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [  IconButton(

                onPressed: () {
                  Utils.navigateTo(
                      context,
                      InvoiceSalesDetails(
                        invoiceDetailsData: widget.data,
                      ));
                },
                icon: Icon(Icons.remove_red_eye)),
              IconButton(

                  onPressed: () {
                    showReturnInvoiceBottomSheet(context, cubit.returnedInvoiceQuntity);
                  },
                  icon: Icon(Icons.redo)),

              GestureDetector(
                  onTap: widget.printa4OnPressed,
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
                  onTap: widget.printIbsonOnPressed,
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
                  onTap: widget.printSmallOnPressed,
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
              IconButton(
                  onPressed: widget.shareOnPressed,
                  icon: Icon(
                    Icons.share,
                    color: AppColors.mainColor,
                  )),
              ListItemText(
                text: intl.DateFormat('yyyy/MM/dd')
                    .format(DateTime.parse(widget.data.docDate ?? '')),
                flex: 2,
                context: context,
              ),
              ListItemText(
                text: '${widget.data.totalInvoiceAfterVat}',
                context: context,
              ),
              ListItemText(
                text: '${widget.data.totalInvoiceVatAmount}',
                context: context,
              ),
              ListItemText(
                text: '${widget.data.totalInvoice}',
                context: context,
              ),
              ListItemText(
                text: '${widget.data.paymentType == 1 ? ' ${AppLocalizations.of(context)!.translate(keyString.cash)}' : '${AppLocalizations.of(context)!.translate(keyString.credit)} '}',
                context: context,
              ),
              ListItemText(
                text: '${widget.data.clientName}',
                flex: 2,
                context: context,
              ),
              ListItemText(
                  text: '#${widget.data.id}',
                  context: context,
                  style: AppStyles.medium18(context)
                      .copyWith(color: AppColors.grey)),
            ],
          ),
        );
      },
    );
  }

  void showReturnInvoiceBottomSheet(BuildContext context, GetReturnedQuntityObj? invoiceData) {
    InvoiceCubit cubit = InvoiceCubit.get(context);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Form(
            key: _formKey,
            child: Wrap(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: invoiceData?.invoice?.saleInvoiceDetails?.length ?? 0,
                  itemBuilder: (context, index) {
                    var detail = invoiceData?.invoice?.saleInvoiceDetails![index];
                    return ListTile(
                      title: Text(detail!.nameAr ?? ''),
                      subtitle: Text('${AppLocalizations.of(context)!.translate(keyString.quantity)}: ${detail.quantity}'),
                      trailing: SizedBox(
                        width: 100,
                        child: TextFormField(
                          initialValue: '0.0',
                          keyboardType: TextInputType.number,
                          onChanged: (value) {
                            setState(() {
                              detail.returnedQty =
                                  num.tryParse(value) ?? detail.quantity!;
                            });
                          },
                          validator: (value) {
                            final intValue =
                                num.tryParse(value ?? '') ?? detail.quantity!;
                            if (intValue > detail.quantity!) {
                              return '${AppLocalizations.of(context)!.translate(keyString.the_entered_quantity_is_greater_than_the_available_quantity)}';
                            } else if (intValue < 0) {
                              return '${AppLocalizations.of(context)!.translate(keyString.quntity_must_be_postive)}';
                            }
                            return null;
                          },
                        ),
                      ),
                    );
                  },
                ),
                Center(
                  child: BlocConsumer<InvoiceCubit, InvoiceState>(
                    listener: (context, state) {
                      if (state is CreateReturnInvoiceSuccessState) {
                        Navigator.pop(context); // Close the bottom sheet
                        Utils.snackBarSuccess(context,
                            message: '${AppLocalizations.of(context)!.translate(keyString.invoice_returned_successfully)}');
                      } else if (state is CreateReturnInvoiceErrorState) {
                        Navigator.pop(context); // Close the bottom sheet
                        Utils.snackBarFailed(context,
                            message: '${AppLocalizations.of(context)!.translate(keyString.faild_to_rereturn_invoice)}');
                      }
                    },
                    builder: (context, state) {
                      return ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final updatedDetails =
                                invoiceData?.invoice?.saleInvoiceDetails?.map((detail) {
                              // Ensure returnedQty is set to the original quantity if not modified
                              detail.returnedQty ??= detail.quantity!;
                              print(detail.returnedQty);

                              return ReturnInvoiceDetail(
                                price: detail.price ?? 0,
                                discount: detail.discount ?? 0,
                                vat: detail.vat ?? 0,
                                itemID: detail.itemID ?? 0,
                                quantity: detail.quantity ?? 0,
                                uniteId: detail.uniteId ?? 0,
                                saleInvoiceDetailId: detail.id ?? 0,
                                productId: detail.productId ?? 0,
                                returnedQty: detail.returnedQty ?? 0,
                                correctQty: detail.correctQty ?? 0,
                                docDate: DateTime.now().toIso8601String(),
                                productBarcode: detail.productBarcode ?? '',
                                totalPriceAfterVat:
                                    detail.totalPriceAfterVat ?? 0,
                                vatAmount: detail.vatAmount ?? 0,
                              );
                            }).toList();

                            cubit.createReturnInvoice(
                                invoiceData!.invoice!, updatedDetails!);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mainColor,
                        ),
                        child: state is CreateReturnInvoiceLoadingState
                            ? Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white),
                                ),
                              )
                            : Text('${AppLocalizations.of(context)!.translate(keyString.return_confirmation)}',
                                style: AppStyles.medium18(context)),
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
