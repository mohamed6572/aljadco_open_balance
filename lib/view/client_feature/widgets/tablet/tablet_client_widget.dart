import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/client_cubit.dart';
import '../../models/client_responce_model.dart';
import '../client_widget.dart';

class TabletClientWidget extends StatefulWidget {
  final InfiniteScrollHelper scrollHelper;

  const TabletClientWidget({
    Key? key,
    required this.scrollHelper,
  }) : super(key: key);

  @override
  State<TabletClientWidget> createState() => _TabletClientWidgetState();
}
class _TabletClientWidgetState extends State<TabletClientWidget> {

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

