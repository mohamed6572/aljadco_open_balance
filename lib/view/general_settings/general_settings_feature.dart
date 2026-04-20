import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/home_feture/widgets/home_tab_widget.dart';

import '../../core/local_service/key_string.dart';
import '../../core/local_service/local_service.dart';
import '../../core/widgets/widget.dart';
import '../login_feture/cubit/login_cubit.dart';
import 'work_flow_setup_feature/work_flow_setup_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'work_flow_setup_feature/cubit/work_flow_setup_cubit.dart';
import 'work_flow_setup_feature/repository/workflow_setup_repository.dart';
import '../../core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/view/general_settings/my_tasks_feature/my_tasks_screen.dart';

class GeneralSettingsFeature extends StatelessWidget {
  GeneralSettingsFeature({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var  loginCubit = LoginCubit.get(context);
    var  tabsList = [


      if(isChildScreenAllowed(loginCubit.userRoles.obj?.screens,'generalSettings','workflowsetup'))

        IntrinsicHeight(
          child: HomeTabWidget(
            iconSize: 45,
            imageUrl: 'https://cdn-icons-png.flaticon.com/512/2845/2845930.png',
            text: '${AppLocalizations.of(context)!.translate(keyString.workflow_setup)}',
            onTap: () {
              Utils.navigateTo(
                context,
                BlocProvider(
                  create: (context) => WorkFlowSetupCubit(
                    WorkflowSetupRepository(dioService: DioService()),
                  ),
                  child: const WorkFlowSetupScreen(),
                ),
              );
            },
          ),
        ),
        IntrinsicHeight(
          child: HomeTabWidget(
            iconSize: 45,
            imageUrl: 'https://cdn-icons-png.flaticon.com/512/906/906334.png',
            text: 'مهامي',
            onTap: () {
              Utils.navigateTo(
                context,
                const MyTasksScreen(),
              );
            },
          ),
        ),


    ];
    return Scaffold(
      appBar: Utils.appBar(title: '${AppLocalizations.of(context)!.translate(keyString.general_settings)}', context: context),
      body: Padding(
          padding: EdgeInsets.all(20.0),
          child:

          CustomScrollView(
            slivers: [
              SliverGrid.count(
                crossAxisCount:
                crossAxisCount( context),
                crossAxisSpacing:10,
                mainAxisSpacing: 10,
                childAspectRatio: 2 / 1.85,
                children: tabsList,
              )
            ],
          )

      ),
    );
  }
}
