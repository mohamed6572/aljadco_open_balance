import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/add_client_screen/add_client_screen.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';

class SaleOfferClientName extends StatefulWidget {
  @override
  _SaleOfferClientNameState createState() => _SaleOfferClientNameState();
}

class _SaleOfferClientNameState extends State<SaleOfferClientName> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  Widget build(BuildContext context) {
    var cubit = SaleOfferPriceCubit.get(context);

    return BlocConsumer<SaleOfferPriceCubit, SaleOfferPriceState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return CompositedTransformTarget(
          link: _layerLink,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [ state is GetCustomersLoadingState ? Center(child: CircularProgressIndicator()) :   Expanded(
              child: GestureDetector(
                onTap: () {
                  _toggleDropdown(context, cubit);
                },
                child: InputDecorator(
                  decoration: InputDecoration(
                    hintText: '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
                    border: OutlineInputBorder(),
                  ),
                  child: Text(
                    cubit.selectedClient?.nameAr ?? '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
                    style: TextStyle(color: Colors.black),

                  ),
                ),
              ),
            ),

              10.horizontalSpace,
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.mainColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Utils.navigateTo(context, AddClientScreen());
                },
                child: Icon(Icons.add, color: AppColors.white),
              ),
            ],
          ),
        );
      },
    );
  }

  void _toggleDropdown(BuildContext context, SaleOfferPriceCubit cubit) {
    if (_overlayEntry == null) {
      print(MediaQuery.sizeOf(context).width);
      _overlayEntry = _createOverlayEntry(context, cubit);
      Overlay.of(context)!.insert(_overlayEntry!);
    } else {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  OverlayEntry _createOverlayEntry(BuildContext context, SaleOfferPriceCubit cubit) {
    return OverlayEntry(
      builder: (context) => Positioned(
        width: MediaQuery.of(context).size.width >550 ? MediaQuery.of(context).size.width/2.2 : MediaQuery.of(context).size.width * 0.9,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, 60.0),  // Adjust this value based on the height of the InputDecorator
          child: Material(
            elevation: 4.0,
            child: BlocBuilder<SaleOfferPriceCubit, SaleOfferPriceState>(
              builder: (context, state) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(10.0),
                      child: TextField(
                        controller: cubit.searchCustomersController,
                        onChanged: (query) async {
                          await cubit.searchCustomers(query);
                        },
                        decoration: InputDecoration(
                          hintText: '${AppLocalizations.of(context)!.translate(keyString.search)}',
                          contentPadding: EdgeInsets.symmetric(vertical: 10.0.h,horizontal: 10.0.w),
                        ),
                      ),
                    ),
                    if (state is SearchCustomersLoadingState)
                      Padding(
                        padding: EdgeInsets.all(10.0.sp),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    if (state is SearchCustomersSuccessState)
                      Container(
                        constraints: BoxConstraints(
                          maxHeight: 200.0, // Limit the height of the dropdown list
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: cubit.searchResults.length,
                          itemBuilder: (context, index) {
                            final client = cubit.searchResults[index];
                            return ListTile(
                              title: Text( (context.read<LocaleCubit>().state == Locale('en') ?client.nameEn : client.nameAr) ?? ''),

                              onTap: () {
                                setState(() {
                                  cubit.selectedClient = client;
                                });
                                _overlayEntry?.remove();
                                _overlayEntry = null;
                              },
                            );
                          },
                        ),
                      ),
                    if (cubit.allClients.isNotEmpty&&cubit.searchResults.isEmpty)
                      Container(
                        constraints: BoxConstraints(
                          maxHeight: 200.0, // Limit the height of the dropdown list
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: cubit.allClients.length,
                          itemBuilder: (context, index) {
                            final client = cubit.allClients[index];
                            return ListTile(
                              title: Text((context.read<LocaleCubit>().state == Locale('en') ?client.nameEn : client.nameAr) ?? ''),

                              onTap: () {
                                setState(() {
                                  cubit.selectedClient = client;
                                });
                                _overlayEntry?.remove();
                                _overlayEntry = null;
                              },
                            );
                          },
                        ),
                      ),
                    if (state is SearchCustomersErrorState)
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
