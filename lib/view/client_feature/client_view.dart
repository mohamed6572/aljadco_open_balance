import 'dart:async';
import 'dart:io';

import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/client_located_in_map.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/desktop/desktop_client_widget.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/desktop/widgets/update_client_desktop.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/mobile/mobile_client_widget.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/mobile/update_client.dart';
import 'package:aljadco_open_balance/view/client_feature/widgets/tablet/tablet_client_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../../core/local_service/key_string.dart';
import '../../../../core/local_service/local_service.dart';
import '../../core/widgets/custom_form_field.dart';
import 'cubit/client_cubit.dart';

class ClientView extends StatefulWidget {
  const ClientView({Key? key}) : super(key: key);

  @override
  State<ClientView> createState() => _ClientViewState();
}

class _ClientViewState extends State<ClientView> {
  late InfiniteScrollHelper _scrollHelper;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var cubit = ClientCubit.get(context);
    cubit.getClientInit();

    if (cubit.clientResponceModel?.obj?.pagedResult?.length == 0 ||
        cubit.clientResponceModel == null) {
      cubit.getClients(
        // pageNumber: 1,
        // pageSize: 50,
        // isLoadingMore: false,
      );
    }
    _scrollHelper = InfiniteScrollHelper(
      onLoadMore: () async {
        if (cubit.searchController.text.isNotEmpty) {
          await cubit.searchClientsRemote(cubit.searchController.text, isLoadMore: true);
        } else {
          await cubit.getClients(isLoadMore: true);
        }
      },
    );
  }

  @override
  void dispose() {
    _scrollHelper.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ClientCubit, ClientState>(
      listener: (context, state) {
        if (state is GetClientsError) {
          Utils.snackBarFailed(context, message: state.error);
        }
        if(state is GetClientByIdError){
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(
              context,message:  state.error);
        }
        if(state is GetClientByIdLoading){
          Utils.showLoadingScreen(context);
        }

        if(state is GetClientByIdSuccess){
          Utils.hideLoadingScreen(context);
          if(Platform.isWindows)
            Utils.navigateTo(
                context,
                UpdateClientDesktopScreen(

                ));
          if(!Platform.isWindows)
          Utils.navigateTo(
              context,
              UpdateClientScreen(

              ));
        }
        if(state is GetClientInitLoading){
          Utils.showLoadingScreen(context);
        }
        if(state is GetClientInitSuccess){
          Utils.hideLoadingScreen(context);
        }
        if(state is GetClientInitError){
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(
              context,message:  state.error);
        }

      },
      builder: (context, state) {
        var cubit = ClientCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(
              title:
                  '${AppLocalizations.of(context)!.translate(keyString.clients)}',
              context: context,
              actions: MediaQuery.of(context).size.width > 1100
                  ? [
                      IconButton(
                        onPressed: () {
                          cubit.changeView('table');
                        },
                        icon: Icon(
                          Icons.table_chart,
                          color: cubit.isTable == true && cubit.isGride == false
                              ? AppColors.mainColor
                              : AppColors.white,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          cubit.changeView('gride');
                        },
                        icon: Icon(
                          Icons.grid_view,
                          color: cubit.isTable == false && cubit.isGride == true
                              ? AppColors.mainColor
                              : AppColors.white,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          print(BrId);
                          cubit.currentPage = 1; // Reset to first page
                          cubit.getClients(
                            // pageNumber: cubit.currentPage,
                            // pageSize: 50,
                            // isLoadingMore: false,
                          );
                        },
                        icon: Icon(
                          Icons.refresh,
                          color: AppColors.mainColor,
                        ),
                      ),
                // IconButton(
                //   onPressed: () {
                //     Utils.navigateTo(context, ClientLocatedInMap());
                //   },
                //   icon: Icon(
                //     Icons.map,
                //     color: AppColors.mainColor,
                //   ),
                // ),
                    ]
                  : [
                      IconButton(
                        onPressed: () {
                          print(BrId);
                          cubit.currentPage = 1; // Reset to first page
                          cubit.getClients(
                            // pageNumber: cubit.currentPage,
                            // pageSize: 50,
                            // isLoadingMore: false,
                          );
                        },
                        icon: Icon(
                          Icons.refresh,
                          color: AppColors.mainColor,
                        ),
                      ),
                IconButton(
                        onPressed: () {
                          Utils.navigateTo(context, ClientLocatedInMap());
                        },
                        icon: Icon(
                          Icons.map,
                          color: AppColors.mainColor,
                        ),
                      ),
                    ]),
          body: Column(
            children: [

              CustomFormField(
                controller:  cubit.searchController,
                onChanged: cubit.onSearchChanged,
                prefix: const Icon(Icons.search),
                hint: AppLocalizations.of(context)!.translate(keyString.search), validator: (String? p1) {  },
                // ... other props
              ),
              Expanded(
                child: BlocBuilder<ClientCubit, ClientState>(
                  buildWhen: (prev, curr) =>
                      curr is GetClientsSuccess ||
                      curr is GetClientsLoading ||
                      curr is GetClientsError,
                  builder: (context, state) {
                    if (state is GetClientsLoading &&
                        !(state.isLoadingMore ?? false)) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (cubit.clients?.isEmpty ?? true) {
                      return Center(
                        child: Text(
                            '${AppLocalizations.of(context)!.translate(keyString.no_results)}'),
                      );
                    }

                    return AdaptiveLayout(
                      mobileLayout: (context) =>
                          MobileClientWidget(scrollHelper: _scrollHelper),
                      tabletLayout: (context) =>
                          TabletClientWidget(scrollHelper: _scrollHelper),
                      desktopLayout: (context) =>
                          DesktopClientWidget(scrollHelper: _scrollHelper),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
