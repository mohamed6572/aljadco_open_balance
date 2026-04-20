import 'dart:ui';

import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef MyValidator = String? Function(String?);

class CustomFormField extends StatelessWidget {
  String? label;
  TextStyle? labelStyle;
  String hint;
  bool isPassword;
  TextInputType keyboardType;
  MyValidator validator;
  TextEditingController? controller;
  Widget suffix;
  Widget? prefix;
  int lines;
  double vpadding;
  //TextDirection? textDirection;
  void Function(String)? onChanged;
  void Function(String)? onFieldSubmitted;
  CustomFormField(
      {this.label,
      required this.hint,
      required this.validator,
    //  this.textDirection,
      this.controller,
      this.onFieldSubmitted,
      this.onChanged,
      this.isPassword = false,
      this.keyboardType = TextInputType.text,
      this.suffix = const SizedBox(),
      this.prefix = null,
      this.labelStyle ,
      this.vpadding = 10,
      this.lines = 1});

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.read<LocaleCubit>().state;
    final textDirection = currentLocale.languageCode == 'en' ? TextDirection.ltr : TextDirection.rtl;
    final alignment = currentLocale.languageCode == 'en' ? CrossAxisAlignment.start : CrossAxisAlignment.start;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: vpadding),
      child: Column(
        crossAxisAlignment:alignment,
        children: [
          if (label?.isNotEmpty ?? false)
            Text(
              label ?? '',
              style: labelStyle !=null ? labelStyle: TextStyle(
                color: Colors.black,

              ),
            ),
          SizedBox(
            height: 5,
          ),
          Directionality(
            textDirection: textDirection,
            child: TextFormField(
              enabled: controller == null ? false : true,
              maxLines: lines,
              minLines: lines,
              controller: controller,
              validator: validator,
              keyboardType: keyboardType,
              obscureText: isPassword,
              onChanged: onChanged,
              onFieldSubmitted: onFieldSubmitted,
              decoration: InputDecoration(
                hintText: hint,
                suffixIcon: suffix,
                prefixIcon: prefix,





              ),
              textDirection: textDirection,
            ),
          ),
        ],
      ),
    );
  }
}
class CustomSearchFormField extends StatelessWidget {
  String? label;
  String hint;
  bool isPassword;
  TextInputType keyboardType;
  MyValidator validator;
  TextEditingController? controller;
  Widget suffix;
  Widget? prefix;
  int lines;
  TextDirection? dirction;
  void Function(String)? onChanged;
  CustomSearchFormField(
      {this.label,
      required this.hint,
      required this.validator,
      this.controller,
      this.dirction,
      this.onChanged,
      this.isPassword = false,
      this.keyboardType = TextInputType.text,
      this.suffix = const SizedBox(),
      this.prefix = null,
      this.lines = 1});

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.read<LocaleCubit>().state;
    final textDirection = currentLocale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr;
    final alignment = currentLocale.languageCode == 'ar' ? CrossAxisAlignment.start : CrossAxisAlignment.end;

    return Padding(
      padding: EdgeInsets.only(top: 10),
      child: TextFormField(
        enabled: controller == null ? false : true,
        maxLines: lines,
        minLines: lines,
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        textDirection: textDirection,
        obscureText: isPassword,onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hint,
          suffixIcon: suffix,
          prefixIcon: prefix,
          hintTextDirection: textDirection,



        ),
      ),
    );
  }
}
