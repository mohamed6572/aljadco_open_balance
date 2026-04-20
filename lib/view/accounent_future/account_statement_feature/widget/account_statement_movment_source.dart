import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/local_service/key_string.dart';
import '../../../../core/local_service/local_service.dart';
import '../cubit/account_statement_cubit.dart';


class AStatMovementsSourceWidget extends StatefulWidget {
  const AStatMovementsSourceWidget({Key? key}) : super(key: key);

  @override
  State<AStatMovementsSourceWidget> createState() => _AStatMovementsSourceWidgetState();
}

class _AStatMovementsSourceWidgetState extends State<AStatMovementsSourceWidget> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  Widget build(BuildContext context) {
    var cubit = AccountStatementCubit.get(context); // Access the cubit

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${AppLocalizations.of(context)?.translate(keyString.statement_movement)}',
          style: AppStyles.medium14(context).copyWith(color: AppColors.black),
        ),
        10.verticalSpace,
        CompositedTransformTarget(
          link: _layerLink,
          child: GestureDetector(
            onTap: () {
              _toggleDropdown(context);
            },
            child: InputDecorator(
              decoration: InputDecoration(
                hintText: '${AppLocalizations.of(context)?.translate(keyString.statement_movement)}',
                border: OutlineInputBorder(),
              ),
              child: BlocBuilder<AccountStatementCubit, AccountStatementState>(
                builder: (context, state) {
                  return Text(
                    cubit.selectedMovment.isEmpty
                        ? '${AppLocalizations.of(context)?.translate(keyString.statement_movement)}'
                        : cubit.selectedMovment
                        .map((item) => item.keys.first)
                        .join(', '),
                    style: TextStyle(color: Colors.black),

                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _toggleDropdown(BuildContext context) {
    if (_overlayEntry == null) {
      _overlayEntry = _createOverlayEntry(context);
      Overlay.of(context)!.insert(_overlayEntry!);
    } else {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  OverlayEntry _createOverlayEntry(BuildContext context) {
    var cubit = AccountStatementCubit.get(context); // Access the cubit

    return OverlayEntry(
      builder: (context) => Positioned(
        width: Utils.dropdownWidth(context),
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, 60.0),
          child: Material(
            elevation: 4.0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  constraints: BoxConstraints(
                    maxHeight: 200.0,
                  ),
                  child: BlocBuilder<AccountStatementCubit, AccountStatementState>(
                    builder: (context, state) {
                      return  ListView.builder(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: cubit.movmentList.length,
                        itemBuilder: (context, index) {
                          final movementKey =context.read<LocaleCubit>().state == Locale('en') ? cubit.movementListEn[index].keys.first:cubit.movmentList[index].keys.first;

                          final movementValue = cubit.movmentList[index].values.first;

                          // Determine if the current movement is selected
                          bool isSelected = cubit.selectedMovment.any((element) => element.keys.first == movementKey);

                          return ListTile(
                            title: Text(

                              movementKey,
                              style: TextStyle(
                                color: isSelected ? AppColors.mainColor : Colors.black,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                            onTap: () {
                             AccountStatementCubit.get(context).toggleMovementSelection(movementKey, movementValue);


                            },
                          );
                        },
                      )
                       ;
                    },
                  ),
                ),
                if (cubit.movmentList.isEmpty)
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Center(child: Text('لا يوجد حركات')),
                  ),
              ],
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
