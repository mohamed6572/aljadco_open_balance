import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/client_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../cubit/client_cubit.dart';

class ClientGride extends StatelessWidget {
  ClientGride({required this.scrollHelper});

  InfiniteScrollHelper scrollHelper;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ClientCubit, ClientState>(
      builder: (context, state) {
        var cubit = ClientCubit.get(context);
        final bool isSearching = cubit.searchController.text.isNotEmpty;
        final displayList = isSearching ? (cubit.searchResults ?? []) : (cubit.clients ?? []);
        
        final bool isLoadingMore = state is GetClientsLoading && state.isLoadingMore;

        return Column(
          children: [
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: MediaQuery.of(context).size.width > 1400 ? 5 : 4,
                  childAspectRatio: aspectRatio(context),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                controller: scrollHelper.scrollController,
                itemCount: displayList.length,
                itemBuilder: (context, index) {
                  return ClientWidget(data: displayList[index]);
                },
              ),
            ),
            if (isLoadingMore)
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(),
              ),
          ],
        );
      },
      listener: (context, state) {},
    );
  }

  double aspectRatio(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    const double smallScreenWidth = 1400.0;
    const double mediumScreenWidth = 1600.0;

    if (screenWidth < smallScreenWidth) {
      return 1.6;
    } else if (screenWidth < mediumScreenWidth) {
      return 1.3;
    } else {
      return 1.5;
    }
  }
}
