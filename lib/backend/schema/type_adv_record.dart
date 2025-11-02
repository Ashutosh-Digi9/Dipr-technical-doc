import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TypeAdvRecord extends FirestoreRecord {
  TypeAdvRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "typeAdv" field.
  List<String>? _typeAdv;
  List<String> get typeAdv => _typeAdv ?? const [];
  bool hasTypeAdv() => _typeAdv != null;

  void _initializeFields() {
    _typeAdv = getDataList(snapshotData['typeAdv']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('typeAdv');

  static Stream<TypeAdvRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TypeAdvRecord.fromSnapshot(s));

  static Future<TypeAdvRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TypeAdvRecord.fromSnapshot(s));

  static TypeAdvRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TypeAdvRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TypeAdvRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TypeAdvRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TypeAdvRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TypeAdvRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTypeAdvRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class TypeAdvRecordDocumentEquality implements Equality<TypeAdvRecord> {
  const TypeAdvRecordDocumentEquality();

  @override
  bool equals(TypeAdvRecord? e1, TypeAdvRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(e1?.typeAdv, e2?.typeAdv);
  }

  @override
  int hash(TypeAdvRecord? e) => const ListEquality().hash([e?.typeAdv]);

  @override
  bool isValidKey(Object? o) => o is TypeAdvRecord;
}
