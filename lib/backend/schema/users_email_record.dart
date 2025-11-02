import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersEmailRecord extends FirestoreRecord {
  UsersEmailRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "faoiprgmailcom" field.
  String? _faoiprgmailcom;
  String get faoiprgmailcom => _faoiprgmailcom ?? '';
  bool hasFaoiprgmailcom() => _faoiprgmailcom != null;

  // "technicalassistantadvtgmailcom" field.
  String? _technicalassistantadvtgmailcom;
  String get technicalassistantadvtgmailcom =>
      _technicalassistantadvtgmailcom ?? '';
  bool hasTechnicalassistantadvtgmailcom() =>
      _technicalassistantadvtgmailcom != null;

  // "diprarunaccgmailcom" field.
  String? _diprarunaccgmailcom;
  String get diprarunaccgmailcom => _diprarunaccgmailcom ?? '';
  bool hasDiprarunaccgmailcom() => _diprarunaccgmailcom != null;

  // "udciprgmailcom" field.
  String? _udciprgmailcom;
  String get udciprgmailcom => _udciprgmailcom ?? '';
  bool hasUdciprgmailcom() => _udciprgmailcom != null;

  // "diprarunsecretarygmailcom" field.
  String? _diprarunsecretarygmailcom;
  String get diprarunsecretarygmailcom => _diprarunsecretarygmailcom ?? '';
  bool hasDiprarunsecretarygmailcom() => _diprarunsecretarygmailcom != null;

  // "udc2iprgmailcom" field.
  String? _udc2iprgmailcom;
  String get udc2iprgmailcom => _udc2iprgmailcom ?? '';
  bool hasUdc2iprgmailcom() => _udc2iprgmailcom != null;

  // "Idciprarungmailcom" field.
  String? _idciprarungmailcom;
  String get idciprarungmailcom => _idciprarungmailcom ?? '';
  bool hasIdciprarungmailcom() => _idciprarungmailcom != null;

  // "ddipradvtgmailcom" field.
  String? _ddipradvtgmailcom;
  String get ddipradvtgmailcom => _ddipradvtgmailcom ?? '';
  bool hasDdipradvtgmailcom() => _ddipradvtgmailcom != null;

  // "dyauniprgmailcom" field.
  String? _dyauniprgmailcom;
  String get dyauniprgmailcom => _dyauniprgmailcom ?? '';
  bool hasDyauniprgmailcom() => _dyauniprgmailcom != null;

  // "undersecretaryiprgmailcom" field.
  String? _undersecretaryiprgmailcom;
  String get undersecretaryiprgmailcom => _undersecretaryiprgmailcom ?? '';
  bool hasUndersecretaryiprgmailcom() => _undersecretaryiprgmailcom != null;

  void _initializeFields() {
    _faoiprgmailcom = snapshotData['faoiprgmailcom'] as String?;
    _technicalassistantadvtgmailcom =
        snapshotData['technicalassistantadvtgmailcom'] as String?;
    _diprarunaccgmailcom = snapshotData['diprarunaccgmailcom'] as String?;
    _udciprgmailcom = snapshotData['udciprgmailcom'] as String?;
    _diprarunsecretarygmailcom =
        snapshotData['diprarunsecretarygmailcom'] as String?;
    _udc2iprgmailcom = snapshotData['udc2iprgmailcom'] as String?;
    _idciprarungmailcom = snapshotData['Idciprarungmailcom'] as String?;
    _ddipradvtgmailcom = snapshotData['ddipradvtgmailcom'] as String?;
    _dyauniprgmailcom = snapshotData['dyauniprgmailcom'] as String?;
    _undersecretaryiprgmailcom =
        snapshotData['undersecretaryiprgmailcom'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('UsersEmail');

  static Stream<UsersEmailRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersEmailRecord.fromSnapshot(s));

  static Future<UsersEmailRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersEmailRecord.fromSnapshot(s));

  static UsersEmailRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UsersEmailRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersEmailRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersEmailRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersEmailRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersEmailRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersEmailRecordData({
  String? faoiprgmailcom,
  String? technicalassistantadvtgmailcom,
  String? diprarunaccgmailcom,
  String? udciprgmailcom,
  String? diprarunsecretarygmailcom,
  String? udc2iprgmailcom,
  String? idciprarungmailcom,
  String? ddipradvtgmailcom,
  String? dyauniprgmailcom,
  String? undersecretaryiprgmailcom,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'faoiprgmailcom': faoiprgmailcom,
      'technicalassistantadvtgmailcom': technicalassistantadvtgmailcom,
      'diprarunaccgmailcom': diprarunaccgmailcom,
      'udciprgmailcom': udciprgmailcom,
      'diprarunsecretarygmailcom': diprarunsecretarygmailcom,
      'udc2iprgmailcom': udc2iprgmailcom,
      'Idciprarungmailcom': idciprarungmailcom,
      'ddipradvtgmailcom': ddipradvtgmailcom,
      'dyauniprgmailcom': dyauniprgmailcom,
      'undersecretaryiprgmailcom': undersecretaryiprgmailcom,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersEmailRecordDocumentEquality implements Equality<UsersEmailRecord> {
  const UsersEmailRecordDocumentEquality();

  @override
  bool equals(UsersEmailRecord? e1, UsersEmailRecord? e2) {
    return e1?.faoiprgmailcom == e2?.faoiprgmailcom &&
        e1?.technicalassistantadvtgmailcom ==
            e2?.technicalassistantadvtgmailcom &&
        e1?.diprarunaccgmailcom == e2?.diprarunaccgmailcom &&
        e1?.udciprgmailcom == e2?.udciprgmailcom &&
        e1?.diprarunsecretarygmailcom == e2?.diprarunsecretarygmailcom &&
        e1?.udc2iprgmailcom == e2?.udc2iprgmailcom &&
        e1?.idciprarungmailcom == e2?.idciprarungmailcom &&
        e1?.ddipradvtgmailcom == e2?.ddipradvtgmailcom &&
        e1?.dyauniprgmailcom == e2?.dyauniprgmailcom &&
        e1?.undersecretaryiprgmailcom == e2?.undersecretaryiprgmailcom;
  }

  @override
  int hash(UsersEmailRecord? e) => const ListEquality().hash([
        e?.faoiprgmailcom,
        e?.technicalassistantadvtgmailcom,
        e?.diprarunaccgmailcom,
        e?.udciprgmailcom,
        e?.diprarunsecretarygmailcom,
        e?.udc2iprgmailcom,
        e?.idciprarungmailcom,
        e?.ddipradvtgmailcom,
        e?.dyauniprgmailcom,
        e?.undersecretaryiprgmailcom
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersEmailRecord;
}
