import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:flutter/material.dart';

int crossAxisCount(BuildContext context) {
  double screenWidth = MediaQuery.of(context).size.width;

  const double smallScreenWidth = 550.0;
  const double mediumScreenWidth = 1200.0;
  const double MAXScreenWidth = 1400.0;
  if (screenWidth < smallScreenWidth) {
    return 2;
  } else if (screenWidth < mediumScreenWidth) {
    return 3;
  }else if (screenWidth < MAXScreenWidth) {
    return 6;
  } else {
    return 8;
  }
}
Widget paymentItem({
  required BuildContext context,
  required String title,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.selectedColor
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ),
      ),
    ),
  );
}
Widget ListItemText(
    {required String text, required context, style, color, flex}) {
  return Expanded(
    flex: flex ?? 1,
    child: Text('$text',
        textAlign: TextAlign.center,
        style: style ??
            AppStyles.bold20(context)
                .copyWith(color:color?? AppColors.mainColor)),
  );
}
Widget headerListWidget ({required List<String> headerList, required context}){
  return Container(
    margin: EdgeInsets.all(8.0),
    padding: EdgeInsets.all(16.0),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(5.0),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5),
          spreadRadius: 1,
          blurRadius: 2,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Row(

      children: headerList
          .map((e) => ListItemText(

        text: e,
        context: context,
        style: AppStyles.bold20(context)
            .copyWith(color: AppColors.black),
      ))
          .toList(),
    ),
  );
}

