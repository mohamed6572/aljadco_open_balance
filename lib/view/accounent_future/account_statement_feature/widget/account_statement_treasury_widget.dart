import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/accounent_future/account_statement_feature/cubit/account_statement_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/local_service/cubit/local_cubit.dart';

class AccountStatementTreasuryWidget extends StatefulWidget {
  const AccountStatementTreasuryWidget({Key? key}) : super(key: key);

  @override
  State<AccountStatementTreasuryWidget> createState() => _AccountStatementTreasuryWidgetState();
}

class _AccountStatementTreasuryWidgetState extends State<AccountStatementTreasuryWidget> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  Widget build(BuildContext context) {
    var cubit = AccountStatementCubit.get(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('${AppLocalizations.of(context)!.translate(keyString.chose_trersury)}',style: AppStyles.medium14(context).copyWith(color: AppColors.black),),
        10.verticalSpace,
        CompositedTransformTarget(
          link: _layerLink,
          child: GestureDetector(
            onTap: () {
              _toggleDropdown(context, cubit);
            },
            child: InputDecorator(
              decoration: InputDecoration(
                hintText: '${AppLocalizations.of(context)!.translate(keyString.tresury)}',
                border: OutlineInputBorder(),
              ),
              child: Text(
                (context.read<LocaleCubit>().state== Locale('en')? cubit.selectedTreasury?.nameAr.toString():cubit.selectedTreasury?.nameAr.toString()) ?? '${AppLocalizations.of(context)!.translate(keyString.tresury)}',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _toggleDropdown(BuildContext context, AccountStatementCubit cubit) {

    if (_overlayEntry == null) {
      _overlayEntry = _createOverlayEntry(context, cubit);
      Overlay.of(context)!.insert(_overlayEntry!);
    } else {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  OverlayEntry _createOverlayEntry(BuildContext context, AccountStatementCubit cubit) {
    return OverlayEntry(
      builder: (context) => Positioned(
        width:Utils.dropdownWidth(context),
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, 60.0),
          child: Material(
            elevation: 4.0,
            child: BlocBuilder<AccountStatementCubit, AccountStatementState>(
              builder: (context, state) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      constraints: BoxConstraints(
                        maxHeight: 200.0,
                      ),
                      child:state is GetTransactionInitLoadingState ? Center(child: CircularProgressIndicator(),): ListView.builder(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: AccountStatementCubit.get(context).treasuriesList.length,///////////////////////////////////////
                        itemBuilder: (context, index) {
                          final treasury = AccountStatementCubit.get(context).treasuriesList[index];/////////////////////////////////
                          return ListTile(
                            title: Text((context.read<LocaleCubit>().state== Locale('en')?treasury.nameEn??'':treasury.nameAr??'') ,style: TextStyle(color: Colors.black),),

                            onTap: () {
                              AccountStatementCubit.get(context).selectTreasury(treasury);
                              _overlayEntry?.remove();
                              _overlayEntry = null;
                            },
                          );
                        },
                      ),
                    ),
                    if (AccountStatementCubit.get(context).treasuriesList.isEmpty)
                      Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Center(child: Text('${AppLocalizations.of(context)!.translate(keyString.no_results)}')),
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
