import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AdmindataRecord extends FirestoreRecord {
  AdmindataRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "pwd" field.
  String? _pwd;
  String get pwd => _pwd ?? '';
  bool hasPwd() => _pwd != null;

  // "Budget" field.
  double? _budget;
  double get budget => _budget ?? 0.0;
  bool hasBudget() => _budget != null;

  // "ronumber" field.
  int? _ronumber;
  int get ronumber => _ronumber ?? 0;
  bool hasRonumber() => _ronumber != null;

  // "vendors" field.
  List<DocumentReference>? _vendors;
  List<DocumentReference> get vendors => _vendors ?? const [];
  bool hasVendors() => _vendors != null;

  // "notesheetno" field.
  int? _notesheetno;
  int get notesheetno => _notesheetno ?? 0;
  bool hasNotesheetno() => _notesheetno != null;

  // "caseworker_password" field.
  String? _caseworkerPassword;
  String get caseworkerPassword => _caseworkerPassword ?? '';
  bool hasCaseworkerPassword() => _caseworkerPassword != null;

  // "Edit_budget_password" field.
  String? _editBudgetPassword;
  String get editBudgetPassword => _editBudgetPassword ?? '';
  bool hasEditBudgetPassword() => _editBudgetPassword != null;

  // "cw_screen_pwd" field.
  String? _cwScreenPwd;
  String get cwScreenPwd => _cwScreenPwd ?? '';
  bool hasCwScreenPwd() => _cwScreenPwd != null;

  // "dd_screen_pwd" field.
  String? _ddScreenPwd;
  String get ddScreenPwd => _ddScreenPwd ?? '';
  bool hasDdScreenPwd() => _ddScreenPwd != null;

  // "fao_screen_pwd" field.
  String? _faoScreenPwd;
  String get faoScreenPwd => _faoScreenPwd ?? '';
  bool hasFaoScreenPwd() => _faoScreenPwd != null;

  // "acc_screen_pwd" field.
  String? _accScreenPwd;
  String get accScreenPwd => _accScreenPwd ?? '';
  bool hasAccScreenPwd() => _accScreenPwd != null;

  // "director_screen_pwd" field.
  String? _directorScreenPwd;
  String get directorScreenPwd => _directorScreenPwd ?? '';
  bool hasDirectorScreenPwd() => _directorScreenPwd != null;

  // "unsc_screen_pwd" field.
  String? _unscScreenPwd;
  String get unscScreenPwd => _unscScreenPwd ?? '';
  bool hasUnscScreenPwd() => _unscScreenPwd != null;

  // "sc_screen_pwd" field.
  String? _scScreenPwd;
  String get scScreenPwd => _scScreenPwd ?? '';
  bool hasScScreenPwd() => _scScreenPwd != null;

  // "admin_screen_pwd" field.
  String? _adminScreenPwd;
  String get adminScreenPwd => _adminScreenPwd ?? '';
  bool hasAdminScreenPwd() => _adminScreenPwd != null;

  // "assistant_screen_pwd" field.
  String? _assistantScreenPwd;
  String get assistantScreenPwd => _assistantScreenPwd ?? '';
  bool hasAssistantScreenPwd() => _assistantScreenPwd != null;

  // "TotalBudget" field.
  double? _totalBudget;
  double get totalBudget => _totalBudget ?? 0.0;
  bool hasTotalBudget() => _totalBudget != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _pwd = snapshotData['pwd'] as String?;
    _budget = castToType<double>(snapshotData['Budget']);
    _ronumber = castToType<int>(snapshotData['ronumber']);
    _vendors = getDataList(snapshotData['vendors']);
    _notesheetno = castToType<int>(snapshotData['notesheetno']);
    _caseworkerPassword = snapshotData['caseworker_password'] as String?;
    _editBudgetPassword = snapshotData['Edit_budget_password'] as String?;
    _cwScreenPwd = snapshotData['cw_screen_pwd'] as String?;
    _ddScreenPwd = snapshotData['dd_screen_pwd'] as String?;
    _faoScreenPwd = snapshotData['fao_screen_pwd'] as String?;
    _accScreenPwd = snapshotData['acc_screen_pwd'] as String?;
    _directorScreenPwd = snapshotData['director_screen_pwd'] as String?;
    _unscScreenPwd = snapshotData['unsc_screen_pwd'] as String?;
    _scScreenPwd = snapshotData['sc_screen_pwd'] as String?;
    _adminScreenPwd = snapshotData['admin_screen_pwd'] as String?;
    _assistantScreenPwd = snapshotData['assistant_screen_pwd'] as String?;
    _totalBudget = castToType<double>(snapshotData['TotalBudget']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('admindata');

  static Stream<AdmindataRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AdmindataRecord.fromSnapshot(s));

  static Future<AdmindataRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AdmindataRecord.fromSnapshot(s));

  static AdmindataRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AdmindataRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AdmindataRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AdmindataRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AdmindataRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AdmindataRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAdmindataRecordData({
  String? email,
  String? pwd,
  double? budget,
  int? ronumber,
  int? notesheetno,
  String? caseworkerPassword,
  String? editBudgetPassword,
  String? cwScreenPwd,
  String? ddScreenPwd,
  String? faoScreenPwd,
  String? accScreenPwd,
  String? directorScreenPwd,
  String? unscScreenPwd,
  String? scScreenPwd,
  String? adminScreenPwd,
  String? assistantScreenPwd,
  double? totalBudget,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'pwd': pwd,
      'Budget': budget,
      'ronumber': ronumber,
      'notesheetno': notesheetno,
      'caseworker_password': caseworkerPassword,
      'Edit_budget_password': editBudgetPassword,
      'cw_screen_pwd': cwScreenPwd,
      'dd_screen_pwd': ddScreenPwd,
      'fao_screen_pwd': faoScreenPwd,
      'acc_screen_pwd': accScreenPwd,
      'director_screen_pwd': directorScreenPwd,
      'unsc_screen_pwd': unscScreenPwd,
      'sc_screen_pwd': scScreenPwd,
      'admin_screen_pwd': adminScreenPwd,
      'assistant_screen_pwd': assistantScreenPwd,
      'TotalBudget': totalBudget,
    }.withoutNulls,
  );

  return firestoreData;
}

class AdmindataRecordDocumentEquality implements Equality<AdmindataRecord> {
  const AdmindataRecordDocumentEquality();

  @override
  bool equals(AdmindataRecord? e1, AdmindataRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.pwd == e2?.pwd &&
        e1?.budget == e2?.budget &&
        e1?.ronumber == e2?.ronumber &&
        listEquality.equals(e1?.vendors, e2?.vendors) &&
        e1?.notesheetno == e2?.notesheetno &&
        e1?.caseworkerPassword == e2?.caseworkerPassword &&
        e1?.editBudgetPassword == e2?.editBudgetPassword &&
        e1?.cwScreenPwd == e2?.cwScreenPwd &&
        e1?.ddScreenPwd == e2?.ddScreenPwd &&
        e1?.faoScreenPwd == e2?.faoScreenPwd &&
        e1?.accScreenPwd == e2?.accScreenPwd &&
        e1?.directorScreenPwd == e2?.directorScreenPwd &&
        e1?.unscScreenPwd == e2?.unscScreenPwd &&
        e1?.scScreenPwd == e2?.scScreenPwd &&
        e1?.adminScreenPwd == e2?.adminScreenPwd &&
        e1?.assistantScreenPwd == e2?.assistantScreenPwd &&
        e1?.totalBudget == e2?.totalBudget;
  }

  @override
  int hash(AdmindataRecord? e) => const ListEquality().hash([
        e?.email,
        e?.pwd,
        e?.budget,
        e?.ronumber,
        e?.vendors,
        e?.notesheetno,
        e?.caseworkerPassword,
        e?.editBudgetPassword,
        e?.cwScreenPwd,
        e?.ddScreenPwd,
        e?.faoScreenPwd,
        e?.accScreenPwd,
        e?.directorScreenPwd,
        e?.unscScreenPwd,
        e?.scScreenPwd,
        e?.adminScreenPwd,
        e?.assistantScreenPwd,
        e?.totalBudget
      ]);

  @override
  bool isValidKey(Object? o) => o is AdmindataRecord;
}
