import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/models/return_data_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/get_returned_quntity_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:printing/printing.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales_details/invoice_sales_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/services/invoice_pdf_service.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';

import '../../../../../core/local_service/key_string.dart';
import '../../../../../core/local_service/local_service.dart';
import '../../../../login_feture/cubit/login_cubit.dart';
import '../models/client_and_company_data_model.dart';

class InvoiceSalesWidget extends StatefulWidget {
  const InvoiceSalesWidget(
      {Key? key,
      required this.data,
      this.shareOnPressed,
      this.printSmallOnPressed,
      this.printIbsonOnPressed,
      this.printa4OnPressed})
      : super(key: key);
  final Trx data;

  final void Function()? shareOnPressed;

  final void Function()? printa4OnPressed;
  final void Function()? printIbsonOnPressed;
  final void Function()? printSmallOnPressed;

  @override
  State<InvoiceSalesWidget> createState() => _InvoiceSalesWidgetState();
}

class _InvoiceSalesWidgetState extends State<InvoiceSalesWidget> {
  late Map<int, TextEditingController> quantityControllers;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<void> _printGeneratedInvoicePdf() async {
    try {
      Utils.showLoadingScreen(context);
      final pdfBytes = await generateInvoicePdf(widget.data,context.read<InvoiceCubit>().clientAndCompanyData!);
      if (!mounted) return;
      Utils.hideLoadingScreen(context);
      await Printing.layoutPdf(
        onLayout: (format) async => pdfBytes,
        name: 'invoice_${widget.data.docNo ?? widget.data.id ?? 'preview'}.pdf',
      );
    } catch (error) {
      if (!mounted) return;
      Utils.hideLoadingScreen(context);
      Utils.snackBarFailed(
        context,
        message: 'Failed to generate invoice PDF: $error',
      );
    }
  }

  Map<String, Future<void> Function()> get _invoiceThemes => {
        '16': _printGeneratedInvoicePdf,
        '1': _printGeneratedInvoicePdf,
      };

  String? get _selectedInvoiceThemeKey {
    final invoiceTheme = userData?.branchSettings?.invoiceThem;

    if (invoiceTheme == null) return null;

    if (invoiceTheme is num) {
      final normalized = invoiceTheme.toInt();
      return normalized == 0 ? null : normalized.toString();
    }

    final normalizedValue = invoiceTheme.toString().trim();
    if (normalizedValue.isEmpty || normalizedValue == '0') return null;

    final numericValue = num.tryParse(normalizedValue);
    if (numericValue != null) {
      final normalized = numericValue.toInt();
      return normalized == 0 ? null : normalized.toString();
    }

    return normalizedValue;
  }

  Future<void> Function()? get _selectedInvoiceThemeAction {

    final themeKey = _selectedInvoiceThemeKey;
    if (themeKey == null) return null;

    return _invoiceThemes[themeKey];
  }

  @override
  void initState() {
    super.initState();
    // Initialize controllers with initial quantities
    var cubit = InvoiceCubit.get(context);
   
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
          Utils.snackBarSuccess(context,
              message:
                  '${AppLocalizations.of(context)!.translate(keyString.invoice_returned_successfully)}');
        }
        if (state is GetReturnedQuntityLoadingState) {
          Utils.showLoadingScreen(context);
        }
        if (state is GetReturnedQuntitySuccessState) {
          Utils.hideLoadingScreen(context);
          if (InvoiceCubit.get(context).activeReturnInvoiceId ==
              widget.data.docNo) {
            showReturnInvoiceBottomSheet(
                context, InvoiceCubit.get(context).returnedInvoiceQuntity);
          }
        }
        if(state is GetClientAndCompanyDataLoadingState){
          Utils.showLoadingScreen(context);
        }
        if(state is GetClientAndCompanyDataSuccessState){
          Utils.hideLoadingScreen(context);
          if (InvoiceCubit.get(context).activeInvoicePrintId == widget.data.id?.toInt()) {
            _selectedInvoiceThemeAction?.call();
          }
        }
       if(state is GetClientAndCompanyDataErrorState){
         Utils.hideLoadingScreen(context);
         Utils.snackBarFailed(context, message: '${state.message}');
       }
      },
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        var loginCubit = LoginCubit.get(context);
        final selectedInvoiceThemeAction = _selectedInvoiceThemeAction;

        return GestureDetector(
          onTap: () {
            Utils.navigateTo(
                context,
                InvoiceSalesDetails(
                  invoiceDetailsData: widget.data,
                ));
          },
          child: Container(
            margin: EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.5),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Text(
                //   '${cubit.branchModel?.obj?[cubit.selectedBranchIndex ?? 0].nameAr}',
                //   style: TextStyle(fontSize: 16.0),
                // ),

                Container(
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.mainColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                  ),
                  child: Text('#${widget.data.docNo}',
                      style: AppStyles.bold20(context)
                          .copyWith(color: AppColors.white)),
                ),

                Padding(
                  padding: EdgeInsets.only(
                      bottom: 8.0, left: 16.0, right: 16.0, top: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            '${AppLocalizations.of(context)!.translate(keyString.clientName)} : ',
                            style: AppStyles.regular20(context)
                                .copyWith(color: Colors.black54),
                          ),
                          Expanded(
                            child: Text(
                              '${widget.data.clientName}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppStyles.bold20(context)
                                  .copyWith(color: AppColors.mainColor),
                              // Align text to the right
                            ),
                          ),
                        ],
                      ),
                      InvoiceTextWidget(
                        leftText:
                            '${widget.data.paymentType == 1 ? ' ${AppLocalizations.of(context)!.translate(keyString.cash)}' : '${AppLocalizations.of(context)!.translate(keyString.credit)} '}',
                        leftStyle: AppStyles.regular20(context)
                            .copyWith(color: AppColors.black),
                        righttStyle: AppStyles.regular20(context)
                            .copyWith(color: Colors.black54),
                        rightText:
                            ' ${AppLocalizations.of(context)!.translate(keyString.paymentType)} : ',
                      ),
                      InvoiceTextWidget(
                        leftText: '${widget.data.totalInvoice}',
                        rightText:
                            '${AppLocalizations.of(context)!.translate(keyString.TotalBeforeTax)} : ',
                      ),
                      InvoiceTextWidget(
                        leftText: '${widget.data.totalInvoiceVatAmount}',
                        rightText:
                            '${AppLocalizations.of(context)!.translate(keyString.Tax)} : ',
                      ),
                      InvoiceTextWidget(
                        leftText: '${widget.data.totalInvoiceAfterVat}',
                        rightText:
                            '${AppLocalizations.of(context)!.translate(keyString.totalAfterTax)} : ',
                      ),
                      InvoiceTextWidget(
                        leftText: intl.DateFormat('yyyy/MM/dd')
                            .format(DateTime.parse(widget.data.docDate ?? '')),
                        rightText:
                            '${AppLocalizations.of(context)!.translate(keyString.transaction_date)} : ',
                      ),
                    ],
                  ),
                ),
                if (cubit.ifInvoiceUnderReview == false)
                  Divider(
                    color: AppColors.mainColor,
                    height: 0,
                  ),
                if (cubit.ifInvoiceUnderReview == false)
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0, left: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (selectedInvoiceThemeAction != null)
                          ...[
                            GestureDetector(
                              onTap: (){
                                InvoiceCubit.get(context).getClientAndCompanyData(
                                  clientId: widget.data.clientId?.toInt()??1,
                                  invoiceId: widget.data.id?.toInt()??1,

                                );

                              },
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Icon(
                                    Icons.print,
                                    color: AppColors.green,
                                  ),
                                ],
                              ),
                            ),
                              SizedBox(
                                height: 60,
                                child: VerticalDivider(
                                  color: AppColors.mainColor,
                                ),
                              ),
                          ],

                        GestureDetector(
                          onTap: widget.printa4OnPressed,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 10,
                              ),
                              Icon(
                                Icons.print,
                                color: AppColors.mainColor,
                              ),
                              Text(
                                'A4',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 60,
                          child: VerticalDivider(
                            color: AppColors.mainColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: widget.printIbsonOnPressed,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 10,
                              ),
                              Icon(
                                Icons.print,
                                color: AppColors.mainColor,
                              ),
                              Text(
                                'Ibson',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 60,
                          child: VerticalDivider(
                            color: AppColors.mainColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: widget.printSmallOnPressed,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 10,
                              ),
                              Icon(
                                Icons.print,
                                color: AppColors.mainColor,
                              ),
                              Text(
                                'Small',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 60,
                          child: VerticalDivider(
                            color: AppColors.mainColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: widget.shareOnPressed,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 10,
                              ),
                              Icon(
                                Icons.share,
                                color: AppColors.mainColor,
                              ),
                              Text(
                                '${AppLocalizations.of(context)!.translate(keyString.share)}',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                        ),
                        if ((isChildScreenAllowed(
                            loginCubit.userRoles.obj?.screens,
                            'sales',
                            'salesReturn')))
                          SizedBox(
                            height: 60,
                            child: VerticalDivider(
                              color: AppColors.mainColor,
                            ),
                          ),
                        if ((isChildScreenAllowed(
                            loginCubit.userRoles.obj?.screens,
                            'sales',
                            'salesReturn')))
                          GestureDetector(
                            onTap: () {
                              cubit.getReturnedInvoiceQuntity(
                                  id: widget.data.docNo ?? 0);
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 10,
                                ),
                                Icon(
                                  Icons.wifi_protected_setup,
                                  color: AppColors.mainColor,
                                ),
                                Text(
                                  '${AppLocalizations.of(context)!.translate(keyString.rereturn)}',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.mainColor,
                                      fontWeight: FontWeight.bold),
                                )
                              ],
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

  void showReturnInvoiceBottomSheet(
      BuildContext context, GetReturnedQuntityObj? getReturnedQuntityModel) {
    InvoiceCubit cubit = InvoiceCubit.get(context);
    // Make a local editable copy of the list
    List<GetReturnedQuntitySaleInvoiceDetails> details =
        (getReturnedQuntityModel?.invoice?.saleInvoiceDetails ?? [])
            .whereType<
                GetReturnedQuntitySaleInvoiceDetails>() // ensure type safety
            .where((detail) =>
                (detail.quantity ?? 0) >
                (detail.returnedQty ?? 0)) // filter condition
            .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Form(
                key: _formKey,
                child: Wrap(
                  children: [
                    if (details.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Center(
                          child: Text(
                            '${AppLocalizations.of(context)!.translate(keyString.no_information)}',
                            style: AppStyles.bold20(context)
                                .copyWith(color: AppColors.mainColor),
                          ),
                        ),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: details.length,
                        itemBuilder: (context, index) {
                          var detail = details[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(
                                vertical: 4, horizontal: 8),
                            child: ListTile(
                              title: Text(detail.nameAr ?? ''),
                              subtitle: Text(
                                '${AppLocalizations.of(context)!.translate(keyString.quantity)} : ${detail.quantity}\n'
                                '${AppLocalizations.of(context)!.translate(keyString.returned_quantity)} : ${detail.returnedQty ?? 0}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Quantity field
                                  // if(detail.quantity != detail.returnedQty)
                                  SizedBox(
                                    width: 70,
                                    child: TextFormField(
                                      initialValue: '0',
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                              decimal: true),
                                      onChanged: (value) {
                                        setModalState(() {
                                          detail.quantity =
                                              num.tryParse(value) ?? 0;
                                        });
                                      },
                                      validator: (value) {
                                        final entered =
                                            num.tryParse(value ?? '') ?? 0;
                                        if (entered > (detail.quantity ?? 0)) {
                                          return '${AppLocalizations.of(context)!.translate(keyString.the_entered_quantity_is_greater_than_the_available_quantity)}';
                                        } else if (entered < 0) {
                                          return '${AppLocalizations.of(context)!.translate(keyString.quntity_must_be_postive)}';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  // Remove icon
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () {
                                      setModalState(() {
                                        details.removeAt(index);
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    const SizedBox(height: 10),
                    Center(
                      child: BlocConsumer<InvoiceCubit, InvoiceState>(
                        listener: (context, state) {
                          if (state is CreateReturnInvoiceSuccessState) {
                            Navigator.pop(context);
                            Utils.snackBarSuccess(context,
                                message:
                                    '${AppLocalizations.of(context)!.translate(keyString.invoice_returned_successfully)}');
                          } else if (state is CreateReturnInvoiceErrorState) {
                            Navigator.pop(context);
                            Utils.snackBarFailed(context,
                                message:
                                    '${AppLocalizations.of(context)!.translate(keyString.faild_to_rereturn_invoice)} ${state.error}');
                          }
                        },
                        builder: (context, state) {
                          return ElevatedButton(
                            onPressed: details.isEmpty
                                ? null
                                : () {
                                    final invoiceToReturn =
                                        getReturnedQuntityModel?.invoice;
                                    if (invoiceToReturn == null) {
                                      Utils.snackBarFailed(
                                        context,
                                        message:
                                            '${AppLocalizations.of(context)!.translate(keyString.no_information)}',
                                      );
                                      return;
                                    }

                                    if (_formKey.currentState!.validate()) {
                                      final updatedDetails =
                                          details.map((detail) {
                                        final qty = detail.quantity ?? 0;
                                        final price = detail.price ?? 0;
                                        final discountPercent =
                                            detail.discountPercent ?? 0;
                                        final vatPercent = detail.vat ?? 0;

                                        // ✅ Calculate
                                        final baseTotal = qty * price;
                                        final discountAmount =
                                            baseTotal * discountPercent / 100;
                                        final discountedTotal =
                                            baseTotal - discountAmount;
                                        final vatAmount =
                                            discountedTotal * vatPercent / 100;
                                        final totalAfterVat =
                                            discountedTotal + vatAmount;

                                        return ReturnInvoiceDetail(
                                          price: price,
                                          discountPercent: discountPercent,
                                          discount: discountAmount,
                                          vat: vatPercent,
                                          itemID: detail.itemID ?? 0,
                                          quantity: detail.quantity ?? 0,
                                          uniteId: detail.uniteId ?? 0,
                                          saleInvoiceDetailId: detail.id ?? 0,
                                          productId: detail.productId ?? 0,
                                          returnedQty: detail.returnedQty ?? 0,
                                          correctQty: detail.correctQty ?? 0,
                                          docDate:
                                              DateTime.now().toIso8601String(),
                                          productBarcode:
                                              detail.productBarcode ?? '',
                                          totalPriceAfterVat: totalAfterVat,
                                          vatAmount: vatAmount,
                                        );
                                      }).toList();

                                      cubit.createReturnInvoice(
                                        invoiceToReturn,
                                        updatedDetails,
                                      );
                                    }
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.mainColor,
                              disabledBackgroundColor: Colors.grey,
                            ),
                            child: state is CreateReturnInvoiceLoadingState
                                ? const Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                    ),
                                  )
                                : Text(
                                    '${AppLocalizations.of(context)!.translate(keyString.return_confirmation)}',
                                    style: AppStyles.medium18(context),
                                  ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

// void showReturnInvoiceBottomSheet(BuildContext context, GetReturnedQuntityObj? getReturnedQuntityModel) {
//   InvoiceCubit cubit = InvoiceCubit.get(context);
//
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     builder: (BuildContext context) {
//       return Padding(
//         padding: MediaQuery.of(context).viewInsets,
//         child: Form(
//           key: _formKey,
//           child: Wrap(
//             children: [
//               ListView.builder(
//                 shrinkWrap: true,
//                 itemCount: getReturnedQuntityModel?.invoice?.saleInvoiceDetails?.length ?? 0,
//                 itemBuilder: (context, index) {
//                   var detail = getReturnedQuntityModel?.invoice?.saleInvoiceDetails![index];
//                   return ListTile(
//                     title: Text(detail?.nameAr ?? ''),
//                     subtitle: Text('${AppLocalizations.of(context)!.translate(keyString.quantity)} : ${detail?.quantity}\n${AppLocalizations.of(context)!.translate(keyString.returned_quantity)} : ${detail?.returnedQty ?? 0}'),
//                     trailing: SizedBox(
//                       width: 100,
//                       child: TextFormField(
//                         initialValue: '0.0',
//                         keyboardType: TextInputType.number,
//                         onChanged: (value) {
//                           setState(() {
//                             detail?.returnedQty =
//                                 num.tryParse(value) ?? detail!.quantity!;
//                           });
//                         },
//                         validator: (value) {
//                           final intValue =
//                               num.tryParse(value ?? '') ?? detail?.quantity!;
//                           if (intValue! > detail!.quantity!) {
//                             return '${AppLocalizations.of(context)!.translate(keyString.the_entered_quantity_is_greater_than_the_available_quantity)}';
//                           } else if (intValue < 0) {
//                             return '${AppLocalizations.of(context)!.translate(keyString.quntity_must_be_postive)}';
//                           }
//                           return null;
//                         },
//                       ),
//                     ),
//                   );
//                 },
//               ),
//               Center(
//                 child: BlocConsumer<InvoiceCubit, InvoiceState>(
//                   listener: (context, state) {
//                     if (state is CreateReturnInvoiceSuccessState) {
//                       Navigator.pop(context); // Close the bottom sheet
//                       Utils.snackBarSuccess(context,
//                           message: '${AppLocalizations.of(context)!.translate(keyString.invoice_returned_successfully)}');
//                     } else if (state is CreateReturnInvoiceErrorState) {
//                       Navigator.pop(context); // Close the bottom sheet
//                       Utils.snackBarFailed(context,
//                           message: '${AppLocalizations.of(context)!.translate(keyString.faild_to_rereturn_invoice)} ${state.error}');
//                     }
//                   },
//                   builder: (context, state) {
//                     return ElevatedButton(
//                       onPressed: () {
//                         if (_formKey.currentState!.validate()) {
//                           final updatedDetails =
//                               getReturnedQuntityModel?.invoice?.saleInvoiceDetails?.map((detail) {
//                             // Ensure returnedQty is set to the original quantity if not modified
//                             detail.returnedQty ??= detail.quantity!;
//                             print(detail.returnedQty);
//
//                             return ReturnInvoiceDetail(
//                               price: detail.price ?? 0,
//                               discount: detail.discount ?? 0,
//                               vat: detail.vat ?? 0,
//                               itemID: detail.itemID ?? 0,
//                               quantity: detail.quantity ?? 0,
//                               uniteId: detail.uniteId ?? 0,
//                               saleInvoiceDetailId: detail.id ?? 0,
//                               productId: detail.productId ?? 0,
//                               returnedQty: detail.returnedQty ?? 0,
//                               correctQty: detail.correctQty ?? 0,
//                               docDate: DateTime.now().toIso8601String(),
//                               productBarcode: detail.productBarcode ?? '',
//                               totalPriceAfterVat:
//                                   detail.totalPriceAfterVat ?? 0,
//                               vatAmount: detail.vatAmount ?? 0,
//                             );
//                           }).toList();
//
//                           cubit.createReturnInvoice(
//                               getReturnedQuntityModel!.invoice!, updatedDetails!);
//                         }
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.mainColor,
//                       ),
//                       child: state is CreateReturnInvoiceLoadingState
//                           ? Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: CircularProgressIndicator(
//                                 valueColor: AlwaysStoppedAnimation<Color>(
//                                     Colors.white),
//                               ),
//                             )
//                           : Text('${AppLocalizations.of(context)!.translate(keyString.return_confirmation)}',
//                               style: AppStyles.medium18(context)),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     },
//   );
// }
}
