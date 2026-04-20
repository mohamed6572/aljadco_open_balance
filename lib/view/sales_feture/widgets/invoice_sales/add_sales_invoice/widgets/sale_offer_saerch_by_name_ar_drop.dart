import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/add_client_screen/add_client_screen.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/local_service/cubit/local_cubit.dart';
import '../../../../../../core/local_service/key_string.dart';
import '../../../../../../core/local_service/local_service.dart';

class SaleOfferSearchDropdownWidget extends StatefulWidget {
  @override
  _SaleOfferSearchDropdownWidgetState createState() => _SaleOfferSearchDropdownWidgetState();
}

class _SaleOfferSearchDropdownWidgetState extends State<SaleOfferSearchDropdownWidget> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  Widget build(BuildContext context) {
    var cubit = InvoiceCubit.get(context);

    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return CompositedTransformTarget(
          link: _layerLink,
          child: GestureDetector(
            onTap: () {
              _toggleDropdown(context, cubit);
            },
            child: InputDecorator(
              decoration: InputDecoration(
                hintText: '${AppLocalizations.of(context)!.translate(keyString.load_from_sale_offer)}',

                border: OutlineInputBorder(),
              ),
              child: Text(
                (context.read<LocaleCubit>().state == Locale('en') ?cubit.selectedSaleOffer?.nameEn :cubit.selectedSaleOffer?.nameAr) ?? '${AppLocalizations.of(context)!.translate(keyString.load_from_sale_offer)}',
                style: TextStyle(color: Colors.black),

              ),
            ),
          ),
        );
      },
    );
  }

  void _toggleDropdown(BuildContext context, InvoiceCubit cubit) {
    if (_overlayEntry == null) {
      _overlayEntry = _createOverlayEntry(context, cubit);
      Overlay.of(context).insert(_overlayEntry!);
    } else {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  OverlayEntry _createOverlayEntry(BuildContext context, InvoiceCubit cubit) {
    return OverlayEntry(
      builder: (context) => Positioned(
        width: MediaQuery.of(context).size.width >550 ? MediaQuery.of(context).size.width/2.2 : MediaQuery.of(context).size.width * 0.9,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, 60.0),  // Adjust this value based on the height of the InputDecorator
          child: Material(
            elevation: 4.0,
            child: BlocBuilder<InvoiceCubit, InvoiceState>(
              builder: (context, state) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(10.0),
                      child: TextField(
                        controller: cubit.searchSaleOfferController,
                        onChanged: (query) async {
                          await cubit.searchSaleOfferByNameAr(query);
                        },
                        decoration: InputDecoration(
                          hintText: '${AppLocalizations.of(context)!.translate(keyString.search)}',
                          contentPadding: EdgeInsets.symmetric(vertical: 10.0.h,horizontal: 10.0.w),
                        ),
                      ),
                    ),
                    if (state is SearchSaleOfferLoadingState)
                      Padding(
                        padding: EdgeInsets.all(10.0.sp),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    if (state is SearchSaleOfferSuccessState)
                      Container(

                        constraints: BoxConstraints(
                          maxHeight: 200// Limit the height of the dropdown list
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: cubit.saleOfferSearchResults?.length,
                          itemBuilder: (context, index) {
                            final saleOffer = cubit.saleOfferSearchResults?[index];
                            return ListTile(
                              title: Text(context.read<LocaleCubit>().state == Locale('en')? saleOffer?.nameEn ??'':  saleOffer?.nameAr ?? ''),

                              onTap: () {
                                setState(() {
                                  cubit.selectedSaleOffer = saleOffer;
                                  cubit.fillFromSaleOffer(context);
                                });
                                _overlayEntry?.remove();
                                _overlayEntry = null;
                              },
                            );
                          },
                        ),
                      ),

                    if (state is SearchSaleOfferErrorState)
                      Padding(
                        padding: EdgeInsets.all(10.0.sp),
                        child: Center(child: Text(state.error)),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    super.dispose();
  }
}
