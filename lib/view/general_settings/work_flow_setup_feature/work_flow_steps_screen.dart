import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/utils.dart';
import '../../../../core/const/colors.dart';
import '../../../core/local_service/key_string.dart';
import '../../../core/local_service/local_service.dart';
import 'cubit/work_flow_setup_cubit.dart';
import 'models/workflow_setup_model.dart';
import 'widgets/step_widget.dart';

class WorkFlowStepsScreen extends StatefulWidget {
  final WorkFlowSetupObj workflow;
  const WorkFlowStepsScreen({Key? key, required this.workflow}) : super(key: key);

  @override
  State<WorkFlowStepsScreen> createState() => _WorkFlowStepsScreenState();
}

class _WorkFlowStepsScreenState extends State<WorkFlowStepsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Utils.appBar(
        title: ' ${widget.workflow.name}',
        context: context,

      ),
      body: BlocBuilder<WorkFlowSetupCubit, WorkFlowSetupState>(
        builder: (context, state) {
          var cubit = WorkFlowSetupCubit.get(context);

          if (cubit.currentSteps.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text('${AppLocalizations.of(context)!.translate(keyString.no_steps_defined)}.'),
                  SizedBox(height: 20.h),
                  ElevatedButton.icon(
                    onPressed: () => cubit.addStep(),
                    icon: const Icon(Icons.add),
                    label:  Text('${AppLocalizations.of(context)!.translate(keyString.add_step)}ً'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.mainColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      cubit.updateSteps(widget.workflow.id ?? 0);
                    },
                    icon: const Icon(Icons.save),
                    label:  Text('${AppLocalizations.of(context)!.translate(keyString.save)}'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.selectedColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [

                Expanded(
                  child: ListView.builder(
                    itemCount: cubit.currentSteps.length,
                    itemBuilder: (context, index) {
                      return StepWidget(
                        index: index,
                        step: cubit.currentSteps[index],
                        allSteps: cubit.currentSteps,
                      );
                    },
                  ),
                ),SizedBox(height: 10.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        cubit.updateSteps(widget.workflow.id ?? 0);
                      },
                      icon: const Icon(Icons.save),
                      label:  Text('${AppLocalizations.of(context)!.translate(keyString.save)}'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.selectedColor,
                        foregroundColor: Colors.white,
                      ),
                    ),

                    ElevatedButton.icon(
                      onPressed: () => cubit.addStep(),
                      icon: const Icon(Icons.add),
                      label:  Text('${AppLocalizations.of(context)!.translate(keyString.add_step)}'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainColor,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),

              ],
            ),
          );
        },
      ),
    );
  }
}
