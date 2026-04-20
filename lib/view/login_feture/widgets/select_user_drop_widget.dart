import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/local_service/cubit/local_cubit.dart';

class SelectUserDropWidget extends StatelessWidget {
  const SelectUserDropWidget({super.key, required this.cubit});

  final LoginCubit cubit;

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<String>(
      popupProps: PopupProps.menu(
        showSearchBox: true,
        searchFieldProps: TextFieldProps(
          decoration: InputDecoration(
            hintText: AppLocalizations.of(context)!.translate(keyString.username_label),
          ),
        ),
      ),
      items:(filter, loadProps) {
        debugPrint('==> DropdownSearch items called with filter: $filter');
        debugPrint('==> DropdownSearch items called with loadProps: $loadProps');
        return  cubit.loginData?.users.map((e) => e.userName ?? '').toList() ?? [];
      },
      decoratorProps: DropDownDecoratorProps(
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context)!.translate(keyString.username_label),
        ),
      ),
      selectedItem: cubit.selectedUser?.userName,
      // dropdownDecoratorProps: DropDownDecoratorProps(
      //   dropdownSearchDecoration: InputDecoration(
      //     hintText: AppLocalizations.of(context)!.translate(keyString.username_label),
      //   ),
      // ),
      onChanged: (String? newValue) {
        final index = cubit.loginData?.users.indexWhere((e) => e.userName == newValue);
        if (index != null && index >= 0) {
          cubit.changeUser(index);
        }
      },
      validator: (value) => (value == null || value.isEmpty)
          ? AppLocalizations.of(context)!.translate(keyString.username_label)
          : null,
    );
    // return DropdownButtonFormField<int>(
    //   isExpanded: true,
    //   hint: Text(
    //     AppLocalizations.of(context)!
    //         .translate(keyString.username_label),
    //   ),
    //   value: (cubit.selectedUser != null &&
    //       cubit.loginData!= null
    //   )
    //       ? int.tryParse(cubit.selectedUser?.id??'0')
    //       : null,
    //   onChanged: (int? newIndex) {
    //     cubit.changeUser(newIndex);
    //
    //   },
    //   items: cubit.loginData?.users
    //       .asMap()
    //       .entries
    //       .map((entry) {
    //     return DropdownMenuItem<int>(
    //       value: entry.key,
    //       child: Text(
    //
    //         entry.value.userName ?? '',
    //
    //         maxLines: 1,
    //         overflow: TextOverflow.ellipsis,
    //       ),
    //     );
    //   }).toList(),
    //   validator: (value) => value == null
    //       ? AppLocalizations.of(context)!
    //       .translate(keyString.username_label)
    //       : null,
    // );
  }
}
