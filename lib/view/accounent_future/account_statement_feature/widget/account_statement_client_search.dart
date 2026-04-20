import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/add_client_screen/add_client_screen.dart';
import 'package:aljadco_open_balance/view/accounent_future/account_statement_feature/cubit/account_statement_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/local_service/cubit/local_cubit.dart';
import '../../../../../core/local_service/key_string.dart';
import '../../../../../core/local_service/local_service.dart';

class AccountStateClientSearchWidget extends StatefulWidget {
  @override
  _AccountStateClientSearchWidgetState createState() => _AccountStateClientSearchWidgetState();
}

class _AccountStateClientSearchWidgetState extends State<AccountStateClientSearchWidget> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  Widget build(BuildContext context) {
    var cubit = AccountStatementCubit.get(context);

    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: () {
          _toggleDropdown(context, cubit);
        },
        child: InputDecorator(
          decoration: InputDecoration(
            hintText: '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
            border: OutlineInputBorder(),
            suffixIcon: const Icon(Icons.arrow_drop_down),
          ),
          child: Text(
            (context.read<LocaleCubit>().state == Locale('en') ?cubit.selectedClient?.nameEn:cubit.selectedClient?.nameAr) ?? '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
            style: TextStyle(color: Colors.black),
          ),
        ),
      ),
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
        width: Utils.dropdownWidth(context),
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, 60.0),  // Adjust this value based on the height of the InputDecorator
          child: Material(
            elevation: 4.0,
            child: BlocBuilder<AccountStatementCubit, AccountStatementState>(
              builder: (context, state) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(10.0),
                      child: TextField(
                        controller: cubit.searchCustomersController,
                        onChanged: (query) async {
                          await cubit.searchCustomers(query);
                        },
                        decoration: InputDecoration(
                          hintText: '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
                          contentPadding: EdgeInsets.symmetric(vertical: 10.0,horizontal: 10.0),
                        ),
                      ),
                    ),
                    if (state is SearchCustomersLoadingState)
                      Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    if (state is SearchCustomersSuccessState)
                      Container(
                        constraints: BoxConstraints(
                          maxHeight: 200.0, // Limit the height of the dropdown list
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: cubit.searchResults.length,
                          itemBuilder: (context, index) {
                            final client = cubit.searchResults[index];
                            return ListTile(
                              title: Text(context.read<LocaleCubit>().state == Locale('en') ?client.nameEn??'':client.nameAr ?? ''),

                              onTap: () {
                                setState(() {
                                  AccountStatementCubit.get(context).selectedClient = client;
                                });
                                _overlayEntry?.remove();
                                _overlayEntry = null;
                              },
                            );
                          },
                        ),
                      ),
                    if (state is SearchCustomersErrorState)
                      Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Center(child: Text(state.error)),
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
