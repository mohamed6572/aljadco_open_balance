import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/all_product_model.dart';

class SaleOfferSelectedItem {
  AllProductsItemUnits product;
     num? quantity;
   num? discount;
   double? priceAfterDiscount;
   num? pricePerPiece;

  SaleOfferSelectedItem({
    required this.product,
    required this.quantity,
    required this.discount,
    required this.priceAfterDiscount,
    required this.pricePerPiece,
  });
}