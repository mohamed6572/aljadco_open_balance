import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/accounent_future/account_statement_feature/cubit/account_statement_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';

class AccountStatmentBranchesWidget extends StatefulWidget {
   AccountStatmentBranchesWidget({Key? key,}) : super(key: key);
  @override
  State<AccountStatmentBranchesWidget> createState() => _AccountStatmentBranchesWidgetState();
}

class _AccountStatmentBranchesWidgetState extends State<AccountStatmentBranchesWidget> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  Widget build(BuildContext context) {
    var cubit = AccountStatementCubit.get(context); // Access the cubit

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${AppLocalizations.of(context)?.translate(keyString.chose_branch)}',
          style: TextStyle(fontWeight: FontWeight.normal, fontSize: 13),
        ),
        10.verticalSpace,
        // CompositedTransformTarget(
        //   link: _layerLink,
        //   child: GestureDetector(
        //     onTap: () {
        //       _toggleDropdown(context);
        //     },
        //     child: InputDecorator(
        //       decoration: InputDecoration(
        //         hintText:
        //             '${AppLocalizations.of(context)?.translate(keyString.branch_label)}',
        //         border: OutlineInputBorder(),
        //       ),
        //       child: BlocBuilder<AccountStatementCubit, AccountStatementState>(
        //         builder: (context, state) {
        //           return Text(
        //             cubit.selectedBranch == null
        //                 ? '${AppLocalizations.of(context)?.translate(keyString.chose_branch)}'
        //                 : cubit.selectedBranch?.nameAr?.toString() ??'',
        //             style: TextStyle(color: Colors.black),
        //           );
        //         },
        //       ),
        //     ),
        //   ),
        // ),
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
                // BlocBuilder<AccountStatementCubit, AccountStatementState>(
                //   builder: (context, state) {
                //     return Container(
                //       constraints: BoxConstraints(
                //         maxHeight: 200.0,
                //       ),
                //       child: ListView.builder(
                //         shrinkWrap: true,
                //         padding: EdgeInsets.zero,
                //         itemCount: cubit.branchsList.length,
                //         itemBuilder: (context, index) {
                //           final branch = cubit.branchsList[index];
                //
                //           // Determine if the current branch is selected
                //
                //
                //           return ListTile(
                //             title: Text(
                //               (context.read<LocaleCubit>().state==Locale('en')?branch.nameEn :branch.nameAr )?? '',
                //               style: TextStyle(
                //                 color: Colors.black,
                //                 fontWeight: FontWeight.normal,
                //               ),
                //             ),
                //             onTap: () {
                //               AccountStatementCubit.get(context).selectedBranch = branch;
                //               setState(() {
                //                 _overlayEntry?.remove();
                //                 _overlayEntry = null;
                //               });
                //             },
                //           );
                //         },
                //       ),
                //     );
                //   },
                // ),
                // if (cubit.branchsList.isEmpty)
                //   Padding(
                //     padding: EdgeInsets.all(10.0),
                //     child: Center(child: Text('لا يوجد فروع')),
                //   ),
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
