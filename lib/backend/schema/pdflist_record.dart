import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PdflistRecord extends FirestoreRecord {
  PdflistRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "pdfurl" field.
  String? _pdfurl;
  String get pdfurl => _pdfurl ?? '';
  bool hasPdfurl() => _pdfurl != null;

  void _initializeFields() {
    _pdfurl = snapshotData['pdfurl'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pdflist');

  static Stream<PdflistRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PdflistRecord.fromSnapshot(s));

  static Future<PdflistRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PdflistRecord.fromSnapshot(s));

  static PdflistRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PdflistRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PdflistRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PdflistRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PdflistRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PdflistRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPdflistRecordData({
  String? pdfurl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'pdfurl': pdfurl,
    }.withoutNulls,
  );

  return firestoreData;
}

class PdflistRecordDocumentEquality implements Equality<PdflistRecord> {
  const PdflistRecordDocumentEquality();

  @override
  bool equals(PdflistRecord? e1, PdflistRecord? e2) {
    return e1?.pdfurl == e2?.pdfurl;
  }

  @override
  int hash(PdflistRecord? e) => const ListEquality().hash([e?.pdfurl]);

  @override
  bool isValidKey(Object? o) => o is PdflistRecord;
}
