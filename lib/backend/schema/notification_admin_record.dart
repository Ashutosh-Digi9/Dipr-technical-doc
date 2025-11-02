import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationAdminRecord extends FirestoreRecord {
  NotificationAdminRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "Documentref" field.
  DocumentReference? _documentref;
  DocumentReference? get documentref => _documentref;
  bool hasDocumentref() => _documentref != null;

  // "Created" field.
  DateTime? _created;
  DateTime? get created => _created;
  bool hasCreated() => _created != null;

  // "userref" field.
  List<DocumentReference>? _userref;
  List<DocumentReference> get userref => _userref ?? const [];
  bool hasUserref() => _userref != null;

  // "adminref" field.
  String? _adminref;
  String get adminref => _adminref ?? '';
  bool hasAdminref() => _adminref != null;

  // "foa_ref" field.
  String? _foaRef;
  String get foaRef => _foaRef ?? '';
  bool hasFoaRef() => _foaRef != null;

  // "isdeputy" field.
  bool? _isdeputy;
  bool get isdeputy => _isdeputy ?? false;
  bool hasIsdeputy() => _isdeputy != null;

  // "isFoa" field.
  bool? _isFoa;
  bool get isFoa => _isFoa ?? false;
  bool hasIsFoa() => _isFoa != null;

  // "isDirector" field.
  bool? _isDirector;
  bool get isDirector => _isDirector ?? false;
  bool hasIsDirector() => _isDirector != null;

  // "isVendor" field.
  bool? _isVendor;
  bool get isVendor => _isVendor ?? false;
  bool hasIsVendor() => _isVendor != null;

  // "issecretary" field.
  bool? _issecretary;
  bool get issecretary => _issecretary ?? false;
  bool hasIssecretary() => _issecretary != null;

  // "isAccountant" field.
  bool? _isAccountant;
  bool get isAccountant => _isAccountant ?? false;
  bool hasIsAccountant() => _isAccountant != null;

  // "isldc1" field.
  bool? _isldc1;
  bool get isldc1 => _isldc1 ?? false;
  bool hasIsldc1() => _isldc1 != null;

  // "isldc2" field.
  bool? _isldc2;
  bool get isldc2 => _isldc2 ?? false;
  bool hasIsldc2() => _isldc2 != null;

  // "isudc" field.
  bool? _isudc;
  bool get isudc => _isudc ?? false;
  bool hasIsudc() => _isudc != null;

  // "assistantstate" field.
  int? _assistantstate;
  int get assistantstate => _assistantstate ?? 0;
  bool hasAssistantstate() => _assistantstate != null;

  // "assistantdashboard" field.
  bool? _assistantdashboard;
  bool get assistantdashboard => _assistantdashboard ?? false;
  bool hasAssistantdashboard() => _assistantdashboard != null;

  // "isnew" field.
  bool? _isnew;
  bool get isnew => _isnew ?? false;
  bool hasIsnew() => _isnew != null;

  // "isCaseWorker" field.
  bool? _isCaseWorker;
  bool get isCaseWorker => _isCaseWorker ?? false;
  bool hasIsCaseWorker() => _isCaseWorker != null;

  // "read" field.
  bool? _read;
  bool get read => _read ?? false;
  bool hasRead() => _read != null;

  // "read_time" field.
  DateTime? _readTime;
  DateTime? get readTime => _readTime;
  bool hasReadTime() => _readTime != null;

  // "invoice_ref" field.
  DocumentReference? _invoiceRef;
  DocumentReference? get invoiceRef => _invoiceRef;
  bool hasInvoiceRef() => _invoiceRef != null;

  // "notesheet_ref" field.
  DocumentReference? _notesheetRef;
  DocumentReference? get notesheetRef => _notesheetRef;
  bool hasNotesheetRef() => _notesheetRef != null;

  // "read_caseworker" field.
  bool? _readCaseworker;
  bool get readCaseworker => _readCaseworker ?? false;
  bool hasReadCaseworker() => _readCaseworker != null;

  // "read_dd" field.
  bool? _readDd;
  bool get readDd => _readDd ?? false;
  bool hasReadDd() => _readDd != null;

  // "read_director" field.
  bool? _readDirector;
  bool get readDirector => _readDirector ?? false;
  bool hasReadDirector() => _readDirector != null;

  // "read_fao" field.
  bool? _readFao;
  bool get readFao => _readFao ?? false;
  bool hasReadFao() => _readFao != null;

  // "read_sc" field.
  bool? _readSc;
  bool get readSc => _readSc ?? false;
  bool hasReadSc() => _readSc != null;

  // "time_read_cw" field.
  DateTime? _timeReadCw;
  DateTime? get timeReadCw => _timeReadCw;
  bool hasTimeReadCw() => _timeReadCw != null;

  // "time_read_dd" field.
  DateTime? _timeReadDd;
  DateTime? get timeReadDd => _timeReadDd;
  bool hasTimeReadDd() => _timeReadDd != null;

  // "time_read_director" field.
  DateTime? _timeReadDirector;
  DateTime? get timeReadDirector => _timeReadDirector;
  bool hasTimeReadDirector() => _timeReadDirector != null;

  // "time_read_fao" field.
  DateTime? _timeReadFao;
  DateTime? get timeReadFao => _timeReadFao;
  bool hasTimeReadFao() => _timeReadFao != null;

  // "time_read_sc" field.
  DateTime? _timeReadSc;
  DateTime? get timeReadSc => _timeReadSc;
  bool hasTimeReadSc() => _timeReadSc != null;

  // "read_Ide1" field.
  bool? _readIde1;
  bool get readIde1 => _readIde1 ?? false;
  bool hasReadIde1() => _readIde1 != null;

  // "read_Idc2" field.
  bool? _readIdc2;
  bool get readIdc2 => _readIdc2 ?? false;
  bool hasReadIdc2() => _readIdc2 != null;

  // "read_udc" field.
  bool? _readUdc;
  bool get readUdc => _readUdc ?? false;
  bool hasReadUdc() => _readUdc != null;

  // "time_read_Idc1" field.
  DateTime? _timeReadIdc1;
  DateTime? get timeReadIdc1 => _timeReadIdc1;
  bool hasTimeReadIdc1() => _timeReadIdc1 != null;

  // "time_read_Idc2" field.
  DateTime? _timeReadIdc2;
  DateTime? get timeReadIdc2 => _timeReadIdc2;
  bool hasTimeReadIdc2() => _timeReadIdc2 != null;

  // "time_read_udc" field.
  DateTime? _timeReadUdc;
  DateTime? get timeReadUdc => _timeReadUdc;
  bool hasTimeReadUdc() => _timeReadUdc != null;

  // "cw_title" field.
  String? _cwTitle;
  String get cwTitle => _cwTitle ?? '';
  bool hasCwTitle() => _cwTitle != null;

  // "dd_title" field.
  String? _ddTitle;
  String get ddTitle => _ddTitle ?? '';
  bool hasDdTitle() => _ddTitle != null;

  // "director_title" field.
  String? _directorTitle;
  String get directorTitle => _directorTitle ?? '';
  bool hasDirectorTitle() => _directorTitle != null;

  // "fao_title" field.
  String? _faoTitle;
  String get faoTitle => _faoTitle ?? '';
  bool hasFaoTitle() => _faoTitle != null;

  // "sc_title" field.
  String? _scTitle;
  String get scTitle => _scTitle ?? '';
  bool hasScTitle() => _scTitle != null;

  // "accountant_title" field.
  String? _accountantTitle;
  String get accountantTitle => _accountantTitle ?? '';
  bool hasAccountantTitle() => _accountantTitle != null;

  // "read_accountant" field.
  bool? _readAccountant;
  bool get readAccountant => _readAccountant ?? false;
  bool hasReadAccountant() => _readAccountant != null;

  // "time_read_accountant" field.
  DateTime? _timeReadAccountant;
  DateTime? get timeReadAccountant => _timeReadAccountant;
  bool hasTimeReadAccountant() => _timeReadAccountant != null;

  // "vendor_title" field.
  String? _vendorTitle;
  String get vendorTitle => _vendorTitle ?? '';
  bool hasVendorTitle() => _vendorTitle != null;

  // "assistant_title" field.
  String? _assistantTitle;
  String get assistantTitle => _assistantTitle ?? '';
  bool hasAssistantTitle() => _assistantTitle != null;

  // "read_assistant" field.
  bool? _readAssistant;
  bool get readAssistant => _readAssistant ?? false;
  bool hasReadAssistant() => _readAssistant != null;

  // "time_read_assistant" field.
  DateTime? _timeReadAssistant;
  DateTime? get timeReadAssistant => _timeReadAssistant;
  bool hasTimeReadAssistant() => _timeReadAssistant != null;

  // "time_red_vendor" field.
  List<ReadVendorsStruct>? _timeRedVendor;
  List<ReadVendorsStruct> get timeRedVendor => _timeRedVendor ?? const [];
  bool hasTimeRedVendor() => _timeRedVendor != null;

  // "underSC_title" field.
  String? _underSCTitle;
  String get underSCTitle => _underSCTitle ?? '';
  bool hasUnderSCTitle() => _underSCTitle != null;

  // "read_underSC" field.
  bool? _readUnderSC;
  bool get readUnderSC => _readUnderSC ?? false;
  bool hasReadUnderSC() => _readUnderSC != null;

  // "time_read_underSC" field.
  DateTime? _timeReadUnderSC;
  DateTime? get timeReadUnderSC => _timeReadUnderSC;
  bool hasTimeReadUnderSC() => _timeReadUnderSC != null;

  // "isUnderSc" field.
  bool? _isUnderSc;
  bool get isUnderSc => _isUnderSc ?? false;
  bool hasIsUnderSc() => _isUnderSc != null;

  // "read_vendor" field.
  bool? _readVendor;
  bool get readVendor => _readVendor ?? false;
  bool hasReadVendor() => _readVendor != null;

  void _initializeFields() {
    _title = snapshotData['Title'] as String?;
    _documentref = snapshotData['Documentref'] as DocumentReference?;
    _created = snapshotData['Created'] as DateTime?;
    _userref = getDataList(snapshotData['userref']);
    _adminref = snapshotData['adminref'] as String?;
    _foaRef = snapshotData['foa_ref'] as String?;
    _isdeputy = snapshotData['isdeputy'] as bool?;
    _isFoa = snapshotData['isFoa'] as bool?;
    _isDirector = snapshotData['isDirector'] as bool?;
    _isVendor = snapshotData['isVendor'] as bool?;
    _issecretary = snapshotData['issecretary'] as bool?;
    _isAccountant = snapshotData['isAccountant'] as bool?;
    _isldc1 = snapshotData['isldc1'] as bool?;
    _isldc2 = snapshotData['isldc2'] as bool?;
    _isudc = snapshotData['isudc'] as bool?;
    _assistantstate = castToType<int>(snapshotData['assistantstate']);
    _assistantdashboard = snapshotData['assistantdashboard'] as bool?;
    _isnew = snapshotData['isnew'] as bool?;
    _isCaseWorker = snapshotData['isCaseWorker'] as bool?;
    _read = snapshotData['read'] as bool?;
    _readTime = snapshotData['read_time'] as DateTime?;
    _invoiceRef = snapshotData['invoice_ref'] as DocumentReference?;
    _notesheetRef = snapshotData['notesheet_ref'] as DocumentReference?;
    _readCaseworker = snapshotData['read_caseworker'] as bool?;
    _readDd = snapshotData['read_dd'] as bool?;
    _readDirector = snapshotData['read_director'] as bool?;
    _readFao = snapshotData['read_fao'] as bool?;
    _readSc = snapshotData['read_sc'] as bool?;
    _timeReadCw = snapshotData['time_read_cw'] as DateTime?;
    _timeReadDd = snapshotData['time_read_dd'] as DateTime?;
    _timeReadDirector = snapshotData['time_read_director'] as DateTime?;
    _timeReadFao = snapshotData['time_read_fao'] as DateTime?;
    _timeReadSc = snapshotData['time_read_sc'] as DateTime?;
    _readIde1 = snapshotData['read_Ide1'] as bool?;
    _readIdc2 = snapshotData['read_Idc2'] as bool?;
    _readUdc = snapshotData['read_udc'] as bool?;
    _timeReadIdc1 = snapshotData['time_read_Idc1'] as DateTime?;
    _timeReadIdc2 = snapshotData['time_read_Idc2'] as DateTime?;
    _timeReadUdc = snapshotData['time_read_udc'] as DateTime?;
    _cwTitle = snapshotData['cw_title'] as String?;
    _ddTitle = snapshotData['dd_title'] as String?;
    _directorTitle = snapshotData['director_title'] as String?;
    _faoTitle = snapshotData['fao_title'] as String?;
    _scTitle = snapshotData['sc_title'] as String?;
    _accountantTitle = snapshotData['accountant_title'] as String?;
    _readAccountant = snapshotData['read_accountant'] as bool?;
    _timeReadAccountant = snapshotData['time_read_accountant'] as DateTime?;
    _vendorTitle = snapshotData['vendor_title'] as String?;
    _assistantTitle = snapshotData['assistant_title'] as String?;
    _readAssistant = snapshotData['read_assistant'] as bool?;
    _timeReadAssistant = snapshotData['time_read_assistant'] as DateTime?;
    _timeRedVendor = getStructList(
      snapshotData['time_red_vendor'],
      ReadVendorsStruct.fromMap,
    );
    _underSCTitle = snapshotData['underSC_title'] as String?;
    _readUnderSC = snapshotData['read_underSC'] as bool?;
    _timeReadUnderSC = snapshotData['time_read_underSC'] as DateTime?;
    _isUnderSc = snapshotData['isUnderSc'] as bool?;
    _readVendor = snapshotData['read_vendor'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('notification_Admin');

  static Stream<NotificationAdminRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NotificationAdminRecord.fromSnapshot(s));

  static Future<NotificationAdminRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => NotificationAdminRecord.fromSnapshot(s));

  static NotificationAdminRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NotificationAdminRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NotificationAdminRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NotificationAdminRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NotificationAdminRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NotificationAdminRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNotificationAdminRecordData({
  String? title,
  DocumentReference? documentref,
  DateTime? created,
  String? adminref,
  String? foaRef,
  bool? isdeputy,
  bool? isFoa,
  bool? isDirector,
  bool? isVendor,
  bool? issecretary,
  bool? isAccountant,
  bool? isldc1,
  bool? isldc2,
  bool? isudc,
  int? assistantstate,
  bool? assistantdashboard,
  bool? isnew,
  bool? isCaseWorker,
  bool? read,
  DateTime? readTime,
  DocumentReference? invoiceRef,
  DocumentReference? notesheetRef,
  bool? readCaseworker,
  bool? readDd,
  bool? readDirector,
  bool? readFao,
  bool? readSc,
  DateTime? timeReadCw,
  DateTime? timeReadDd,
  DateTime? timeReadDirector,
  DateTime? timeReadFao,
  DateTime? timeReadSc,
  bool? readIde1,
  bool? readIdc2,
  bool? readUdc,
  DateTime? timeReadIdc1,
  DateTime? timeReadIdc2,
  DateTime? timeReadUdc,
  String? cwTitle,
  String? ddTitle,
  String? directorTitle,
  String? faoTitle,
  String? scTitle,
  String? accountantTitle,
  bool? readAccountant,
  DateTime? timeReadAccountant,
  String? vendorTitle,
  String? assistantTitle,
  bool? readAssistant,
  DateTime? timeReadAssistant,
  String? underSCTitle,
  bool? readUnderSC,
  DateTime? timeReadUnderSC,
  bool? isUnderSc,
  bool? readVendor,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Title': title,
      'Documentref': documentref,
      'Created': created,
      'adminref': adminref,
      'foa_ref': foaRef,
      'isdeputy': isdeputy,
      'isFoa': isFoa,
      'isDirector': isDirector,
      'isVendor': isVendor,
      'issecretary': issecretary,
      'isAccountant': isAccountant,
      'isldc1': isldc1,
      'isldc2': isldc2,
      'isudc': isudc,
      'assistantstate': assistantstate,
      'assistantdashboard': assistantdashboard,
      'isnew': isnew,
      'isCaseWorker': isCaseWorker,
      'read': read,
      'read_time': readTime,
      'invoice_ref': invoiceRef,
      'notesheet_ref': notesheetRef,
      'read_caseworker': readCaseworker,
      'read_dd': readDd,
      'read_director': readDirector,
      'read_fao': readFao,
      'read_sc': readSc,
      'time_read_cw': timeReadCw,
      'time_read_dd': timeReadDd,
      'time_read_director': timeReadDirector,
      'time_read_fao': timeReadFao,
      'time_read_sc': timeReadSc,
      'read_Ide1': readIde1,
      'read_Idc2': readIdc2,
      'read_udc': readUdc,
      'time_read_Idc1': timeReadIdc1,
      'time_read_Idc2': timeReadIdc2,
      'time_read_udc': timeReadUdc,
      'cw_title': cwTitle,
      'dd_title': ddTitle,
      'director_title': directorTitle,
      'fao_title': faoTitle,
      'sc_title': scTitle,
      'accountant_title': accountantTitle,
      'read_accountant': readAccountant,
      'time_read_accountant': timeReadAccountant,
      'vendor_title': vendorTitle,
      'assistant_title': assistantTitle,
      'read_assistant': readAssistant,
      'time_read_assistant': timeReadAssistant,
      'underSC_title': underSCTitle,
      'read_underSC': readUnderSC,
      'time_read_underSC': timeReadUnderSC,
      'isUnderSc': isUnderSc,
      'read_vendor': readVendor,
    }.withoutNulls,
  );

  return firestoreData;
}

class NotificationAdminRecordDocumentEquality
    implements Equality<NotificationAdminRecord> {
  const NotificationAdminRecordDocumentEquality();

  @override
  bool equals(NotificationAdminRecord? e1, NotificationAdminRecord? e2) {
    const listEquality = ListEquality();
    return e1?.title == e2?.title &&
        e1?.documentref == e2?.documentref &&
        e1?.created == e2?.created &&
        listEquality.equals(e1?.userref, e2?.userref) &&
        e1?.adminref == e2?.adminref &&
        e1?.foaRef == e2?.foaRef &&
        e1?.isdeputy == e2?.isdeputy &&
        e1?.isFoa == e2?.isFoa &&
        e1?.isDirector == e2?.isDirector &&
        e1?.isVendor == e2?.isVendor &&
        e1?.issecretary == e2?.issecretary &&
        e1?.isAccountant == e2?.isAccountant &&
        e1?.isldc1 == e2?.isldc1 &&
        e1?.isldc2 == e2?.isldc2 &&
        e1?.isudc == e2?.isudc &&
        e1?.assistantstate == e2?.assistantstate &&
        e1?.assistantdashboard == e2?.assistantdashboard &&
        e1?.isnew == e2?.isnew &&
        e1?.isCaseWorker == e2?.isCaseWorker &&
        e1?.read == e2?.read &&
        e1?.readTime == e2?.readTime &&
        e1?.invoiceRef == e2?.invoiceRef &&
        e1?.notesheetRef == e2?.notesheetRef &&
        e1?.readCaseworker == e2?.readCaseworker &&
        e1?.readDd == e2?.readDd &&
        e1?.readDirector == e2?.readDirector &&
        e1?.readFao == e2?.readFao &&
        e1?.readSc == e2?.readSc &&
        e1?.timeReadCw == e2?.timeReadCw &&
        e1?.timeReadDd == e2?.timeReadDd &&
        e1?.timeReadDirector == e2?.timeReadDirector &&
        e1?.timeReadFao == e2?.timeReadFao &&
        e1?.timeReadSc == e2?.timeReadSc &&
        e1?.readIde1 == e2?.readIde1 &&
        e1?.readIdc2 == e2?.readIdc2 &&
        e1?.readUdc == e2?.readUdc &&
        e1?.timeReadIdc1 == e2?.timeReadIdc1 &&
        e1?.timeReadIdc2 == e2?.timeReadIdc2 &&
        e1?.timeReadUdc == e2?.timeReadUdc &&
        e1?.cwTitle == e2?.cwTitle &&
        e1?.ddTitle == e2?.ddTitle &&
        e1?.directorTitle == e2?.directorTitle &&
        e1?.faoTitle == e2?.faoTitle &&
        e1?.scTitle == e2?.scTitle &&
        e1?.accountantTitle == e2?.accountantTitle &&
        e1?.readAccountant == e2?.readAccountant &&
        e1?.timeReadAccountant == e2?.timeReadAccountant &&
        e1?.vendorTitle == e2?.vendorTitle &&
        e1?.assistantTitle == e2?.assistantTitle &&
        e1?.readAssistant == e2?.readAssistant &&
        e1?.timeReadAssistant == e2?.timeReadAssistant &&
        listEquality.equals(e1?.timeRedVendor, e2?.timeRedVendor) &&
        e1?.underSCTitle == e2?.underSCTitle &&
        e1?.readUnderSC == e2?.readUnderSC &&
        e1?.timeReadUnderSC == e2?.timeReadUnderSC &&
        e1?.isUnderSc == e2?.isUnderSc &&
        e1?.readVendor == e2?.readVendor;
  }

  @override
  int hash(NotificationAdminRecord? e) => const ListEquality().hash([
        e?.title,
        e?.documentref,
        e?.created,
        e?.userref,
        e?.adminref,
        e?.foaRef,
        e?.isdeputy,
        e?.isFoa,
        e?.isDirector,
        e?.isVendor,
        e?.issecretary,
        e?.isAccountant,
        e?.isldc1,
        e?.isldc2,
        e?.isudc,
        e?.assistantstate,
        e?.assistantdashboard,
        e?.isnew,
        e?.isCaseWorker,
        e?.read,
        e?.readTime,
        e?.invoiceRef,
        e?.notesheetRef,
        e?.readCaseworker,
        e?.readDd,
        e?.readDirector,
        e?.readFao,
        e?.readSc,
        e?.timeReadCw,
        e?.timeReadDd,
        e?.timeReadDirector,
        e?.timeReadFao,
        e?.timeReadSc,
        e?.readIde1,
        e?.readIdc2,
        e?.readUdc,
        e?.timeReadIdc1,
        e?.timeReadIdc2,
        e?.timeReadUdc,
        e?.cwTitle,
        e?.ddTitle,
        e?.directorTitle,
        e?.faoTitle,
        e?.scTitle,
        e?.accountantTitle,
        e?.readAccountant,
        e?.timeReadAccountant,
        e?.vendorTitle,
        e?.assistantTitle,
        e?.readAssistant,
        e?.timeReadAssistant,
        e?.timeRedVendor,
        e?.underSCTitle,
        e?.readUnderSC,
        e?.timeReadUnderSC,
        e?.isUnderSc,
        e?.readVendor
      ]);

  @override
  bool isValidKey(Object? o) => o is NotificationAdminRecord;
}
