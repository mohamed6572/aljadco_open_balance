
class BankStatmentModel {
  bool? isSuccess;
  num? statusCode;
  String? message;
  BankStatementObj? obj;
  dynamic errorMessage;

  BankStatmentModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  BankStatmentModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new BankStatementObj.fromJson(json['Obj']) : null;
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['StatusCode'] = this.statusCode;
    data['Message'] = this.message;
    if (this.obj != null) {
      data['Obj'] = this.obj!.toJson();
    }
    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}

class BankStatementObj {
  num? previuosBalanceDebit;
  num? previuosBalanceCredit;
  num? previuosBalance;
  List<Transactions>? transactions;
  num? totalDebit;
  num? totalCredit;
  num? balance;

  BankStatementObj(
      {this.previuosBalanceDebit,
        this.previuosBalanceCredit,
        this.previuosBalance,
        this.transactions,
        this.totalDebit,
        this.totalCredit,
        this.balance});

  BankStatementObj.fromJson(Map<String, dynamic> json) {
    previuosBalanceDebit = json['PreviuosBalanceDebit'];
    previuosBalanceCredit = json['PreviuosBalanceCredit'];
    previuosBalance = json['PreviuosBalance'];
    if (json['Transactions'] != null) {
      transactions = <Transactions>[];
      json['Transactions'].forEach((v) {
        transactions!.add(new Transactions.fromJson(v));
      });
    }
    totalDebit = json['TotalDebit'];
    totalCredit = json['TotalCredit'];
    balance = json['Balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PreviuosBalanceDebit'] = this.previuosBalanceDebit;
    data['PreviuosBalanceCredit'] = this.previuosBalanceCredit;
    data['PreviuosBalance'] = this.previuosBalance;
    if (this.transactions != null) {
      data['Transactions'] = this.transactions!.map((v) => v.toJson()).toList();
    }
    data['TotalDebit'] = this.totalDebit;
    data['TotalCredit'] = this.totalCredit;
    data['Balance'] = this.balance;
    return data;
  }
}

class Transactions {
  String? docDate;
  dynamic glId;
  String? nameAr;
  dynamic branchId;
  dynamic branchName;
  num? debitBalance;
  num? creditBalance;
  num? finalBalance;
  dynamic accTreeId;
  num? docNo;
  dynamic treasuryName;
  dynamic accTreeName;
  dynamic accTreeCode;
  num? credit;
  num? debit;
  String? docName;
  num? docType;
  dynamic treasuryId;
  dynamic mainBank;
  dynamic costCenterId;
  dynamic bankName;
  dynamic clientId;
  dynamic clientCode;
  dynamic clientName;
  dynamic bankCode;
  dynamic supplierCode;
  dynamic supplierId;
  dynamic supplierName;
  String? notes;
  bool? isVatchecked;
  dynamic isVatcheckedNotes;
  num? vatVal;

  Transactions(
      {this.docDate,
        this.glId,
        this.nameAr,
        this.branchId,
        this.branchName,
        this.debitBalance,
        this.creditBalance,
        this.finalBalance,
        this.accTreeId,
        this.docNo,
        this.treasuryName,
        this.accTreeName,
        this.accTreeCode,
        this.credit,
        this.debit,
        this.docName,
        this.docType,
        this.treasuryId,
        this.mainBank,
        this.costCenterId,
        this.bankName,
        this.clientId,
        this.clientCode,
        this.clientName,
        this.bankCode,
        this.supplierCode,
        this.supplierId,
        this.supplierName,
        this.notes,
        this.isVatchecked,
        this.isVatcheckedNotes,
        this.vatVal});

  Transactions.fromJson(Map<String, dynamic> json) {
    docDate = json['DocDate'];
    glId = json['GlId'];
    nameAr = json['NameAr'];
    branchId = json['BranchId'];
    branchName = json['BranchName'];
    debitBalance = json['DebitBalance'];
    creditBalance = json['CreditBalance'];
    finalBalance = json['FinalBalance'];
    accTreeId = json['AccTreeId'];
    docNo = json['DocNo'];
    treasuryName = json['TreasuryName'];
    accTreeName = json['AccTreeName'];
    accTreeCode = json['AccTreeCode'];
    credit = json['Credit'];
    debit = json['Debit'];
    docName = json['DocName'];
    docType = json['DocType'];
    treasuryId = json['TreasuryId'];
    mainBank = json['MainBank'];
    costCenterId = json['CostCenterId'];
    bankName = json['BankName'];
    clientId = json['ClientId'];
    clientCode = json['ClientCode'];
    clientName = json['ClientName'];
    bankCode = json['BankCode'];
    supplierCode = json['SupplierCode'];
    supplierId = json['SupplierId'];
    supplierName = json['SupplierName'];
    notes = json['Notes'];
    isVatchecked = json['IsVatchecked'];
    isVatcheckedNotes = json['IsVatcheckedNotes'];
    vatVal = json['vatVal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DocDate'] = this.docDate;
    data['GlId'] = this.glId;
    data['NameAr'] = this.nameAr;
    data['BranchId'] = this.branchId;
    data['BranchName'] = this.branchName;
    data['DebitBalance'] = this.debitBalance;
    data['CreditBalance'] = this.creditBalance;
    data['FinalBalance'] = this.finalBalance;
    data['AccTreeId'] = this.accTreeId;
    data['DocNo'] = this.docNo;
    data['TreasuryName'] = this.treasuryName;
    data['AccTreeName'] = this.accTreeName;
    data['AccTreeCode'] = this.accTreeCode;
    data['Credit'] = this.credit;
    data['Debit'] = this.debit;
    data['DocName'] = this.docName;
    data['DocType'] = this.docType;
    data['TreasuryId'] = this.treasuryId;
    data['MainBank'] = this.mainBank;
    data['CostCenterId'] = this.costCenterId;
    data['BankName'] = this.bankName;
    data['ClientId'] = this.clientId;
    data['ClientCode'] = this.clientCode;
    data['ClientName'] = this.clientName;
    data['BankCode'] = this.bankCode;
    data['SupplierCode'] = this.supplierCode;
    data['SupplierId'] = this.supplierId;
    data['SupplierName'] = this.supplierName;
    data['Notes'] = this.notes;
    data['IsVatchecked'] = this.isVatchecked;
    data['IsVatcheckedNotes'] = this.isVatcheckedNotes;
    data['vatVal'] = this.vatVal;
    return data;
  }
}
