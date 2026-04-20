import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/const/styles.dart';
import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../../../../../../../core/utils/utils.dart';
import '../../../../../../sales_feture/widgets/invoice_sales/add_sales_invoice/models/selected_item_modedl.dart';
import '../../../../../../sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';

class OfflineInvoiceDetails extends StatelessWidget {
   OfflineInvoiceDetails({super.key,required this.items});
List<D_SelectedItem> items;
   @override
   Widget build(BuildContext context) {
     return BlocConsumer<InvoiceCubit, InvoiceState>(
       listener: (context, state) {

       },
       builder: (context, state) {
         var cubit = InvoiceCubit.get(context);
         return Scaffold(
           appBar: Utils.appBar(title: AppLocalizations.of(context)!.translate(keyString.invoice_details), context: context,

           ),
           body:ListView.builder(itemBuilder: (context,index){
             var  item =items[index];
             return Container(
               padding: EdgeInsets.all(10),
               margin: EdgeInsets.all(5),
               decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(12),
                   border: Border.all(color: AppColors.mainColor)
               ),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Row(
                     children: [
                       Container(
                         height: 10,
                         width: 10,
                         decoration: BoxDecoration(
                             color: AppColors.selectedColor,
                             shape: BoxShape.circle
                         ),
                       ),
                       SizedBox(width: 10,),
                       Text(item.product.nameAr??'',style: AppStyles.bold20(context).copyWith(color: AppColors.black),),
                       Spacer(),
                       IconButton(onPressed: (){
                         cubit.D_removeItemFromList(index);
                       },icon: Icon(Icons.delete,color: AppColors.error,),)
                     ],
                   ), Padding(
                     padding: const EdgeInsets.symmetric(horizontal: 12.0),
                     child: Text('${item.pricePerPiece} * ${item.quantity} = ${item.totalAfterVat}  '+(AppLocalizations.of(context)!.locale==Locale('en')?'Sar':'ريال'),style: AppStyles.bold20(context).copyWith(color: AppColors.black),),
                   ),



                 ],
               ),
             );
           },itemCount:items.length,),

         );
       },
     );
   }
}
