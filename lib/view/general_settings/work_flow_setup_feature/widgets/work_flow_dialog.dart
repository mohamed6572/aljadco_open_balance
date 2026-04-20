import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/const/styles.dart';
import '../../../../core/local_service/key_string.dart';
import '../../../../core/local_service/local_service.dart';
import '../cubit/work_flow_setup_cubit.dart';
import '../models/workflow_setup_model.dart';

class WorkFlowDialog extends StatefulWidget {
  final WorkFlowSetupObj? workflow;
  const WorkFlowDialog({Key? key, this.workflow}) : super(key: key);

  @override
  State<WorkFlowDialog> createState() => _WorkFlowDialogState();
}

class _WorkFlowDialogState extends State<WorkFlowDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  String? _selectedEntityType;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.workflow?.name);
    _selectedEntityType = widget.workflow?.entityType;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = WorkFlowSetupCubit.get(context);

    return AlertDialog(
      backgroundColor: AppColors.white,
      title: Text(
        widget.workflow == null ? '${AppLocalizations.of(context)!.translate(keyString.add)}' : '${AppLocalizations.of(context)!.translate(keyString.edit)}',
        textAlign: TextAlign.right,
        style: AppStyles.bold20(context).copyWith(color: AppColors.mainColor),
      ),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('${AppLocalizations.of(context)!.translate(keyString.name)} *', style: AppStyles.bold16(context)),
            TextFormField(
              controller: _nameController,
              textAlign: TextAlign.right,
              decoration:  InputDecoration(
                hintText: '${AppLocalizations.of(context)!.translate(keyString.workflow_name)}',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '${AppLocalizations.of(context)!.translate(keyString.name)}';
                }
                return null;
              },
            ),
            SizedBox(height: 15.h),
            Text('${AppLocalizations.of(context)!.translate(keyString.entity_type)} *', style: AppStyles.bold16(context)),
            DropdownButtonFormField<String>(
              value: cubit.entityTypes.any((e) => e['key'] == _selectedEntityType) ? _selectedEntityType : null,
              isExpanded: true,
              items: cubit.entityTypes.map((entity) {
                return DropdownMenuItem<String>(
                  value: entity['key'],
                  child: Text(entity['label']!, textAlign: TextAlign.right),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedEntityType = value;
                });
              },hint:  Text('${AppLocalizations.of(context)!.translate(keyString.enter_entity_type)}'),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null) {
                  return '${AppLocalizations.of(context)!.translate(keyString.please_enter_entity_type)}';
                }
                return null;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child:  Text('${AppLocalizations.of(context)!.translate(keyString.cancel)}', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              var newWorkflow = WorkFlowSetupObj(
                id: widget.workflow?.id,
                name: _nameController.text,
                entityType: _selectedEntityType,
                isActive: widget.workflow?.isActive ?? true,
                steps: widget.workflow?.steps,
              );

              if (widget.workflow == null) {
                cubit.addWorkflow(newWorkflow);
              } else {
                cubit.updateWorkflow(newWorkflow);
              }
              Navigator.pop(context);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.mainColor,
          ),
          child: Text(widget.workflow == null ? '${AppLocalizations.of(context)!.translate(keyString.save)}' : '${AppLocalizations.of(context)!.translate(keyString.edit)}', style: const TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
