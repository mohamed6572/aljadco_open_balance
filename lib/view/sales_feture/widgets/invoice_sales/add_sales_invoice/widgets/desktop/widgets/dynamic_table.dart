// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../../cubit/invoice_cubit.dart';
// import '../../../../models/items_model.dart';
//
// // class CustomInvoiceTable extends StatefulWidget {
// //   @override
// //   _CustomInvoiceTableState createState() => _CustomInvoiceTableState();
// // }
// //
// // class _CustomInvoiceTableState extends State<CustomInvoiceTable> {
// //   List<String> columnOrder = ['الصنف', 'سعر الواحدة', 'الكمية', 'الاجمالي', 'إجراءات'];
// //   List<double> columnWidths = List.generate(5, (_) => 150.0);
// //   List<Map<String, dynamic>> tableData = [];
// //   int focusedRowIndex = 0;
// //   int focusedColIndex = 0;
// //
// //   // Reuse this FocusNode
// //   FocusNode tableFocusNode = FocusNode();
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeRows();
// //   }
// //
// //   @override
// //   void dispose() {
// //     // Dispose of the FocusNode to avoid memory leaks
// //     tableFocusNode.dispose();
// //     super.dispose();
// //   }
// //
// //   void _initializeRows() {
// //     setState(() {
// //       tableData = List.generate(6, (index) => {
// //         'الصنف': null,
// //         'سعر الواحدة': null,
// //         'الكمية': null,
// //         'الاجمالي': null,
// //       });
// //     });
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("Custom Invoice Table")),
// //       body: RawKeyboardListener(
// //         focusNode: tableFocusNode..requestFocus(),
// //         onKey: _handleKeyEvent,
// //         child: Column(
// //           children: [
// //             Expanded(
// //               child: SingleChildScrollView(
// //                 scrollDirection: Axis.horizontal,
// //                 child: Column(
// //                   children: [
// //                     _buildTableRow(isHeader: true),
// //                     for (int row = 0; row < tableData.length; row++)
// //                       _buildTableRow(isHeader: false, rowIndex: row),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   void _handleKeyEvent(RawKeyEvent event) {
// //     if (event is RawKeyDownEvent) {
// //       setState(() {
// //         if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
// //           focusedRowIndex = (focusedRowIndex + 1).clamp(0, tableData.length - 1);
// //         } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
// //           focusedRowIndex = (focusedRowIndex - 1).clamp(0, tableData.length - 1);
// //         } else if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
// //           focusedColIndex = (focusedColIndex + 1).clamp(0, columnOrder.length - 1);
// //         } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
// //           focusedColIndex = (focusedColIndex - 1).clamp(0, columnOrder.length - 1);
// //         } else if (event.logicalKey == LogicalKeyboardKey.enter ||
// //             event.logicalKey == LogicalKeyboardKey.numpadEnter) {
// //           String column = columnOrder[focusedColIndex];
// //           if (column == 'الصنف' || column == 'سعر الواحدة') {
// //             _openProductSelectionDialog(context, focusedRowIndex, column);
// //           }
// //         }
// //       });
// //     }
// //   }
// //
// //   Widget _buildTableRow({required bool isHeader, int? rowIndex}) {
// //     return Row(
// //       children: [
// //         for (int col = 0; col < columnOrder.length; col++)
// //           GestureDetector(
// //             onHorizontalDragUpdate: (details) {
// //               setState(() {
// //                 columnWidths[col] = (columnWidths[col] + details.primaryDelta!).clamp(50.0, 300.0);
// //               });
// //             },
// //             child: Container(
// //               width: columnWidths[col],
// //               height: 50,
// //               alignment: Alignment.center,
// //               decoration: BoxDecoration(
// //                 color: isHeader
// //                     ? Colors.grey[300]
// //                     : (focusedRowIndex == rowIndex && focusedColIndex == col)
// //                     ? Colors.blue.withOpacity(0.2)
// //                     : Colors.white,
// //                 border: Border.all(color: Colors.grey),
// //               ),
// //               child: isHeader
// //                   ? Text(
// //                 columnOrder[col],
// //                 style: TextStyle(fontWeight: FontWeight.bold),
// //               )
// //                   : _buildCell(rowIndex!, col),
// //             ),
// //           ),
// //       ],
// //     );
// //   }
// //
// //   Widget _buildCell(int rowIndex, int colIndex) {
// //     String column = columnOrder[colIndex];
// //
// //     if (column == 'إجراءات') {
// //       return IconButton(
// //         onPressed: () {
// //           setState(() {
// //             tableData.removeAt(rowIndex);
// //             if (tableData.isEmpty) _addEmptyRow();
// //           });
// //         },
// //         icon: Icon(Icons.delete, color: Colors.red),
// //       );
// //     }
// //
// //     return GestureDetector(
// //       onTap: () {
// //         if (column == 'الصنف' || column == 'سعر الواحدة') {
// //           _openProductSelectionDialog(context, rowIndex, column);
// //         }
// //       },
// //       child: Container(
// //         alignment: Alignment.center,
// //         child: column == 'الكمية'
// //             ? (focusedRowIndex == rowIndex && focusedColIndex == colIndex
// //             ? TextField(
// //           autofocus: true,
// //           controller: TextEditingController(
// //             text: tableData[rowIndex][column]?.toString() ?? '',
// //           ),
// //           keyboardType: TextInputType.number,
// //           textAlign: TextAlign.center,
// //           onChanged: (value) {
// //             setState(() {
// //               tableData[rowIndex][column] = int.tryParse(value) ?? 1;
// //               _recalculateTotal(rowIndex);
// //             });
// //           },
// //         )
// //             : Text(
// //           tableData[rowIndex][column]?.toString() ?? "اضغط للإضافة",
// //           style: TextStyle(color: Colors.black),
// //         ))
// //             : Text(
// //           tableData[rowIndex][column]?.toString() ?? "اضغط للإضافة",
// //           style: TextStyle(color: Colors.black),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   void _addEmptyRow() {
// //     setState(() {
// //       tableData.add(Map.fromIterable(columnOrder, value: (_) => null));
// //     });
// //   }
// //
// //   void _recalculateTotal(int row) {
// //     if (tableData[row]['سعر الواحدة'] != null && tableData[row]['الكمية'] != null) {
// //       double price = double.tryParse(tableData[row]['سعر الواحدة'] ?? '0') ?? 0;
// //       int quantity = int.tryParse(tableData[row]['الكمية']?.toString() ?? '1') ?? 1;
// //       tableData[row]['الاجمالي'] = (price * quantity).toStringAsFixed(2);
// //     }
// //   }
// //
// //   void _openProductSelectionDialog(BuildContext context, int rowIndex, String column) {
// //     // Unfocus the table before opening the dialog
// //     tableFocusNode.unfocus();
// //
// //     List<ItemsUnits>? itemUnits = [];
// //     InvoiceCubit.get(context).allItemsByGroupsList!.forEach((group) {
// //       group.itemUnits?.forEach((item) => itemUnits.add(item));
// //     });
// //
// //     showDialog(
// //       context: context,
// //       builder: (context) {
// //         return Dialog(
// //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
// //           child: Container(
// //             width: MediaQuery.of(context).size.width * 0.8,
// //             height: MediaQuery.of(context).size.height * 0.6,
// //             padding: EdgeInsets.all(16),
// //             child: Column(
// //               children: [
// //                 Text(
// //                   "اختر منتج",
// //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                 ),
// //                 Divider(),
// //                 Expanded(
// //                   child: ListView.builder(
// //                     itemCount: itemUnits.length,
// //                     itemBuilder: (context, index) {
// //                       final item = itemUnits[index];
// //                       return ListTile(
// //                         title: Text(item.nameAr ?? ''),
// //                         subtitle: Text('السعر: ${item.price} ريال'),
// //                         onTap: () {
// //                           setState(() {
// //                             tableData[rowIndex][column] = column == 'الصنف'
// //                                 ? item.nameAr
// //                                 : item.price.toString();
// //                             if (column == 'الكمية' && tableData[rowIndex][column] == null) {
// //                               tableData[rowIndex][column] = 1;
// //                             }
// //                             _recalculateTotal(rowIndex);
// //
// //                             // Automatically add a new row when the current one is filled
// //                             _addEmptyRow();
// //                           });
// //
// //                           Navigator.pop(context);
// //                         },
// //                       );
// //                     },
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         );
// //       },
// //     ).then((_) {
// //       // Refocus the table after the dialog is closed
// //       tableFocusNode.requestFocus();
// //     });
// //   }
// // }
//
//
// class DSelectedItemsListDialog extends StatefulWidget {
//   const DSelectedItemsListDialog({Key? key}) : super(key: key);
//
//   @override
//   _DSelectedItemsListDialogState createState() => _DSelectedItemsListDialogState();
// }
//
// class _DSelectedItemsListDialogState extends State<DSelectedItemsListDialog> {
//   // Define the order of columns dynamically
//   List<String> columnOrder = ['الصنف', 'سعر الواحدة', 'الكمية', 'الاجمالي', 'إجراءات'];
//   List<double> columnWidths = List.generate(5, (_) => 150.0);
//
//   @override
//   Widget build(BuildContext context) {
//     var cubit = InvoiceCubit.get(context);
//
//     return BlocConsumer<InvoiceCubit , InvoiceState>(
//   listener: (context, state) {
//     // TODO: implement listener
//   },
//   builder: (context, state) {
//     return Scaffold(
//       appBar: AppBar(title: Text("الأصناف المحددة")),
//       body: Padding(
//         padding: EdgeInsets.all(8.0),
//         child: Directionality(
//           textDirection: TextDirection.rtl,
//           child: SfDataGrid(
//             source: SelectedItemDataSource(cubit, columnOrder),
//             allowEditing: true,
//             navigationMode: GridNavigationMode.row,
//             columnWidthMode: ColumnWidthMode.fill,
//             allowColumnsResizing: true,  // Enables column resizing
//             columnResizeMode: ColumnResizeMode.onResizeEnd, // Sets the resize mode
//             allowSwiping: true,           // Enables swiping for horizontal scrolling
//             selectionMode: SelectionMode.single,
//             allowColumnsDragging: true,   // Enables column reordering
//             allowSorting: true,            // Enables sorting
//            // allowFiltering: true,           // Enables filtering
//             allowExpandCollapseGroup: true, // Enables expand/collapse group
//             autoExpandGroups: true,
//             columns: <GridColumn>[
//               for (int i = 0; i < columnOrder.length; i++)
//                 GridColumn(
//                   columnName: columnOrder[i],
//                   width: columnWidths[i],
//                   label: swipeableHeaderCell(context, columnOrder[i], i),
//                 ),
//             ],
//             onColumnResizeUpdate: (details) {
//               setState(() {
//                 columnWidths[details.columnIndex] = details.width;
//               });
//               return true;
//             },
//             onCellTap: (details) {
//               final columnIndex = details.rowColumnIndex.columnIndex;
//               final columnName = columnOrder[details.rowColumnIndex.columnIndex];
//               if (columnName == 'الصنف' || columnName == 'سعر الواحدة') {
//                 // Open item selection dialog
//                 _openItemSelectionDialog(cubit, details.rowColumnIndex.rowIndex);
//               }
//             },
//           ),
//         ),
//       ),
//     );
//   },
// );
//   }
//
//   // Reusable header cell for the table with swipe functionality
//   Widget swipeableHeaderCell(BuildContext context, String title, int columnIndex) {
//     return GestureDetector(
//       onLongPress: () {
//         setState(() {
//           if (columnIndex > 0) {
//             _swapColumns(columnIndex, columnIndex - 1);
//           } else if (columnIndex < columnOrder.length - 1) {
//             _swapColumns(columnIndex, columnIndex + 1);
//           }
//         });
//       },
//       child: Container(
//         padding: EdgeInsets.all(8.0),
//         alignment: Alignment.center,
//       //  color: Colors.grey[300],
//         child: Text(
//           title,
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
//         ),
//       ),
//     );
//   }
//
//   void _swapColumns(int fromIndex, int toIndex) {
//     setState(() {
//       final tempOrder = columnOrder[fromIndex];
//       columnOrder[fromIndex] = columnOrder[toIndex];
//       columnOrder[toIndex] = tempOrder;
//
//       final tempWidth = columnWidths[fromIndex];
//       columnWidths[fromIndex] = columnWidths[toIndex];
//       columnWidths[toIndex] = tempWidth;
//     });
//   }
//
//   // Open item selection dialog to choose from allItemsByGroupsList
//   void _openItemSelectionDialog(InvoiceCubit cubit, int rowIndex) {
//     List<ItemsUnits>? itemUnits = [];
//      InvoiceCubit.get(context).allItemsByGroupsList!.forEach((group) {
//       group.item?.forEach((i) =>i.itemUnits?.forEach((item) => itemUnits.add(item)));
//     });
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("اختر الصنف"),
//           content: Container(
//             height: 300,
//             width: 300,
//             child: ListView.builder(
//               itemCount:itemUnits?.length,
//               itemBuilder: (context, index) {
//                 final item =itemUnits?[index];
//                 return ListTile(
//                   title: Text(item?.nameAr ?? ''),
//                   onTap: () {
//                     // Update selected item and recalculate price
//                     cubit.selectedItemUnit = item;
//                     cubit.quantityController.text = '1';
//                     cubit.D_AddItemToList();
//
//                     // Update the row with the selected item
//                     setState(() {}); // Trigger UI update
//
//                     Navigator.of(context).pop();
//                   },
//                 );
//               },
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
//
// class SelectedItemDataSource extends DataGridSource {
//   final InvoiceCubit cubit;
//   final List<String> columnOrder;
//
//   SelectedItemDataSource(this.cubit, this.columnOrder);
//
//   @override
//   List<DataGridRow> get rows => cubit.dSelectedItems.map<DataGridRow>((item) {
//     return DataGridRow(cells: [
//       DataGridCell<String>(columnName: 'الصنف', value: item.product.nameAr),
//       DataGridCell<num>(columnName: 'سعر الواحدة', value: item.pricePerPiece),
//       DataGridCell<num>(columnName: 'الكمية', value: item.quantity),
//       DataGridCell<double>(columnName: 'الاجمالي', value: item.priceAfterDiscount),
//       DataGridCell<String>(columnName: 'إجراءات', value: ''),
//     ]);
//   }).toList();
//
//   @override
//   DataGridRowAdapter buildRow(DataGridRow row) {
//     return DataGridRowAdapter(
//       cells: row.getCells().map<Widget>((cell) {
//         if (cell.columnName == 'إجراءات') {
//           return Row(
//             children: [
//               IconButton(
//                 onPressed: () {
//                   // Increase quantity
//                   print(rows.indexOf(row)+1);
//                   cubit.D_increaseItemQuantity(rows.indexOf(row)+1);
//                 },
//                 icon: Icon(Icons.add, color: Colors.green),
//               ),
//               IconButton(
//                 onPressed: () {
//                   // Decrease quantity
//                   if (cubit.dSelectedItems[rows.indexOf(row)+1].quantity > 1) {
//                     cubit.D_decreaseItemQuantity(rows.indexOf(row)+1);
//                   }
//                 },
//                 icon: Icon(Icons.remove, color: Colors.red),
//               ),
//               IconButton(
//                 onPressed: () {
//                   // Delete item
//                   cubit.D_removeItemFromList(rows.indexOf(row)+1);
//                 },
//                 icon: Icon(Icons.delete_outline, color: Colors.red),
//               ),
//             ],
//           );
//         } else {
//           return Container(
//             padding: EdgeInsets.all(8),
//             child: Text(cell.value.toString()),
//           );
//         }
//       }).toList(),
//     );
//   }
//
//   @override
//   dynamic getValue(DataGridRow row, String columnName) {
//     final item = cubit.dSelectedItems[rows.indexOf(row)];
//     switch (columnName) {
//       case 'الصنف':
//         return item.product.nameAr;
//       case 'سعر الواحدة':
//         return item.pricePerPiece;
//       case 'الكمية':
//         return item.quantity;
//       case 'الاجمالي':
//         return item.priceAfterDiscount;
//       default:
//         return null;
//     }
//   }
//
//   @override
//   void setValue(DataGridRow row, String columnName, dynamic value) {
//     var item = cubit.dSelectedItems[rows.indexOf(row)];
//     switch (columnName) {
//       case 'الصنف':
//         item.product.nameAr = value; // Update the selected item
//         break;
//       case 'سعر الواحدة':
//         item.product.price = value;
//         break;
//       case 'الكمية':
//         item.product.qty = value;
//         break;
//       case 'الاجمالي':
//         item.product.price = value;
//         break;
//     }
//     notifyListeners();
//   }
//   }