import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';

import '../../../../../../../core/local_service/cubit/local_cubit.dart';

class SaleOfferProductNameSearchDropdownWidget extends StatefulWidget {
  @override
  _SaleOfferProductNameSearchDropdownWidgetState createState() =>
      _SaleOfferProductNameSearchDropdownWidgetState();
}

class _SaleOfferProductNameSearchDropdownWidgetState
    extends State<SaleOfferProductNameSearchDropdownWidget> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  Widget build(BuildContext context) {
    var cubit = SaleOfferPriceCubit.get(context);

    return BlocBuilder<SaleOfferPriceCubit, SaleOfferPriceState>(
      builder: (context, state) {
        return Column(
          children: [
            CompositedTransformTarget(
              link: _layerLink,
              child: GestureDetector(
                onTap: () => _onProductTap(cubit),
                child: InputDecorator(
                  decoration: InputDecoration(
                    hintText: '${AppLocalizations.of(context)!.translate(keyString.productName)}',
                    border: OutlineInputBorder(),
                  ),
                  child: Text(
                    cubit.selectedProduct?.nameAr ?? '${AppLocalizations.of(context)!.translate(keyString.productName)}',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),
            ),
            //  if (cubit.selectedProduct?.itemUnits != null)
            SizedBox(height: 10.h),
            _buildPriceAndQuantityRow(cubit),
            SizedBox(height: 10.h),
            _buildDiscountAndAddRow(cubit),
          ],
        );
      },
    );
  }

  void _onProductTap(SaleOfferPriceCubit cubit) {
    setState(() {
      cubit.productSearchResults.clear();
      cubit.selectedProduct = null;
      cubit.price = 0;
      cubit.quantityController.text = '0';
      cubit.priceAfterDiscount = 0;
    });
    _toggleDropdown(context, cubit);
  }

  void _toggleDropdown(BuildContext context, SaleOfferPriceCubit cubit) {
    if (_overlayEntry == null) {
      _overlayEntry = _createOverlayEntry(context, cubit);
      Overlay.of(context)!.insert(_overlayEntry!);
    } else {
      _overlayEntry?.remove();
      _overlayEntry = null;
    }
  }

  OverlayEntry _createOverlayEntry(
      BuildContext context, SaleOfferPriceCubit cubit) {
    return OverlayEntry(
      builder: (context) => Positioned(
        width: MediaQuery.sizeOf(context).width > 550
            ? MediaQuery.sizeOf(context).width / 2.2
            : MediaQuery.sizeOf(context).width * 0.9,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, 60.0), // Adjust based on InputDecorator height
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
                        controller: cubit.searchProductController,
                        onChanged: (query) async =>
                            await cubit.searchProduct(query),
                        decoration: InputDecoration(
                          hintText: '${AppLocalizations.of(context)!.translate(keyString.productName)}',
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10.0.h, horizontal: 10.0.w),
                        ),
                      ),
                    ),
                    if (state is SearchProductLoadingState)
                      Padding(
                        padding: EdgeInsets.all(10.0.sp),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    if (state is SearchProductSuccessState)
                      Container(
                        constraints: BoxConstraints(
                          maxHeight:
                              200.0, // Limit the height of the dropdown list
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: cubit.productSearchResults.length,
                          itemBuilder: (context, index) {
                            final product = cubit.productSearchResults[index];
                            return ListTile(
                              title: Text((context.read<LocaleCubit>().state == Locale('en') ?product.nameEn : product.nameAr) ?? ''),
                              onTap: () {
                                setState(() {
                                  cubit.selectedProduct = product;
                                  cubit.price = product.price ?? 0;
                                  cubit.priceController.text =
                                      (product.price ?? 0).toString();
                                });
                                _overlayEntry?.remove();
                                _overlayEntry = null;
                              },
                            );
                          },
                        ),
                      ),
                    if (state is SearchProductErrorState)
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

  Widget _buildPriceAndQuantityRow(SaleOfferPriceCubit cubit) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Row(
        children: [ Text(
          '${AppLocalizations.of(context)!.translate(keyString.quantity)}',
          style: AppStyles.bold18(context).copyWith(color: AppColors.black),
        ),

          5.horizontalSpace,  IntrinsicWidth(
            child: TextField(
              controller: cubit.quantityController,
              keyboardType: TextInputType.number,
              onChanged: (value) => _onQuantityChanged(value, cubit),
              decoration: InputDecoration(
                hintText: '${AppLocalizations.of(context)!.translate(keyString.quantity)}',
              ),
            ),
          ),

        ],
      ),
  Row(
        children: [ Text(
          '${AppLocalizations.of(context)!.translate(keyString.price)}',
          style: AppStyles.bold18(context).copyWith(color: AppColors.black),
        ),

          5.horizontalSpace,  IntrinsicWidth(
            child: TextField(
              controller: cubit.priceController,
              keyboardType: TextInputType.number,
              onChanged: (value) => _onPriceChanged(value, cubit),
              decoration: InputDecoration(
                hintText:
                '${AppLocalizations.of(context)!.translate(keyString.price)}',
                hintTextDirection: TextDirection.rtl,
              ),
            ),
          ),

        ],
      ),

        // SizedBox(width: 10.w),Text(
        //   '${AppLocalizations.of(context)!.translate(keyString.price)} : ${cubit.price.toString()}',
        //   style: AppStyles.bold18(context).copyWith(color: AppColors.black),
        // ),

      ],
    );
  }
  void _onPriceChanged(String value, SaleOfferPriceCubit cubit) {
    num priceValue = num.tryParse(value) ?? 0;
    if (priceValue < 0) priceValue = num.parse(cubit.price.toString());
    cubit.selectedProduct!.price = priceValue;
    print('priceValue $priceValue');
    print('price ${cubit.selectedProduct!.price}');
    cubit.price = priceValue ;

    setState(() {});
    print('price ${cubit.price}');
    // print(cubit.price = cubit.price *  priceValue);
    cubit.priceController.selection = TextSelection.fromPosition(
      TextPosition(offset: cubit.priceController.text.length),
    );
  }
  void _onQuantityChanged(String value, SaleOfferPriceCubit cubit) {
    int quantity = int.tryParse(value) ?? 0;
    if (quantity < 0) quantity = 0;
    cubit.quantityController.text = quantity.toString();
    print('quantity $quantity');
    cubit.price = (cubit.selectedProduct!.price! * quantity)!;

    setState(() {});
    print('price ${cubit.price}');
    // print(cubit.price = cubit.price *  quantity);
    cubit.quantityController.selection = TextSelection.fromPosition(
      TextPosition(offset: cubit.quantityController.text.length),
    );
  }

  Widget _buildDiscountAndAddRow(SaleOfferPriceCubit cubit) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Expanded(
        child: TextField(
          controller: cubit.discountController,
          keyboardType: TextInputType.number,
          onChanged: (value) => _onDiscountChanged(value, cubit),
          decoration: InputDecoration(
            hintText: '${AppLocalizations.of(context)!.translate(keyString.discount)}',

          ),
        ),
      ),SizedBox(width: 10.w), Text(
        ' ${cubit.priceAfterDiscount.floorToDouble().toString()} : ${AppLocalizations.of(context)!.translate(keyString.after_discount)}',
        style: AppStyles.bold18(context).copyWith(color: AppColors.black),
      ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.mainColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () => cubit.calculatePrice(),
          child: Icon(Icons.add, color: AppColors.white),
        ),



      ],
    );
  }

  void _onDiscountChanged(String value, SaleOfferPriceCubit cubit) {
    // Parse the discount value, default to 0 if invalid
    int discountValue = int.tryParse(value) ?? 0;

    // Ensure discount is not negative
    if (discountValue < 0) {
      discountValue = 0;
    }

    // Update the discount controller's text
    cubit.discountController.text = discountValue.toString();

    cubit.priceAfterDiscount = cubit.price.toDouble() - discountValue;
    setState(() {});
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    super.dispose();
  }
}
