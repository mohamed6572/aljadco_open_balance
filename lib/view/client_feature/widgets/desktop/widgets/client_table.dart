import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';


import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../../../cubit/client_cubit.dart';

class ClientTable extends StatelessWidget {
   ClientTable({required this.scrollHelper});

   InfiniteScrollHelper scrollHelper;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ClientCubit, ClientState>(
      builder: (context, state) {
        var cubit = ClientCubit.get(context);
        final bool isSearching = cubit.searchController.text.isNotEmpty;
        final spendDataList = isSearching ? (cubit.searchResults ?? []) : (cubit.clients ?? []);
        
        final bool isLoadingMore = state is GetClientsLoading && state.isLoadingMore;

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollHelper.scrollController,
                    child: Table(
                      border: TableBorder.all(color: AppColors.mainColor),
                      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                      columnWidths: const {
                        0: FlexColumnWidth(1),
                        1: FlexColumnWidth(1),
                        2: FlexColumnWidth(1),
                        3: FlexColumnWidth(1),
                        4: FlexColumnWidth(1),
                        5: FlexColumnWidth(1),
                        6: FlexColumnWidth(1),
                      },
                      children: [
                        TableRow(
                          children: [
                            tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.document_number)}'),
                            tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.arabic_name)}'),
                            tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.english_name)}'),
                            tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.create_date)}'),
                            tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.branch_label)}'),
                            tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.actions)}'),
                          ],
                        ),
                        ...spendDataList.map(
                          (data) => TableRow(
                            children: [
                              tableCell('#${data.clientCode}'),
                              tableCell(data.nameAr ?? 'N/A'),
                              tableCell('${data.nameEn} '),
                              tableCell(data.createdDate.toString()),
                              tableCell(data.branchName.toString()),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      cubit.getClientsById(id: data.id!);
                                    },
                                    icon: const Icon(Icons.remove_red_eye),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ).toList(),
                      ],
                    ),
                  ),
                ),
                if (isLoadingMore)
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(),
                  ),
              ],
            ),
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}