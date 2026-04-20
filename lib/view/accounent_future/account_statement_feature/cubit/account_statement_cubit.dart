import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/currency_model.dart';
import 'package:aljadco_open_balance/view/accounent_future/account_statement_feature/models/sales_person_model.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../../../models/clients_model.dart';
import '../../../../models/transaction_init_model.dart';
import '../models/account_statement_model.dart';
import '../models/account_statement_requst_model.dart';
import '../models/accountes_names_model.dart';
import '../repository/account_statement_repository.dart';

part 'account_statement_state.dart';

class AccountStatementCubit extends Cubit<AccountStatementState> {
  AccountStatementRepository repository;

  AccountStatementCubit(this.repository) : super(AccountStatementInitial());

  static AccountStatementCubit get(context) => BlocProvider.of(context);

  List<AccountStatmentRequstModel> accountStatementList = [];
  List<AccountName> accountNamesList = [];
  AccountName? selectedAccountName ;

  List<SalesPersonObj> salesPersonList = [];
  SalesPersonObj? selectedSalesPerson ;

  DateTime selectedSecoundDate = DateTime.now();
  DateTime selectedFirstDate = DateTime.now();
 bool  isMustAlternative =true ;
 bool  isExtendOrCut =true ;
 bool  isDeportation =true ;
  List<Clients> clientsList = [];

  List<CostCenters> costCentersList = [];
  List<Treasuries> treasuriesList = [];
  List<Map<String,dynamic>> movmentList = [

  {'فاتورة بيع':1},//1
      {' مرتجع بيع':2},//2
      {'فاتورة شراء':3},//3 DESABLE
      {'مرتجع شراء':4},//4 DESABLE
      {"قيود يدوية" : 7},//7
      {"سند صرف" : 15},//15
      {"سند قبض" : 16},//16

  // {'تحويل مخزني':5},//5
  // {'عمليات الخزنه':6},//6
  // {'تسويه مخزنية':12},//12
  // {"صرف واستلام بضاعه":14},//14

  ];
  List<Map<String, dynamic>> movementListEn = [
    {'Sales Invoice': 1},         // فاتورة بيع
    {'Sales Return': 2},          // مرتجع بيع
    {'Purchase Invoice': 3},      // فاتورة شراء (DISABLED)
    {'Purchase Return': 4},       // مرتجع شراء (DISABLED)
    {'Manual Entries': 7},        // قيود يدوية
    {'Payment Voucher': 15},      // سند صرف
    {'Receipt Voucher': 16},      // سند قبض
    // {'Stock Transfer': 5},      // تحويل مخزني (COMMENTED OUT)
    // {'Cashbox Operations': 6}, // عمليات الخزنه (COMMENTED OUT)
    // {'Stock Adjustment': 12},  // تسويه مخزنية (COMMENTED OUT)
    // {'Goods Dispatch/Receipt': 14}, // صرف واستلام بضاعه (COMMENTED OUT)
  ];
  List<Map<String,dynamic>> selectedMovment =[];
  clientName_Obj? selectedClient;
  CostCenters? selectedCostCenter;
  void selectCostCenter(CostCenters costCenter) {
    selectedCostCenter = costCenter;
    emit(SelectCostCenterState());
  }
  void toggleMovementSelection(String movementKey, dynamic movementValue) {
    Map<String, dynamic> movement = {movementKey: movementValue};

    bool isSelected = selectedMovment.any((element) => element.keys.first == movementKey);

    if (isSelected) {
      selectedMovment.removeWhere((element) => element.keys.first == movementKey);
    } else {
      selectedMovment.add(movement);
    }

    emit(ChangeMovementSelectionState()); // Emit a new state to rebuild the widget
  }

TextEditingController nameArController = TextEditingController();
TextEditingController serachAccountNameController = TextEditingController();
TextEditingController serachSalesPersonController = TextEditingController();
  final TextEditingController searchCustomersController =
  TextEditingController();
TextEditingController notesController = TextEditingController();
  List<clientName_Obj> searchResults = [];

  Future<void> searchCustomers(String query) async {
    if (query.isEmpty) return;

    emit(SearchCustomersLoadingState());

    try {
      final clients = await repository.searchCustomers(query);
      searchResults = clients.obj ?? [];
      emit(SearchCustomersSuccessState());
    } catch (e) {
      emit(SearchCustomersErrorState('Error: $e'));
    }
  }
  Treasuries? selectedTreasury;
  void selectTreasury(Treasuries treasury) {
    selectedTreasury = treasury;
    emit(SelectTreasuryState());
  }


  accountStatementObj? accountStatementModel;
  Future<void> getAccountStatement() async {
    emit(AccountStatementLoadingState());
    try {

      AccountStatmentRequstModel data = AccountStatmentRequstModel(
       // branchId: selectedBranch?.id ?? 0,
        accTreeCode:selectedAccountName?.accCode ?? '',
        accTreeId: selectedAccountName?.id ?? 0,
        clientId: selectedClient?.id ?? 0,
        costCenterId: selectedCostCenter?.id ??0 ,
        fromDate: selectedFirstDate.toIso8601String(),
        pageNumber: 1,
        pageSize: 600,
        salesmanId: selectedSalesPerson?.id ?? 0,
        toDate:  selectedSecoundDate.toIso8601String(),
        treasuryId: selectedTreasury?.id ?? 0,


      );


      AccountStatmentModel responce = await repository.getAccountStatement(data: data);
      print('-----------------------------responce------------------------------');
      print(responce);
      print('-----------------------------responce------------------------------');
      accountStatementModel = responce.obj;
      print('-----------------------------accountStatementModel------------------------------');
      print(accountStatementModel?.toJson());
      print('-----------------------------accountStatementModel------------------------------');
      emit(AccountStatementSuccessState());
    } on Exception catch (e) {
      print(e.toString());
      emit(AccountStatementErrorState(e.toString()));
    }
  }


  Future<void> deleteAccountStatement(id) async {
    emit(DeleteAccountStatementLoadingState());
    try {
      var responce = await repository.deleteAccountStatement(id);
     print(responce);
      emit(DeleteAccountStatementSuccessState(
        responce['Message'],
      ));
    } on Exception catch (e) {
      print(e.toString());
      emit(DeleteAccountStatementErrorState(e.toString()));
    }
  }


  Future<void> searchAccountName(String query) async {
    if (query.isEmpty) {

      return;
    }

    emit(SearchAccountNameLoadingState());

    try {
      final AccountNamesModel accounts = await repository.searchAccountName(query);

      // Check if pagedResult is null or empty before accessing its elements
      if (accounts.obj == null || accounts.obj!.isEmpty) {
        emit(SearchAccountNameErrorState('No products found'));
        return;
      }

      // Optional: Print a debug message only if the list is not empty
      print('products ${accounts.toJson()}');

      accountNamesList = accounts.obj ?? [];


      emit(SearchAccountNameSuccessState());
    } catch (e) {
      print('error $e');
      emit(SearchAccountNameErrorState('Error: $e'));
    }
  }
  Future<void> getSalesPerson() async {


    emit(SearchSalesPersonLoadingState());

    try {
      final SalesPersonModel accounts = await repository.searchSalesPerson();

      // Check if pagedResult is null or empty before accessing its elements
      if (accounts.obj == null || accounts.obj!.isEmpty) {
        emit(SearchSalesPersonErrorState('No products found'));
        return;
      }

      // Optional: Print a debug message only if the list is not empty
      print('products ${accounts.toJson()}');

      salesPersonList = accounts.obj ?? [];


      emit(SearchSalesPersonSuccessState());
    } catch (e) {
      print('error $e');
      emit(SearchSalesPersonErrorState('Error: $e'));
    }
  }
  Future<void> getAccountReportInit() async {
    emit(GetAccountReportInitLoadingState());

    try {
      final accountInitResponse = await repository.getAccountReportInit();


      if (accountInitResponse.data['IsSuccess']) {
        List<dynamic> clientsData =
        accountInitResponse.data['Obj']['Clientss'];

        List<dynamic> branchsData =
        accountInitResponse.data['Obj']['Branchs'];



       // branchsList.addAll(branchs);


        emit(GetAccountReportInitSuccessState());
      } else {
        emit(GetAccountReportInitErrorState('Unexpected data format'));
      }
    } catch (e) {
      print(e);
      emit(GetAccountReportInitErrorState('Error: $e'));
    }
  }
  List<Banks> banksList = [];

  Future<void> getTransactionInit() async {
    emit(GetTransactionInitLoadingState());

    try {
      final transactionInitResponse = await repository.getTransactionInit();
      print(transactionInitResponse);
      print(transactionInitResponse.data['Success']);
      print(transactionInitResponse.data['Data']['Obj']['Clients']);
      print(transactionInitResponse.data['Data']['Obj']['docNo']);
      print(transactionInitResponse.data['Data']['Obj']['CostCenters']);
      print(transactionInitResponse.data['Data']['Obj']['treasuries']);
      print(transactionInitResponse.data['Data']['Obj']['Banks']);

      if (transactionInitResponse.data['Success']) {
        List<dynamic> clientsData =
        transactionInitResponse.data['Data']['Obj']['Clients'];
        List<dynamic> costSenterData =
        transactionInitResponse.data['Data']['Obj']['CostCenters'];
        List<dynamic> treasuiesData =
        transactionInitResponse.data['Data']['Obj']['treasuries'];
        List<dynamic> banksData = transactionInitResponse.data['Data']['Obj']['Banks'];

        List<Clients> clients = clientsData
            .map((e) => Clients.fromJson(e as Map<String, dynamic>))
            .toList();
        clientsList.addAll(clients);
        List<Banks> banks = banksData
            .map((e) => Banks.fromJson(e as Map<String, dynamic>))
            .toList();
        banksList.addAll(banks);
        List<Treasuries> treasuries = treasuiesData
            .map((e) => Treasuries.fromJson(e as Map<String, dynamic>))
            .toList();
        treasuriesList.addAll(treasuries);
        List<CostCenters> costCenters = costSenterData
            .map((e) => CostCenters.fromJson(e as Map<String, dynamic>))
            .toList();
        costCentersList.addAll(costCenters);
        print('clients: ${clients.length}');
        print('cost centers: ${costCenters.length}');
        print('treasuries: ${treasuries.length}');
        print('banks: ${banks.length}');

        emit(GetTransactionInitSuccessState());
      } else {
        emit(GetTransactionInitErrorState('Unexpected data format'));
      }
    } catch (e) {
      print(e);
      emit(GetTransactionInitErrorState('Error: $e'));
    }
  }

  void clearControllers() {
    notesController.clear();
    nameArController.clear();

    isMustAlternative = true;
    isExtendOrCut = true;
    isDeportation = true;

  }
}
