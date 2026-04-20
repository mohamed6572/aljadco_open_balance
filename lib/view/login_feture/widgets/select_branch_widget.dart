import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/local_service/cubit/local_cubit.dart';

class SelectBranchWidget extends StatelessWidget {
  const SelectBranchWidget({super.key, required this.cubit});

  final LoginCubit cubit;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      isExpanded: true,
      hint: Text(
        AppLocalizations.of(context)!
            .translate(keyString.chose_branch),
      ),
      value: (cubit.selectedBranchIndex != null &&
          cubit.selectedUser?.branches != null )
          ? cubit.selectedBranchIndex
          : null,
      onChanged: (int? newIndex) {
        // 1. Update the index in the cubit
        cubit.changeSelectedBranchIndex(newIndex);

        // 2. Null and Range Safety Check
        if (newIndex != null &&
            cubit.selectedUser?.branches != null &&
            newIndex >= 0 &&
            newIndex < cubit.selectedUser!.branches.length) {

          final selectedBranch = cubit.selectedUser!.branches[newIndex];

          // 3. Update Cubit state
          cubit.selectedBranch = selectedBranch;
          cubit.branchName = selectedBranch.nameAr;

          // 4. Clean Debugging (Logs the Name instead of the whole JSON object)
          debugPrint('==> [ cubit.selectedBranch Selected] Name: ${ cubit.selectedBranch?.nameAr}, Index: $newIndex');
          debugPrint('==> [Branch Selected] Name: ${selectedBranch.nameAr}, Index: $newIndex');



        } else {
          // Handling the case where the selection might be cleared
          cubit.selectedBranch = null;
          cubit.branchName = null;
          debugPrint('==> [Branch Selection] Cleared or Invalid');
        }
      },
      items: cubit.selectedUser?.branches
          .asMap()
          .entries
          .map((entry) {
        return DropdownMenuItem<int>(
          value: entry.key,
          child: Text(
             entry.value.nameAr ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),
      validator: (value) => value == null
          ? AppLocalizations.of(context)!
          .translate(keyString.branch_required)
          : null,
    );
  }
}
// import 'package:aljadco_open_balance/core/local_service/key_string.dart';
// import 'package:aljadco_open_balance/core/local_service/local_service.dart';
// import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../core/local_service/cubit/local_cubit.dart';
//
// class SelectBranchWidget extends StatelessWidget {
//   const SelectBranchWidget({super.key, required this.cubit});
//
//   final LoginCubit cubit;
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: DropdownButtonFormField<int>(
//         isExpanded: true,
//         hint: Text(
//           AppLocalizations.of(context)!
//               .translate(keyString.chose_branch),
//         ),
//         value: (cubit.selectedBranchIndex != null &&
//             cubit.branchModel?.obj != null &&
//             cubit.selectedBranchIndex! <
//                 cubit.branchModel!.obj!.length)
//             ? cubit.selectedBranchIndex
//             : null,
//         onChanged: (int? newIndex) {
//           cubit.changeSelectedBranchIndex(newIndex);
//           cubit.companyId =
//           cubit.branchModel!.obj![newIndex!].companyId! as int;
//           cubit.Id = cubit.branchModel!.obj![newIndex].id! as int;
//           cubit.branchName =
//           cubit.branchModel!.obj![newIndex].nameAr!;
//         },
//         items: cubit.branchModel?.obj
//             ?.asMap()
//             .entries
//             .map((entry) {
//           return DropdownMenuItem<int>(
//             value: entry.key,
//             child: Text(
//               context.read<LocaleCubit>().state == const Locale('en')
//                   ? entry.value.nameEn ?? ''
//                   : entry.value.nameAr ?? '',
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//             ),
//           );
//         }).toList(),
//         validator: (value) => value == null
//             ? AppLocalizations.of(context)!
//             .translate(keyString.branch_required)
//             : null,
//       ),
//     );
//   }
// }
