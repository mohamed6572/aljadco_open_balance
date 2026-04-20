
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/utils.dart';
import '../../../../core/widgets/widget.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/const/styles.dart';
import 'cubit/work_flow_setup_cubit.dart';
import 'widgets/work_flow_dialog.dart';
import 'work_flow_steps_screen.dart';

class WorkFlowSetupScreen extends StatefulWidget {
  const WorkFlowSetupScreen({Key? key}) : super(key: key);

  @override
  State<WorkFlowSetupScreen> createState() => _WorkFlowSetupScreenState();
}

class _WorkFlowSetupScreenState extends State<WorkFlowSetupScreen> {
  @override
  void initState() {
    super.initState();
    WorkFlowSetupCubit.get(context).getWorkflows();
  }

  @override
  Widget build(BuildContext context) {
    Widget _buildActionButton({required IconData icon, required Color color, required VoidCallback onTap}) {
      return IconButton(
        constraints: const BoxConstraints(),
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        onPressed: onTap,
        icon: Icon(icon, color: color, size: 22.sp),
      );
    }

    return Scaffold(
      appBar: Utils.appBar(
        title: '${AppLocalizations.of(context)!.translate(keyString.workflow_setup)}',
        context: context,

      ),
      floatingActionButton:  ElevatedButton.icon(
         style: ElevatedButton.styleFrom(
           backgroundColor: AppColors.selectedColor,
           foregroundColor: Colors.white,

           padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
         ),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => BlocProvider.value(
              value: WorkFlowSetupCubit.get(context),
              child:  WorkFlowDialog(),
            ),
          );
        },
        icon:  Icon(Icons.add, color: Colors.white), label: Text(AppLocalizations.of(context)!.translate(keyString.add)),
      ),
      body: BlocConsumer<WorkFlowSetupCubit, WorkFlowSetupState>(
        listener: (context, state) {
          if (state is WorkFlowSetupActionSuccess) {
            Utils.snackBarSuccess(context, message: state.message);
          } else if (state is WorkFlowSetupActionError) {
            Utils.snackBarFailed(context, message: state.message);
          }
        },
        builder: (context, state) {
          var cubit = WorkFlowSetupCubit.get(context);

          if (state is WorkFlowSetupLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (cubit.workflows.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.work_outline, size: 100.sp, color: Colors.grey),
                  SizedBox(height: 20.h),
                  Text('${AppLocalizations.of(context)!.translate(keyString.no_results)}ً', style: AppStyles.bold20(context)),
                  SizedBox(height: 20.h),
                  ElevatedButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => BlocProvider.value(
                          value: cubit,
                          child: const WorkFlowDialog(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label:  Text('${AppLocalizations.of(context)!.translate(keyString.add)}ً'),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                headerListWidget(
                  context: context,
                  headerList: ['${AppLocalizations.of(context)!.translate(keyString.name)}ً', '${AppLocalizations.of(context)!.translate(keyString.transitions)}ً'],
                ),
                Expanded(
                    child: // استبدل الـ ListView.builder في WorkFlowSetupScreen بهذا التصميم
                    ListView.builder(
                      itemCount: cubit.workflows.length,
                      itemBuilder: (context, index) {
                        var workflow = cubit.workflows[index];
                        return Container(
                          margin: EdgeInsets.only(bottom: 16.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16.r),
                            child: IntrinsicHeight(
                              child: Row(
                                children: [
                                  // شريط جانبي ملون يعطي لمسة جمالية
                                  Container(
                                    width: 6.w,
                                    color: AppColors.mainColor,
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(16.w),
                                      child: Row(
                                        children: [
                                          // أيقونة تعبر عن نوع الكيان
                                          CircleAvatar(
                                            backgroundColor: AppColors.mainColor.withOpacity(0.1),
                                            child: Icon(Icons.account_tree_outlined, color: AppColors.mainColor),
                                          ),
                                          SizedBox(width: 15.w),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  workflow.name ?? '',
                                                  style: AppStyles.bold16(context).copyWith(color: Colors.black87),
                                                ),
                                                Text(
                                                  workflow.entityType ?? 'نوع غير محدد',
                                                  style: AppStyles.bold14(context).copyWith(color: Colors.grey),
                                                ),
                                              ],
                                            ),
                                          ),
                                          // أزرار العمليات بشكل مودرن
                                          Row(
                                            children: [
                                              _buildActionButton(
                                                icon: Icons.settings_outlined,
                                                color: Colors.blue,
                                                onTap: () {
                                                  cubit.getTemplateById(workflow.id ?? 0);
                                                  Utils.navigateToWithCubit(
                                                    context: context,
                                                    cubit: cubit,
                                                    widget: WorkFlowStepsScreen(workflow: workflow),
                                                  );
                                                },
                                              ),
                                              _buildActionButton(
                                                icon: Icons.edit_outlined,
                                                color: Colors.orange,
                                                onTap: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (_) => BlocProvider.value(
                                                      value: cubit,
                                                      child: WorkFlowDialog(workflow: workflow),
                                                    ),
                                                  );
                                                },
                                              ),
                                              _buildActionButton(
                                                icon: Icons.delete_outline,
                                                color: Colors.red,
                                                onTap: () => cubit.deleteWorkflow(workflow.id ?? 0),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    )

                ),
              ],
            ),
          );
        },
      ),
    );
  }
}