import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/const/styles.dart';
import '../../../../core/local_service/key_string.dart';
import '../../../../core/local_service/local_service.dart';
import '../cubit/work_flow_setup_cubit.dart';
import '../models/workflow_setup_model.dart';
import 'step_user_search_widget.dart';

class StepWidget extends StatelessWidget {
  final int index;
  final WorkFlowStep step;
  final List<WorkFlowStep> allSteps;

  const StepWidget({
    Key? key,
    required this.index,
    required this.step,
    required this.allSteps,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var cubit = WorkFlowSetupCubit.get(context);

    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // --- رأس الخطوة (Header) ---
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: AppColors.mainColor.withOpacity(0.05),
              borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => cubit.removeStep(index),
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                  tooltip: '${AppLocalizations.of(context)!.translate(keyString.delete_step)}',
                ),
                Row(
                  children: [
                    Text(
                      '${AppLocalizations.of(context)!.translate(keyString.step)} ${index + 1}',
                      style: AppStyles.bold16(context).copyWith(color: AppColors.mainColor),
                    ),
                    SizedBox(width: 10.w),
                    CircleAvatar(
                      radius: 12.r,
                      backgroundColor: AppColors.mainColor,
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(color: Colors.white, fontSize: 12.sp),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // --- الحقول الأساسية ---
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: _buildInputField(
                              context,
                              label: '${AppLocalizations.of(context)!.translate(keyString.assigned_user)}',
                              child: StepUserSearchWidget(
                                stepIndex: index,
                                step: step,
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: _buildInputField(
                              context,
                              label: '${AppLocalizations.of(context)!.translate(keyString.sort)} *',
                              child: TextFormField(
                                                                            initialValue: step.order.toString(),
                                                                            keyboardType: TextInputType.number,
                                                                            textAlign: TextAlign.center,
                                                                            onChanged: (value) {
                                                                              step.order = int.tryParse(value) ?? index + 1;
                                                                              cubit.updateStep(index, step);
                                                                            },
                                                                            decoration: _inputDecoration(),
                                                                          ),
                                                ),
                                              ),
                        ],
                      ),
                    SizedBox(height: 12.w),
                    _buildInputField(
                      context,
                      label: '${AppLocalizations.of(context)!.translate(keyString.step_name)} *',
                      child: TextFormField(
                        initialValue: step.name,
                        textAlign: TextAlign.right,
                        onChanged: (value) {
                          step.name = value;
                          cubit.updateStep(index, step);
                        },
                        decoration: _inputDecoration(hint: 'مثال: مراجعة المدير'),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                // --- قسم الانتقالات (Transitions) ---
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Row(
                        children: [
                          Text('${AppLocalizations.of(context)!.translate(keyString.transitions)}', style: AppStyles.bold14(context).copyWith(color: Colors.grey.shade700)),
                          SizedBox(width: 5.w),
                          Icon(Icons.alt_route, size: 18.sp, color: Colors.grey),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10.h),

                if (step.transitions != null)
                  ...step.transitions!.asMap().entries.map((entry) {
                    int transitionIndex = entry.key;
                    WorkFlowTransition transition = entry.value;
                    return _buildTransitionRow(context, cubit, transition, transitionIndex);
                  }).toList(),

                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => cubit.addTransition(index),
                    icon: const Icon(Icons.add_circle_outline, size: 20),
                    label:  Text('${AppLocalizations.of(context)!.translate(keyString.add_task)}'),
                    style: TextButton.styleFrom(foregroundColor: AppColors.mainColor),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ودجت لبناء الحقل مع العنوان
  Widget _buildInputField(BuildContext context, {required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(label, style: AppStyles.bold14(context).copyWith(color: Colors.grey.shade600)),
        SizedBox(height: 6.h),
        child,
      ],
    );
  }

  // ودجت لبناء سطر الانتقال بشكل منظم
  Widget _buildTransitionRow(BuildContext context, WorkFlowSetupCubit cubit, WorkFlowTransition transition, int transitionIndex) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => cubit.removeTransition(index, transitionIndex),
            icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent, size: 20),
          ),
          Expanded(
            child: DropdownButtonFormField<String>(
              value: cubit.statuses.contains(transition.finalStatus) ? transition.finalStatus : null,
              isExpanded: true,
              hint:  Text('${AppLocalizations.of(context)!.translate(keyString.final_status)}', style: TextStyle(fontSize: 12)),
              items: cubit.statuses.toSet().map((status) => DropdownMenuItem(
                value: status,
                child: Text(status, textAlign: TextAlign.right, style: const TextStyle(fontSize: 12)),
              )).toList(),
              onChanged: (value) {
                transition.finalStatus = value;
                cubit.updateStep(index, step);
              },
              decoration: _inputDecoration(),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: TextFormField(
              key: ValueKey('${AppLocalizations.of(context)!.translate(keyString.next_step)}-${transitionIndex}-${transition.nextStepId}'),
              initialValue: transition.nextStepId?.toString() ?? '',
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
              onChanged: (value) {
                transition.nextStepId = num.tryParse(value);
                cubit.updateStep(index, step);
              },
              decoration: _inputDecoration(hint: '${AppLocalizations.of(context)!.translate(keyString.step)}').copyWith(
                prefixIcon: SizedBox(
                  width: 24.w,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          transition.nextStepId = (transition.nextStepId ?? 0) + 1;
                          cubit.updateStep(index, step);
                        },
                        child: Icon(Icons.arrow_drop_up, size: 18.sp),
                      ),
                      GestureDetector(
                        onTap: () {
                          if ((transition.nextStepId ?? 0) > 0) {
                            transition.nextStepId = (transition.nextStepId ?? 0) - 1;
                            cubit.updateStep(index, step);
                          }
                        },
                        child: Icon(Icons.arrow_drop_down, size: 18.sp),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: TextFormField(
              initialValue: transition.actionName,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 12),
              onChanged: (value) {
                transition.actionName = value;
                cubit.updateStep(index, step);
              },
              decoration: _inputDecoration(hint: 'اسم الإجراء'),
            ),
          ),
        ],
      ),
    );
  }

  // ستايل موحد للحقول
  InputDecoration _inputDecoration({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(fontSize: 12.sp, color: Colors.grey),
      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      isDense: true,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: AppColors.mainColor, width: 1),
      ),
    );
  }
}