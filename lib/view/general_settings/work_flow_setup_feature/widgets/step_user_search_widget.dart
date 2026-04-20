import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/const/styles.dart';
import '../cubit/work_flow_setup_cubit.dart';
import '../models/workflow_setup_model.dart';
import '../models/employee_model.dart';

class StepUserSearchWidget extends StatefulWidget {
  final int stepIndex;
  final WorkFlowStep step;

  const StepUserSearchWidget({
    Key? key,
    required this.stepIndex,
    required this.step,
  }) : super(key: key);

  @override
  State<StepUserSearchWidget> createState() => _StepUserSearchWidgetState();
}

class _StepUserSearchWidgetState extends State<StepUserSearchWidget> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _removeOverlay();
    _searchController.dispose();
    super.dispose();
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _toggleDropdown(BuildContext context) {
    if (_overlayEntry == null) {
      _overlayEntry = _createOverlayEntry();
      Overlay.of(context).insert(_overlayEntry!);
    } else {
      _removeOverlay();
    }
  }

  OverlayEntry _createOverlayEntry() {
    RenderBox renderBox = context.findRenderObject() as RenderBox;
    var size = renderBox.size;
    var cubit = WorkFlowSetupCubit.get(context);

    return OverlayEntry(
      builder: (_) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, size.height + 5.h),
          child: Material(
            elevation: 8.0,
            borderRadius: BorderRadius.circular(10.r),
            color: Colors.white,
            child: BlocProvider.value(
              value: cubit,
              child: BlocBuilder<WorkFlowSetupCubit, WorkFlowSetupState>(
                buildWhen: (previous, current) =>
                    current is WorkFlowSearchUsersLoading ||
                    current is WorkFlowSearchUsersSuccess ||
                    current is WorkFlowSearchUsersError,
                builder: (context, state) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.w),
                        child: TextFormField(
                          controller: _searchController,
                          textAlign: TextAlign.right,
                          autofocus: true,
                          decoration: InputDecoration(
                            hintText: 'بحث عن موظف...',
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.r)),
                            contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
                          ),
                          onChanged: (value) {
                            cubit.searchEmployees(value);
                          },
                        ),
                      ),
                      if (state is WorkFlowSearchUsersLoading)
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircularProgressIndicator(),
                        ),
                      Container(
                        constraints: BoxConstraints(maxHeight: 250.h),
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: cubit.searchedUsers.length,
                          itemBuilder: (context, index) {
                            final EmployeeObj user = cubit.searchedUsers[index];
                            return ListTile(
                              title: Text(
                                user.nameAr ?? user.nameEn ?? '',
                                textAlign: TextAlign.right,
                              ),
                              onTap: () {
                                setState(() {
                                  widget.step.userId = user.id;
                                  widget.step.userName = user.nameAr ?? user.nameEn;
                                });
                                cubit.updateStep(widget.stepIndex, widget.step);
                                _removeOverlay();
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: () => _toggleDropdown(context),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(5.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.arrow_drop_down),
              Text(
                widget.step.userName ?? 'اختر موظف',
                style: AppStyles.bold14(context).copyWith(
                  color: widget.step.userName == null ? Colors.grey : Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
