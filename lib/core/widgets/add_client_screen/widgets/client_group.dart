import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:flutter/material.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/add_client_screen/add_client_screen.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../local_service/key_string.dart';
import '../../../local_service/local_service.dart';

class ClientGroup extends StatefulWidget {
  @override
  _ClientGroupState createState() => _ClientGroupState();
}

class _ClientGroupState extends State<ClientGroup> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  Widget build(BuildContext context) {
    var cubit = InvoiceCubit.get(context);

    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: () {

          _toggleDropdown(context, cubit);
          cubit.getClientInit();
        },
        child: InputDecorator(
          decoration: InputDecoration(
            hintText: '${AppLocalizations.of(context)?.translate(keyString.clients_group)}',
            border: OutlineInputBorder(),
          ),
          child: Text(
            (context.read<LocaleCubit>().state==Locale('en')?cubit.selectedClientGroupManagment?.nameEn:cubit.selectedClientGroupManagment?.nameAr) ?? '${AppLocalizations.of(context)?.translate(keyString.clients_group)}',
            style: TextStyle(color:cubit.selectedClientGroupManagment!=null ? AppColors.black: Colors.grey),
          ),
        ),
      ),
    );
  }

  void _toggleDropdown(BuildContext context, InvoiceCubit cubit) {
    if (_overlayEntry == null) {
      _overlayEntry = _createOverlayEntry(context, cubit);
      Overlay.of(context)!.insert(_overlayEntry!);

    } else {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  OverlayEntry _createOverlayEntry(BuildContext context, InvoiceCubit cubit) {
    return OverlayEntry(
      builder: (context) => Positioned(
        width:Utils.dropdownWidth(context),
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, 60.0),  // Adjust this value based on the height of the InputDecorator
          child: Material(
            elevation: 4.0,
            child: BlocBuilder<InvoiceCubit, InvoiceState>(
              builder: (context, state) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (state is GetClientInitLoadingState)
                      Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    if (state is GetClientInitSuccessState)
                      Container(
                        constraints: BoxConstraints(
                          maxHeight: 200.0, // Limit the height of the dropdown list
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: cubit.clientInit_clientGroupManagmentList?.length,
                          itemBuilder: (context, index) {
                            final client = cubit.clientInit_clientGroupManagmentList?[index];
                            return ListTile(
                              title: Text((context.read<LocaleCubit>().state==Locale('en')?client?.nameEn:client?.nameAr) ?? ''),

                              onTap: () {
                                setState(() {
                                  cubit.selectedClientGroupManagment = client;
                                });
                                _overlayEntry?.remove();
                                _overlayEntry = null;
                              },
                            );
                          },
                        ),
                      ),
                    if (state is GetClientInitErrorState)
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
