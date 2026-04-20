import 'dart:async'; // Required for Timer
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/add_client_screen/add_client_screen.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ClientNameSearchDropdownWidget extends StatefulWidget {
  @override
  _ClientNameSearchDropdownWidgetState createState() => _ClientNameSearchDropdownWidgetState();
}

class _ClientNameSearchDropdownWidgetState extends State<ClientNameSearchDropdownWidget> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  Timer? _debounce;

  @override
  void dispose() {
    _removeOverlay();
    _debounce?.cancel();
    super.dispose();
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _onSearchChanged(String query, InvoiceCubit cubit) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        cubit.searchCustomers(query);
      }
    });
  }

  void _toggleDropdown(BuildContext context, InvoiceCubit cubit) {
    if (_overlayEntry == null) {
      _overlayEntry = _createOverlayEntry(context, cubit);
      Overlay.of(context).insert(_overlayEntry!);
    } else {
      _removeOverlay();
    }
  }

  OverlayEntry _createOverlayEntry(BuildContext context, InvoiceCubit cubit) {
    RenderBox renderBox = context.findRenderObject() as RenderBox;
    var size = renderBox.size;

    return OverlayEntry(
      builder: (context) => Stack(
        children: [
          // This captures taps outside the dropdown to close it
          GestureDetector(
            onTap: _removeOverlay,
            behavior: HitTestBehavior.translucent,
            child: Container(color: Colors.transparent),
          ),
          Positioned(
            width: MediaQuery.of(context).size.width > 550
                ? MediaQuery.of(context).size.width / 2.2
                : MediaQuery.of(context).size.width * 0.9,
            child: CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: Offset(0, size.height + 5),
              child: Material(
                elevation: 8.0,
                borderRadius: BorderRadius.circular(8),
                clipBehavior: Clip.antiAlias,
                child: BlocBuilder<InvoiceCubit, InvoiceState>(
                  builder: (context, state) {
                    return Container(
                      color: Colors.white,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: TextField(
                              controller: cubit.searchCustomersController,
                              autofocus: true,
                              onChanged: (query) => _onSearchChanged(query, cubit),
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.search),
                                hintText: '${AppLocalizations.of(context)!.translate(keyString.search)}',
                                contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                            ),
                          ),
                          if (state is SearchCustomersLoadingState)
                            const Padding(
                              padding: EdgeInsets.all(15.0),
                              child: Center(child: CircularProgressIndicator()),
                            ),
                          if (state is SearchCustomersSuccessState)
                            cubit.searchResults.isEmpty
                                ? Padding(
                              padding: EdgeInsets.all(20.0.sp),
                              child: Column(
                                children: [
                                  Icon(Icons.person_off, color: Colors.grey, size: 40.sp),
                                  SizedBox(height: 10.h),
                                  Text(
                                    '${AppLocalizations.of(context)!.translate(keyString.no_results) ?? "No Result Found"}',
                                    style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                                  ),
                                ],
                              ),
                            )
                                : Flexible(
                            child: Container(
                              constraints: BoxConstraints(maxHeight: 250.h),
                              child: ListView.separated(
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                itemCount: cubit.searchResults.length,
                                separatorBuilder: (context, index) => Divider(height: 1),
                                itemBuilder: (context, index) {
                                  final client = cubit.searchResults[index];
                                  return ListTile(
                                    title: Text(client.nameAr ?? '', style: TextStyle(fontSize: 14.sp)),
                                      onTap: () {
                                        cubit.selectedClient = client;

                                        cubit.m_clearDiscountsFromItemsWithPresentage();
                                        cubit.m_clearDiscountsFromItems();

                                        cubit.allDiscountController.text = '0';
                                        cubit.discountController.text = '0';
                                        cubit.debtController.clear();
                                        cubit.cashController.clear();
                                        cubit.visaController.clear();

                                        cubit.allDiscountPersentageController.text =
                                            client.defaultDiscPer?.toString() ?? '0';

                                        // هنا بس تطبق الخصم مرة واحدة
                                        cubit.m_applyPercentageDiscountToAllItems();

                                        if (client.paymentType != null) {
                                          cubit.paymentType = client.paymentType == 0 ? 1 : client.paymentType;
                                        }

                                        setState(() {});
                                        _removeOverlay();
                                      }
                                  );
                                },
                              ),
                            ),
                          ),
                          if (state is SearchCustomersErrorState)
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(state.error, style: TextStyle(color: Colors.red)),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var cubit = InvoiceCubit.get(context);

    return BlocBuilder<InvoiceCubit, InvoiceState>(
      buildWhen: (previous, current) => current is GetCustomersLoadingState || current is SearchCustomersSuccessState,
      builder: (context, state) {
        return CompositedTransformTarget(
          link: _layerLink,
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => _toggleDropdown(context, cubit),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      hintText: '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      suffixIcon: Icon(Icons.arrow_drop_down),
                      filled: true,
                      fillColor: Colors.grey[50],
                    ),
                    child: Text(
                      cubit.selectedClient?.nameAr ?? '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
                      style: TextStyle(color: cubit.selectedClient == null ? Colors.grey : Colors.black),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
                  backgroundColor: AppColors.mainColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => Utils.navigateTo(context, AddClientScreen()),
                child: Icon(Icons.add, color: AppColors.white),
              ),
            ],
          ),
        );
      },
    );
  }
}