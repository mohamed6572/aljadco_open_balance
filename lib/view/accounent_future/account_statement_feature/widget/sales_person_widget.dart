import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/local_service/cubit/local_cubit.dart';
import '../cubit/account_statement_cubit.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';

class SalesPersonWidget extends StatefulWidget {
   SalesPersonWidget({Key? key }) : super(key: key);
  @override
  State<SalesPersonWidget> createState() => _SalesPersonWidgetState();
}

class _SalesPersonWidgetState extends State<SalesPersonWidget> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _removeDropdown();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = AccountStatementCubit.get(context);
    final selectedName = cubit.selectedSalesPerson?.nameAr ??
        AppLocalizations.of(context)!.translate(keyString.sales_person);

    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: () => _toggleDropdown(context),
        child: InputDecorator(
          decoration: InputDecoration(
            hintText: AppLocalizations.of(context)!
                .translate(keyString.sales_person),
            border: const OutlineInputBorder(),
            suffixIcon: const Icon(Icons.arrow_drop_down),
          ),
          child: Text(
            selectedName,
            style: const TextStyle(color: Colors.black),
          ),
        ),
      ),
    );
  }

  void _toggleDropdown(BuildContext context) {
    AccountStatementCubit.get(context).getSalesPerson();
    if (_overlayEntry == null) {
      _searchController.clear();
      _overlayEntry = _createOverlayEntry(context);
      Overlay.of(context).insert(_overlayEntry!);
    } else {
      _removeDropdown();
    }
  }

  void _removeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }


  OverlayEntry _createOverlayEntry(BuildContext context) {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Size size = renderBox.size;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    return OverlayEntry(
      builder: (context) => Positioned(
        left: offset.dx,
        top: offset.dy + size.height + 5,
        width: size.width,
        child: Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(8),
          child: BlocConsumer<AccountStatementCubit, AccountStatementState>(
            listener: (context, state) {
              // Optionally handle side effects here
            },
            builder: (context, state) {
              final cubit = AccountStatementCubit.get(context);
              final loading = state is SearchSalesPersonLoadingState;
              final error = state is SearchSalesPersonErrorState ? state.error : null;
              final list = cubit.salesPersonList;

              return Container(
                constraints: const BoxConstraints(maxHeight: 300),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Padding(
                    //   padding: const EdgeInsets.all(8.0),
                    //   child: TextField(
                    //     controller: _searchController,
                    //     autofocus: true,
                    //     decoration: InputDecoration(
                    //       hintText: AppLocalizations.of(context)!
                    //           .translate(keyString.productName),
                    //      // prefixIcon: const Icon(Icons.search),
                    //       contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                    //     ),
                    //
                    //   ),
                    // ),
                    if (loading)
                      const Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    if (error != null)
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Center(child: Text(error)),
                      ),
                    if (!loading && error == null)
                      Expanded(
                        child: list.isEmpty
                            ? const Center(child: Text("No results"))
                            : ListView.builder(
                          shrinkWrap: true,
                          itemCount: list.length,
                          itemBuilder: (context, index) {
                            final salesPerson = list[index];
                            return ListTile(
                              title: Text(isEnglish
                                  ? (salesPerson.nameEn ?? '')
                                  : (salesPerson.nameAr ?? '')),
                              onTap: () {
                                _removeDropdown();
                                cubit.selectedSalesPerson=salesPerson; // Use a method for selection
                                setState(() {});
                              },
                            );
                          },
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
