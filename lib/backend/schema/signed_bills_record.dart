import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SignedBillsRecord extends FirestoreRecord {
  SignedBillsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "billurl" field.
  String? _billurl;
  String get billurl => _billurl ?? '';
  bool hasBillurl() => _billurl != null;

  void _initializeFields() {
    _billurl = snapshotData['billurl'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('signedBills');

  static Stream<SignedBillsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SignedBillsRecord.fromSnapshot(s));

  static Future<SignedBillsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SignedBillsRecord.fromSnapshot(s));

  static SignedBillsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SignedBillsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SignedBillsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SignedBillsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SignedBillsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SignedBillsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSignedBillsRecordData({
  String? billurl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'billurl': billurl,
    }.withoutNulls,
  );

  return firestoreData;
}

class SignedBillsRecordDocumentEquality implements Equality<SignedBillsRecord> {
  const SignedBillsRecordDocumentEquality();

  @override
  bool equals(SignedBillsRecord? e1, SignedBillsRecord? e2) {
    return e1?.billurl == e2?.billurl;
  }

  @override
  int hash(SignedBillsRecord? e) => const ListEquality().hash([e?.billurl]);

  @override
  bool isValidKey(Object? o) => o is SignedBillsRecord;
}
