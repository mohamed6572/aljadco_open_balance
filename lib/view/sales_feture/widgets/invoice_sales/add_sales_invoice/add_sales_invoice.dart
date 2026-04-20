// import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/botom_widget.dart';
// import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/rent_cars_selected_items_list.dart';
// import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:aljadco_open_balance/core/const/colors.dart';
// import 'package:aljadco_open_balance/core/const/styles.dart';
// import 'package:aljadco_open_balance/core/utils/utils.dart';
// import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/clientName_search_drop_down_widget.dart';
//
// import 'widgets/transfer_product_search_widget.dart';
//
// class AddSalesInvoice extends StatelessWidget {
//   const AddSalesInvoice({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<InvoiceCubit, InvoiceState>(
//       builder: (context, state) {
//         var cubit = InvoiceCubit.get(context);
//         return Scaffold(
//           appBar: Utils.appBar(
//               title: 'اضافة فاتورة',
//               context: context,
//               leading: IconButton(
//                   onPressed: () {
//                     cubit.clearSelectedItems();
//                     Navigator.pop(context);
//                   },
//                   icon: Icon(Icons.arrow_back))),
//           body: Padding(
//             padding: EdgeInsets.all(20.0.sp),
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       Text(
//                         'اسم العميل',
//                         style: AppStyles.bold18(context)
//                             .copyWith(color: AppColors.black),
//                       )
//                     ],
//                   ),
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                   ClientNameSearchDropdownWidget(),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       Text(
//                         'اسم الصنف',
//                         style: AppStyles.bold18(context)
//                             .copyWith(color: AppColors.black),
//                       )
//                     ],
//                   ),
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                   ProductNameSearchDropdownWidget(),
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                   SelectedItemsList(),
//                 ],
//               ),
//             ),
//           ),
//           bottomNavigationBar: BotomWidget(),
//         );
//       },
//       listener: (context, state) {
//         if (state is CreateInvoiceSuccessState) {
//           Utils.toastSuccess(context, message: 'تم اضافة الفاتورة بنجاح');
//         } else if (state is CreateInvoiceErrorState) {
//           Utils.toastFailed(context, message: state.error);
//         }
//       },
//     );
//   }
// }
import 'package:aljadco_open_balance/core/const/assets.dart';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/core/widgets/custom_button.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/add_invoice_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/botom_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/desktop/d_add_sales_invoice.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/mobile/m_add_sales_invoice.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/selected_items_list.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/tablet/tablet_add_sales_invoice.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
class AddSalesInvoice extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobileLayout: (context) => MAddSalesInvoice(),
      tabletLayout: (context) => TabletAddSalesInvoice(),
      desktopLayout: (context) => DAddSalesInvoice(),
    );
  }
}
