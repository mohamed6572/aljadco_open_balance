import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import '../../../../core/widgets/infinite_scroll_helper.dart';
import '../../cubit/client_cubit.dart';
import '../../models/client_responce_model.dart';
import '../client_widget.dart';

class MobileClientWidget extends StatefulWidget {
  final InfiniteScrollHelper scrollHelper;

  const MobileClientWidget({
    Key? key,
    required this.scrollHelper,
  }) : super(key: key);

  @override
  State<MobileClientWidget> createState() => _MobileClientWidgetState();
}
class _MobileClientWidgetState extends State<MobileClientWidget> {

  @override
  void initState() {
    super.initState();
    widget.scrollHelper.scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (widget.scrollHelper.scrollController.position.pixels >= widget.scrollHelper.scrollController.position.maxScrollExtent - 200) {
      final cubit = ClientCubit.get(context);

      // Prevent loading if already loading
      if (context.read<ClientCubit>().state is GetClientsLoading) return;

      if ( cubit.searchController.text.isNotEmpty) {
        // Load more search results if your API supports it
        cubit.searchClientsRemote( cubit.searchController.text, isLoadMore: true);
      } else {
        // Load more normal results
        cubit.getClients(isLoadMore: true);
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClientCubit, ClientState>(
      builder: (context, state) {
        final cubit = ClientCubit.get(context);
        final bool isSearching = cubit.searchController.text.isNotEmpty;
        final displayList = isSearching ? cubit.searchResults : cubit.clients;

        // Show full screen loader only on first fetch
        final bool isInitialLoading = state is GetClientsLoading && !state.isLoadingMore;
        // Show small loader at bottom when loading more
        final bool isLoadingMore = state is GetClientsLoading && state.isLoadingMore;

        return Column(
          children: [
            Expanded(
              child: isInitialLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      controller: widget.scrollHelper.scrollController,
                      itemCount: displayList?.length ?? 0,
                      itemBuilder: (context, index) => ClientWidget(data: displayList![index]),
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
          ],
        );
      },
    );
  }
}
// class _MobileClientWidgetState extends State<MobileClientWidget> {
//   final TextEditingController _searchController = TextEditingController();
//   Timer? _debounce;
//
//   @override
//   void dispose() {
//     _debounce?.cancel();
//     _searchController.dispose();
//     super.dispose();
//   }
//
//   void _onSearchChanged(String query) {
//     final cubit = ClientCubit.get(context);
//
//     // أوقف أي مؤقت سابق (لتفادي كثرة الاستدعاءات)
//     _debounce?.cancel();
//
//     // تأخير التنفيذ ثانية واحدة (debounce)
//     _debounce = Timer(const Duration(milliseconds: 400), () {
//       if (query.isNotEmpty) {
//         cubit.searchClientsRemote(query);
//       } else {
//         cubit.clearSearch();
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final cubit = ClientCubit.get(context);
//
//     return BlocConsumer<ClientCubit, ClientState>(
//       listener: (context, state) {},
//       builder: (context, state) {
//         final bool isSearching = _searchController.text.isNotEmpty;
//         final List<ClientPagedResult> displayList =
//         isSearching ? (cubit.searchResults ?? []) : (cubit.clients ?? []);
//
//         final bool isLoading = state is GetClientsLoading &&
//             (state.isLoadingMore ||
//                 isSearching
//                 // ||
//                 // cubit.isLoadingMore
//             );
//
//         return Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8.0),
//               child: CustomFormField(
//                 controller: _searchController,
//                 hint: AppLocalizations.of(context)!
//                     .translate(keyString.search),
//                 validator: (value) => null,
//                 onChanged: _onSearchChanged,
//                 prefix: const Icon(Icons.search),
//               ),
//             ),
//             Expanded(
//               child: isLoading
//                   ? const Center(
//                 child: Padding(
//                   padding: EdgeInsets.all(8.0),
//                   child: CircularProgressIndicator(),
//                 ),
//               )
//                   : displayList.isEmpty
//                   ? Center(
//                 child: Text(
//                   AppLocalizations.of(context)!
//                       .translate(keyString.no_results),
//                 ),
//               )
//                   : ListView.builder(
//                 controller: widget.scrollController,
//                 itemCount: displayList.length,
//                 itemBuilder: (context, index) {
//                   final clientData = displayList[index];
//                   return ClientWidget(data: clientData);
//                 },
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
