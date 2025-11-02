import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DeleteaccountrequestRecord extends FirestoreRecord {
  DeleteaccountrequestRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "reason" field.
  String? _reason;
  String get reason => _reason ?? '';
  bool hasReason() => _reason != null;

  // "userref" field.
  DocumentReference? _userref;
  DocumentReference? get userref => _userref;
  bool hasUserref() => _userref != null;

  void _initializeFields() {
    _date = snapshotData['date'] as DateTime?;
    _reason = snapshotData['reason'] as String?;
    _userref = snapshotData['userref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('deleteaccountrequest');

  static Stream<DeleteaccountrequestRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => DeleteaccountrequestRecord.fromSnapshot(s));

  static Future<DeleteaccountrequestRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => DeleteaccountrequestRecord.fromSnapshot(s));

  static DeleteaccountrequestRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DeleteaccountrequestRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DeleteaccountrequestRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DeleteaccountrequestRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DeleteaccountrequestRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DeleteaccountrequestRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDeleteaccountrequestRecordData({
  DateTime? date,
  String? reason,
  DocumentReference? userref,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'date': date,
      'reason': reason,
      'userref': userref,
    }.withoutNulls,
  );

  return firestoreData;
}

class DeleteaccountrequestRecordDocumentEquality
    implements Equality<DeleteaccountrequestRecord> {
  const DeleteaccountrequestRecordDocumentEquality();

  @override
  bool equals(DeleteaccountrequestRecord? e1, DeleteaccountrequestRecord? e2) {
    return e1?.date == e2?.date &&
        e1?.reason == e2?.reason &&
        e1?.userref == e2?.userref;
  }

  @override
  int hash(DeleteaccountrequestRecord? e) =>
      const ListEquality().hash([e?.date, e?.reason, e?.userref]);

  @override
  bool isValidKey(Object? o) => o is DeleteaccountrequestRecord;
}
