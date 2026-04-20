import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/all_product_model.dart';

class SaleOrderSelectedItem {
  AllProductsItemUnits product;
     num? quantity;
   num? discount;
   num? priceAfterDiscount;
   num? pricePerPiece;
   num? vat;
  num? priceAfterVat;


  SaleOrderSelectedItem({
    required this.product,
    required this.quantity,
    required this.discount,
    required this.priceAfterDiscount,
    required this.pricePerPiece,
    required this.vat,
    required this.priceAfterVat,

  });
}