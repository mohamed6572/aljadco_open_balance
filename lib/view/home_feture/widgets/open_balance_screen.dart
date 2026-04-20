import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/const/colors.dart';
import '../../../core/const/styles.dart'; // تأكد من إضافة المكتبة
import '../../../core/utils/utils.dart';
import '../model/open_balance_init_model.dart';
import '../../sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import '../model/item_from_barcode_model.dart';

class OpeningBalanceScreen extends StatefulWidget {
  const OpeningBalanceScreen({super.key});

  @override
  State<OpeningBalanceScreen> createState() => _OpeningBalanceScreenState();
}

class _OpeningBalanceScreenState extends State<OpeningBalanceScreen> {
  bool isScanning = false;
  final TextEditingController _manualBarcodeController = TextEditingController();
  String? _lastScannedCode;
  DateTime? _lastScanTime;

  // String _formatNumber(double value) => value.toStringAsFixed(2);

  void _showInvalidValueMessage(String fieldName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${AppLocalizations.of(context)?.translate(keyString.invalid_value) ?? 'Invalid value'}: $fieldName',
        ),
      ),
    );
  }

  Future<void> _handleBarcodeDetected(String? code, InvoiceCubit cubit) async {
    final barcode = (code ?? '').trim();
    if (barcode.isEmpty) return;

    final now = DateTime.now();
    final isDuplicateInCooldown =
        _lastScannedCode == barcode &&
            _lastScanTime != null &&
            now.difference(_lastScanTime!) < const Duration(seconds: 2);
    if (isDuplicateInCooldown) return;

    _lastScannedCode = barcode;
    _lastScanTime = now;
    await cubit.getOpenBalanceItemByBarcode(barcode);
  }

  @override
  void dispose() {
    _manualBarcodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
        if (state is CreateOpenBalanceLoadingState) {
          Utils.showLoadingScreen(context);
        }
        if (state is CreateOpenBalanceErrorState) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if(state is CreateOpenBalanceSuccessState){
          Utils.hideLoadingScreen(context);
          isScanning = false;
          InvoiceCubit.get(context).clearData();
          InvoiceCubit.get(context).getInvoiceInit();
          InvoiceCubit.get(context).getOpenBalanceInit();

        }





        if (state is GetInvoiceInitLoadingState) {
          Utils.showLoadingScreen(context);
        }
        if (state is GetInvoiceInitErrorState) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if(state is GetInvoiceInitSuccessState){
          Utils.hideLoadingScreen(context);
        }



        if (state is OpenBalanceBarcodeErrorState) {

          Utils.snackBarFailed(context, message: state.message);
        }
        if (state is OpenBalanceBarcodeSuccessState) {
          _manualBarcodeController.clear();
        }
      },
      builder: (context, state) {
        final cubit = InvoiceCubit.get(context);
        final branches = cubit.openBalanceInitObj?.branches ?? <Branches>[];

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            children: [
            // قسم الفلاتر (الفرع والمخزن)
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(child: customText("${AppLocalizations.of(context)?.translate(keyString.serial)}", "${cubit.openBalanceInitObj?.docNo}")),

                  Expanded(
                      flex: 4,
                      child: customDropdown(
                        label: "${AppLocalizations.of(context)?.translate(keyString.branch_label)}",
                        branches: branches,
                        selectedBranch: cubit.openBalanceBranch,
                        onChanged: cubit.changeOpenBalanceBranch,
                      )),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // زر الماسح الضوئي أو الكاميرا المفتوحة
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: isScanning
                          ? buildScannerView()
                          : buildScanButton(),
                    ),

                    const SizedBox(height: 16),

                    // حقل البحث اليدوي
                    TextField(
                      controller: _manualBarcodeController,
                      onSubmitted: (value) => cubit.getOpenBalanceItemByBarcode(value),
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)?.translate(keyString.manual_barcode_hint),
                        hintStyle: AppStyles.regular14(context).copyWith(color: AppColors.grey),
                        prefixIcon: Icon(Icons.search, color: AppColors.grey),
                        filled: true,
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // قائمة الأصناف المضافة
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                            '${AppLocalizations.of(context)?.translate(keyString.added_items) ?? 'Added items'} (${cubit.openBalanceItems.length})',
                            style: AppStyles.bold16(context).copyWith(color: AppColors.black)),

                      ],
                    ),

                    const SizedBox(height: 12),

                    // الأصناف المضافة
                    ...cubit.openBalanceItems.asMap().entries.map(
                      (entry) => itemCard(context, entry.key, entry.value, cubit),
                    ),
                  ],
                ),
              ),
            ),

            // إجمالي الرصيد في الأسفل
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.white,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(AppLocalizations.of(context)?.translate(keyString.total_open_balance) ?? 'Total opening balance:',
                          style: AppStyles.bold16(context).copyWith(color: AppColors.black)),
                      Text('${cubit.openBalanceGrandTotal}',// ${AppLocalizations.of(context)?.translate(keyString.ryial) ?? 'SAR'}
                          style: AppStyles.bold20(context).copyWith(color: AppColors.mainColor2)),
                    ],
                  ),
                  SizedBox(height: 8),
                  CustomButton(
                    height: 45,
                    onTap: (){
                      cubit.saveOpenBalance();
                    },text: ' ${AppLocalizations.of(context)?.translate(keyString.save)}',)
                ],
              ),
            ),
          ],
          ),
        );
      },
    );
  }

  // تصميم زر المسح
  Widget buildScanButton() {
    return GestureDetector(
      onTap: () => setState(() => isScanning = true),
      child: Container(
        height: 120,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.mainColor2.withValues(alpha: 0.9), // استخدمت الماين كلر هنا
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.qr_code_scanner, size: 40, color: AppColors.white),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)?.translate(keyString.scan_barcode) ?? 'Scan barcode',
              style: AppStyles.bold18(context),
            ),
          ],
        ),
      ),
    );
  }

  // تصميم قارئ الكود المستمر
  Widget buildScannerView() {
    final cubit = InvoiceCubit.get(context);
    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.mainColor2, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          MobileScanner(
            onDetect: (capture) async {
              final List<Barcode> barcodes = capture.barcodes;
              for (final barcode in barcodes) {
                debugPrint('Barcode found! ${barcode.rawValue}');
                await _handleBarcodeDetected(barcode.rawValue, cubit);
              }
            },
          ),
          Positioned(
            top: 10,
            right: 10,
            child: IconButton(
              icon: Icon(Icons.close, color: AppColors.error),
              onPressed: () => setState(() => isScanning = false),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 200,
              height: 2,
              color: AppColors.mainColor2, // خط الليزر
            ),
          )
        ],
      ),
    );
  }

  // ويدجت الفلاتر (Dropdown)
  Widget customDropdown({
    required String label,
    required List<Branches> branches,
    required Branches? selectedBranch,
    required ValueChanged<Branches?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppStyles.medium16(context).copyWith(color: AppColors.black)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.selectedColor, width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<Branches>(
              isExpanded: true,
              value: branches.any((b) => b.id == selectedBranch?.id)
                  ? branches.firstWhere((b) => b.id == selectedBranch?.id)
                  : null,
              hint: Text(
                AppLocalizations.of(context)?.translate(keyString.chose_branch) ?? 'Choose branch',
                style: AppStyles.medium16(context).copyWith(color: AppColors.grey),
              ),
              icon: Icon(Icons.keyboard_arrow_down, color: AppColors.black),
              style: AppStyles.medium18(context).copyWith(color: AppColors.black),
              items: branches
                  .map(
                    (branch) => DropdownMenuItem<Branches>(
                      value: branch,
                      child: Text(
                        branch.nameAr ?? branch.nameEn ?? '-',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget customText(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppStyles.medium16(context).copyWith(color: AppColors.black)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
           border: Border.all(color: AppColors.selectedColor, width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child:
              Text(value, style: AppStyles.bold20(context).copyWith(color: AppColors.black)),

        ),
      ],
    );
  }

  // تصميم كرت الصنف
  Widget itemCard(BuildContext context, int index, ItemFromBarcodeObj item, InvoiceCubit cubit) {
    final quantity = cubit.getOpenBalanceItemQuantity(index);
    final price = cubit.getOpenBalanceItemPrice(index);
    final total = cubit.getOpenBalanceItemTotal(index);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border(right: BorderSide(color: AppColors.mainColor2, width: 5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                    item.item?.nameAr ??
                        item.itemCode ??
                        (AppLocalizations.of(context)?.translate(keyString.unknown_name) ?? 'Unknown'),
                    style: AppStyles.bold14(context).copyWith(color: AppColors.black),
                    overflow: TextOverflow.ellipsis),
              ),
              IconButton(
                onPressed: () => cubit.removeOpenBalanceItem(index),
                icon: Icon(Icons.delete_outline, color: AppColors.error),
              ),
            ],
          ),
          Text(item.barcode ?? item.itemCode ?? '-',
              style: AppStyles.regular14(context).copyWith(color: AppColors.grey)),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              dataColumn(
                AppLocalizations.of(context)?.translate(keyString.unit_label) ?? 'Unit',
                item.unitName ?? (AppLocalizations.of(context)?.translate(keyString.piece_unit) ?? 'Piece'),
              ),
              editableDataColumn(
                label: AppLocalizations.of(context)?.translate(keyString.quantity) ?? 'Quantity',
                value: quantity.toString(),
                qt: true,
                isHighlight: true,
                onSubmitted: (value) {
                  final parsedValue = double.tryParse(value);
                  if (parsedValue == null || parsedValue <= 0) {
                    _showInvalidValueMessage(AppLocalizations.of(context)?.translate(keyString.quantity) ?? 'Quantity');
                    return;
                  }
                  cubit.updateOpenBalanceItemQuantity(index, parsedValue);
                },
              ),
              editableDataColumn(
                label: AppLocalizations.of(context)?.translate(keyString.price) ?? 'Price',
                value: price.toString(),
                qt: false,
                onSubmitted: (value) {
                  final parsedValue = double.tryParse(value);
                  if (parsedValue == null || parsedValue <= 0) {
                    _showInvalidValueMessage(AppLocalizations.of(context)?.translate(keyString.price) ?? 'Price');
                    return;
                  }
                  cubit.updateOpenBalanceItemPrice(index, parsedValue);
                },
              ),
              dataColumn(
                AppLocalizations.of(context)?.translate(keyString.productTotal) ?? 'Total',
                total.toString(),
                isHighlight: true,
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget editableDataColumn({
    required String label,
    required String value,
    required bool qt,
    required ValueChanged<String> onSubmitted,
    bool isHighlight = false,
  }) {
    return Column(
      children: [
        Text(label, style: AppStyles.regular14(context).copyWith(color: AppColors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Container(
          width: qt ?70: 80,
          padding: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
          ),
          child: TextFormField(
            key: ValueKey('$label-$value'),
            initialValue: value,

            keyboardType:  TextInputType.number,
            textAlign: TextAlign.center,
            decoration: const InputDecoration(border: InputBorder.none, isDense: true),
            style: AppStyles.bold14(context).copyWith(
              color: isHighlight ? AppColors.mainColor2 : AppColors.black,
              fontSize: 12,
            ),
            onFieldSubmitted: onSubmitted,
          ),
        ),
      ],
    );
  }

  Widget dataColumn(String label, String value, {bool isHighlight = false}) {
    return Column(
      children: [
        Text(label, style: AppStyles.regular14(context).copyWith(color: AppColors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isHighlight ? AppColors.mainColor2.withValues(alpha: 0.1) : AppColors.lightGrey,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(value,
              style: AppStyles.bold14(context).copyWith(
                  color: isHighlight ? AppColors.mainColor2 : AppColors.black,
                  fontSize: 12
              )),
        ),
      ],
    );
  }
}

