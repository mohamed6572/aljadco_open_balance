import 'package:aljadco_open_balance/view/client_feature/models/client_responce_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/const/colors.dart';
import '../../../../core/const/styles.dart';
import '../../../../core/local_service/key_string.dart';
import '../../../../core/local_service/local_service.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/client_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'mobile/update_client.dart';

class ClientWidget extends StatelessWidget {
   ClientWidget({Key? key, required this.data}) : super(key: key);
ClientPagedResult  data;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ClientCubit, ClientState>(
  listener: (context, state) {

  },
  builder: (context, state) {
    var cubit = ClientCubit.get(context);
    return GestureDetector(
      onTap: () {

cubit.getClientsById(id: data.id!);



      },
      child: Container(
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('#${data.clientCode}',
                    style: AppStyles.medium18(context)
                        .copyWith(color: AppColors.grey))
                ,
                if(data.isDefault==true)
                Text('Default Client',
                    style: AppStyles.bold18(context)
                        .copyWith(color: AppColors.selectedColor)),
              ],
            ),

            Row(
              children: [
                Text(
                  '${AppLocalizations.of(context)!.translate(keyString.arabic_name)} : ',
                  style: AppStyles.regular20(context)
                      .copyWith(color: Colors.black54),
                ),
                Expanded(
                  child: Text(
                    '${data.nameAr}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.bold20(context).copyWith(color: AppColors.mainColor),
                    // Align text to the right
                  ),
                ),


              ],
            ),

            InvoiceTextWidget(
              leftText: '${data.nameEn}',
              rightText: '${AppLocalizations.of(context)!.translate(keyString.english_name)} : ',
            ),
            InvoiceTextWidget(
              leftText: '${data.branchName}',
              rightText: '${AppLocalizations.of(context)!.translate(keyString.branch_label)} : ',
            ),
            // InvoiceTextWidget(
            //   leftText: '${DateFormat.yMMMd().format(DateTime())}',
            //   rightText: '${AppLocalizations.of(context)!.translate(keyString.create_date)} : ',
            // ),


          ],        ),
      ),);
    });
  }
}

