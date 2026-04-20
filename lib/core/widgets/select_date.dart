import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

class SelectDateWidget extends StatefulWidget {
  final String labelText;
  final DateTime? initialDate;
  final DateTime? lastDate;
  final ValueChanged<DateTime?> onDateSelected;

  const SelectDateWidget({
    super.key,
    required this.labelText,
    this.initialDate,
    this.lastDate,
    required this.onDateSelected,
  });

  @override
  _SelectDateWidgetState createState() => _SelectDateWidgetState();
}

class _SelectDateWidgetState extends State<SelectDateWidget> {
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate:widget.lastDate?? DateTime.now().add(Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;

      });
      widget.onDateSelected(picked);
    }
  }
  FocusNode focusNode=FocusNode();
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      decoration: InputDecoration(labelText: widget.labelText,
          suffixIcon:_selectedDate==null?null: IconButton(onPressed: (){

        _selectedDate=null;
        focusNode.unfocus();
        widget.onDateSelected(null);
        setState(() {

        });
      }, icon: Icon(Icons.close,color:AppColors.error,))),
      readOnly: true,
      onTap: () => _selectDate(context),
      controller: TextEditingController(
        text: _selectedDate != null
            ? intl.DateFormat('yyyy-MM-dd').format(_selectedDate!)
            : '',
      ),
      
      validator: (value) =>
      value == null || value.isEmpty ? 'من فصلك ادخل التاريخ' : null,
      
    );
  }
}