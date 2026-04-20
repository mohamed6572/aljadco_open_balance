
import 'dart:convert';
import 'dart:io';

import 'package:aljadco_open_balance/core/network/local/casheHelper.dart';
import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/models/login_model_2.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:screen_recorder/screen_recorder.dart';
import 'package:screenshot/screenshot.dart';

import '../../models/roles_model.dart';
import '../../view/sales_feture/widgets/invoice_sales/models/invoice_init_model.dart';
//import 'package:share_plus/share_plus.dart';

final GlobalKey<NavigatorState> navigatorKey =
GlobalKey<NavigatorState>();

abstract class Utils {
static String base_url = '';
static String versionApp = 'V1.2.3';
static String code = '';
// User preference persisted in cache (allowToUpdateBox).
static bool allowToUpdate = true;
// Server flag mapped from MustUpdateVersion.
static bool ifGoogleOrIOSRelease = false;
// Fallback APK URL used when API does not provide a downloadable link.
static const String directApkUrl = 'https://www.mediafire.com/file/o18rczwcbrbrtn5/app-release.apk/file';
static OverlayEntry? _overlayEntry;

/// Load allowToUpdate preference from cache
static Future<void> loadAllowToUpdateFromCache() async {
  try {
    final cachedData = await AuthLocalDataSource.getUser(boxName: 'allowToUpdateBox');
    if (cachedData != null && cachedData.containsKey('allowToUpdate')) {
      allowToUpdate = cachedData['allowToUpdate'] as bool? ?? true;
      debugPrint('✅ [Utils] Loaded allowToUpdate from cache: $allowToUpdate');
    } else {
      allowToUpdate = true; // Default value
      debugPrint('ℹ️ [Utils] No cached allowToUpdate found, using default: true');
    }
  } catch (e) {
    debugPrint('❌ [Utils] Error loading allowToUpdate from cache: $e');
    allowToUpdate = true; // Default value on error
  }
}

/// Save allowToUpdate preference to cache
static Future<void> saveAllowToUpdateToCache(bool value) async {
  try {
    allowToUpdate = value;
    await AuthLocalDataSource.saveUser(
      data: {"allowToUpdate": allowToUpdate},
      boxName: 'allowToUpdateBox',
    );
    debugPrint('✅ [Utils] Saved allowToUpdate to cache: $allowToUpdate');
  } catch (e) {
    debugPrint('❌ [Utils] Error saving allowToUpdate to cache: $e');
  }
}

static void showOverlay({
  required String message,
  required Color color,
})
{
  final navigator = navigatorKey.currentState;
  if (navigator == null) return;

  final overlay = navigator.overlay;
  if (overlay == null) return;

  _overlayEntry?.remove();

  _overlayEntry = OverlayEntry(
    builder: (_) => Positioned(
    //  top: 50,
      left: 16,
      right: 16,
      bottom: 50,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 16,
          ),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
              )
            ],
          ),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ),
  );

  overlay.insert(_overlayEntry!);

  Future.delayed(const Duration(milliseconds: 2200), () {
    _overlayEntry?.remove();
    _overlayEntry = null;
  });
}

/// ✅ Success
static void snackBarSuccess(BuildContext context, {required String message}) {
  showOverlay(
    message: message,
    color: AppColors.green,
  );
}

/// ❌ Error
static void snackBarFailed(BuildContext context, {required String message}) {
  showOverlay(
    message: message,
    color: AppColors.error,
  );
}
  // static void snackBarSuccess(BuildContext context, {required String message}) {
  //   // Close any existing SnackBars
  //   ScaffoldMessenger.of(context).hideCurrentSnackBar();
  //
  //   // Show the new SnackBar
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text(message),
  //       backgroundColor: AppColors.green,
  //       behavior: SnackBarBehavior.floating,
  //       margin: EdgeInsets.all(10.0),
  //       duration: Duration(milliseconds: 2200),
  //     ),
  //   );
  // }

  // static snackBarFailed(BuildContext context, {required String message}) {
  //   ScaffoldMessenger.of(context).hideCurrentSnackBar();
  //
  //   // Show the new SnackBar
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text(message),
  //       backgroundColor: AppColors.error,
  //       behavior: SnackBarBehavior.floating,
  //       margin: EdgeInsets.all(10.0),
  //       duration: Duration(milliseconds: 2200),
  //     ),
  //   );
  // }

  static bool _isDialogShowing = false;
  static OverlayEntry? _loadingOverlayEntry;

  static void showLoadingScreen(BuildContext context) {
    if (!_isDialogShowing) {
      _isDialogShowing = true;
      final overlay = navigatorKey.currentState?.overlay ?? Overlay.of(context, rootOverlay: true);
      if (overlay == null) {
        _isDialogShowing = false;
        return;
      }

      _loadingOverlayEntry = OverlayEntry(
        builder: (_) => Material(
          color: Colors.black26,
          child: Center(
            child: CircularProgressIndicator(
              color: AppColors.mainColor,
            ),
          ),
        ),
      );

      overlay.insert(_loadingOverlayEntry!);
    }
  }

  static void hideLoadingScreen(BuildContext context) {
    if (_isDialogShowing) {
      _isDialogShowing = false;
      _loadingOverlayEntry?.remove();
      _loadingOverlayEntry = null;
    }
  }
  static void navigateTo(
          context, widget) => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => widget,

      ));
  static void navigateToWithCubit<T extends StateStreamableSource<Object?>>(
          {required BuildContext context, required Widget widget, required T cubit}) => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider.value(
          value: cubit,
          child: widget,
        ),
      ));

  static  void navigateToAndFinish(context, widget) => Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => widget,
      ),
          (route) => false);


  static void exitApp() {
    SystemChannels.platform.invokeMethod('SystemNavigator.pop');
  }

  static appBar({required String title,required  context, actions,leading, centerTitle}) {
    return AppBar(
      backgroundColor: AppColors.selectedColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(20.r),
        ),
      ),
      centerTitle: centerTitle ?? true,
      actions: actions,
      leading: leading,
      title: Text(
        '${title}',
        style: AppStyles.bold24(context).copyWith(
          color: AppColors.white,
        ),
      ),
    );
  }

  static floatingActionButton(BuildContext context,{required onTap,required label , required icon}) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: FloatingActionButton.extended(
        label: Text('${label}',style: AppStyles.bold16(context),),


        onPressed: onTap,
        backgroundColor: AppColors.selectedColor,
        icon: Icon(
          icon,
          color: AppColors.white,
        ),
      ),
    );
  }
 static void printLayout(BuildContext context, String base64Pdf) async {
    print(" the base ${base64Pdf}");
   if(base64Pdf != "خطا في التعرف علي الفاتورة"&& base64Pdf.isNotEmpty){
      final decodedBytes = base64Decode(base64Pdf);
      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => decodedBytes,
        name: 'invoice.pdf',
        format: PdfPageFormat.a4,
        outputType: OutputType.generic,
        usePrinterSettings: true,
        forceCustomPrintPaper: true,
      );
    }
    else{
      snackBarFailed(context, message: base64Pdf);
    }
  }

  static dropdownWidth(BuildContext context) {
    return MediaQuery.of(context).size.width>1240? 300.0: MediaQuery.of(context).size.width * 0.9;
  }



}

// ✅ Update check logic moved to UpdateCubit
// Use UpdateCubit.checkAppUpdate() instead

void _previewFile(File file) {
  OpenFile.open(file.path);
}

void onApiSuccess(String base64Pdf) async {
  try {
    final file = await _createFileFromBase64(base64Pdf);
    _previewFile(file);
  } catch (e) {
    print('Error: $e');
  }
}
Future<File> _createFileFromBase64(String base64Str) async {
  final decodedBytes = base64Decode(base64Str);
  final directory = await getTemporaryDirectory();
  final file = File('${directory.path}/invoice.pdf');
  await file.writeAsBytes(decodedBytes);
  return file;
}
Future<void> sharePdf(BuildContext context, String base64Pdf,
    {String name = 'invoice'}) async {
  try {
    // Decode the base64 string
    final decodedBytes = base64Decode(base64Pdf);

    // Write the bytes to a file
    final tempDir = await getTemporaryDirectory();
    final filePath = '${tempDir.path}/$name.pdf';
    final file = File(filePath);
    await file.writeAsBytes(decodedBytes);

    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      // Open the file for Windows, Linux, and macOS
      await OpenFile.open(filePath);
    } else {
      // For Android and iOS
      await OpenFile.open(filePath); // Optional if you just want to open
    }
  } catch (e) {
    print('Error sharing PDF: $e');
    // Show error to the user (customize your message handler here)
  }
}
ObjLogin? userData;

Widget tableHeader(String text,context) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Text(
      text,
      style: AppStyles.bold14(context).copyWith(color: AppColors.black),
      textAlign: TextAlign.center,
    ),
  );
}

Widget tableCell(String text, {Color? color}) {
  return Container(
    padding: const EdgeInsets.all(8.0),
    // If color is null, it simply won't paint a background
    color: color,
    child: Text(
      text,
      textAlign: TextAlign.center,
      // Optional: Add a style to ensure text is readable on dark backgrounds
      style: const TextStyle(fontSize: 12),
    ),
  );
}
int? BrId;
bool? IfInvoideApproved;
String? BranchName;
Future<void> selectDate({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  required String helpText,
  required Function(DateTime) onDateSelected,
}) async {
  final DateTime? picked = await showDatePicker(
    context: context,

    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
    helpText: helpText,
  );
  if (picked != null) {
    onDateSelected(picked);
  }
}
Widget tableRow(BuildContext context, String title) {
  return Padding(
    padding: EdgeInsets.all(8.0),
    child: Text(
      title,
      textAlign: TextAlign.center,
      style: AppStyles.bold16(context).copyWith(color: AppColors.black),
    ),
  );
}
String getDayName(DateTime date) {
  return [
    'Sunday',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday'
  ][date.weekday % 7];
}

String getMonthName(DateTime date) {
  return [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ][date.month - 1];
}
// Level 1: Top-level screens
bool isScreenAllowed(List<Screens>? screens, String nameEn,String nameAr) {
  if(userData?.wbPermission==false) return true;

  if (screens == null) return false;

  for (final screen in screens) {
    print(screen.nameEn);
    if (screen.nameEn == nameEn&&screen.nameAr == nameAr && screen.allow == true) {
      return true;
    }

    if (screen.children != null && isMainChildAllowed(screen.children!, nameEn ,nameAr)) {
      return true;
    }
  }
  return false;
}

// Level 2: MainChildren
bool isMainChildAllowed(List<MainChildren> children, String nameEn,String nameAr) {
  if(userData?.wbPermission==false) return true;

  for (final child in children) {
    if (child.nameEn == nameEn &&child.nameAr == nameAr && child.allow == true) {
      return true;
    }

    if (child.children != null && isSecondChildAllowed(child.children!, nameEn,nameAr)) {
      return true;
    }
  }
  return false;
}

// Level 3: SecoundChildren
bool isSecondChildAllowed(List<SecoundChildren> children, String nameEn,String nameAr) {
  if(userData?.wbPermission==false) return true;

  for (final grandChild in children) {
    if (grandChild.nameEn == nameEn && grandChild.allow == true) {
      return true;
    }

    // If you later support deeper children here:
    // if (grandChild.children != null && isThirdChildAllowed(grandChild.children!, nameEn)) {
    //   return true;
    // }
  }
  return false;
}


bool isChildScreenAllowed(List<Screens>? screens, String parentName, String childName) {
  if (screens == null) return false;
  if(userData?.wbPermission==false) return true;
  // 1. Find parent screen
  final parent = screens.firstWhere(
        (s){
      return  s.nameEn == parentName;
        },
    orElse: () => Screens(nameEn: '', allow: false), // Dummy object
  );
  // 2. Check parent exists and is allowed
  if ((parent.nameEn?.isEmpty??false) || !parent.allow!) return false;
  // 3. Check children
  return parent.children?.any((child) {
    return child.nameEn == childName && child.allow!;
  }

  ) ?? false;
}
bool isGrandChildScreenAllowed(
    List<Screens>? screens,
    String parentName,
    String childName,
    String grandChildName
    ) {
  if (screens == null) return false;
  if(userData?.wbPermission==false) return true;
  // 1. Find parent screen
  final parent = screens.firstWhere(
        (s) => s.nameEn == parentName,
    orElse: () => Screens(nameEn: '', allow: false),
  );

  // 2. Check parent exists and is allowed
  if ((parent.nameEn?.isEmpty ?? false) || !(parent.allow ?? false)) return false;

  // 3. Find child screen
  final child = parent.children?.firstWhere(
        (c) => c.nameEn == childName && (c.allow ?? false),
    orElse: () => MainChildren(nameEn: '', allow: false),
  );

  // 4. Check child exists and is allowed
  if ((child?.nameEn?.isEmpty ?? true) || !(child?.allow ?? false)) return false;

  // 5. Check grandchild
  return child?.children?.any(
        (grandChild) => grandChild.nameEn == grandChildName && (grandChild.allow ?? false),
  ) ?? false;
}
// ✅ Update check logic moved to UpdateCubit
// Use UpdateCubit.checkAppUpdate() instead
T handleError<T>(Object e, T Function({bool isSuccess, int statusCode, String message}) creator) {
  if (e is DioException) {
    final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';
    return creator(
      isSuccess: false,
      statusCode: e.response?.statusCode ?? 400,
      message: errorMessage,
    );
  }
  return creator(
    isSuccess: false,
    statusCode: 500,
    message: e.toString(),
  );
}
final ScreenshotController appScreenshotController = ScreenshotController();
final ScreenRecorderController appScreenRecorderController =
ScreenRecorderController();


InvoiceInit? invoiceInitLocal;
clientName_Obj? selectedClientLocal;
List<clientName_Obj> clientsLocal=[];