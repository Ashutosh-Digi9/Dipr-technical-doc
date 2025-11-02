// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ReadVendorsStruct extends FFFirebaseStruct {
  ReadVendorsStruct({
    DocumentReference? vendorRef,
    DateTime? readTime,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _vendorRef = vendorRef,
        _readTime = readTime,
        super(firestoreUtilData);

  // "vendor_ref" field.
  DocumentReference? _vendorRef;
  DocumentReference? get vendorRef => _vendorRef;
  set vendorRef(DocumentReference? val) => _vendorRef = val;

  bool hasVendorRef() => _vendorRef != null;

  // "read_time" field.
  DateTime? _readTime;
  DateTime? get readTime => _readTime;
  set readTime(DateTime? val) => _readTime = val;

  bool hasReadTime() => _readTime != null;

  static ReadVendorsStruct fromMap(Map<String, dynamic> data) =>
      ReadVendorsStruct(
        vendorRef: data['vendor_ref'] as DocumentReference?,
        readTime: data['read_time'] as DateTime?,
      );

  static ReadVendorsStruct? maybeFromMap(dynamic data) => data is Map
      ? ReadVendorsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'vendor_ref': _vendorRef,
        'read_time': _readTime,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'vendor_ref': serializeParam(
          _vendorRef,
          ParamType.DocumentReference,
        ),
        'read_time': serializeParam(
          _readTime,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static ReadVendorsStruct fromSerializableMap(Map<String, dynamic> data) =>
      ReadVendorsStruct(
        vendorRef: deserializeParam(
          data['vendor_ref'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['Users'],
        ),
        readTime: deserializeParam(
          data['read_time'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'ReadVendorsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ReadVendorsStruct &&
        vendorRef == other.vendorRef &&
        readTime == other.readTime;
  }

  @override
  int get hashCode => const ListEquality().hash([vendorRef, readTime]);
}

ReadVendorsStruct createReadVendorsStruct({
  DocumentReference? vendorRef,
  DateTime? readTime,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ReadVendorsStruct(
      vendorRef: vendorRef,
      readTime: readTime,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ReadVendorsStruct? updateReadVendorsStruct(
  ReadVendorsStruct? readVendors, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    readVendors
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addReadVendorsStructData(
  Map<String, dynamic> firestoreData,
  ReadVendorsStruct? readVendors,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (readVendors == null) {
    return;
  }
  if (readVendors.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && readVendors.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final readVendorsData =
      getReadVendorsFirestoreData(readVendors, forFieldValue);
  final nestedData =
      readVendorsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = readVendors.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getReadVendorsFirestoreData(
  ReadVendorsStruct? readVendors, [
  bool forFieldValue = false,
]) {
  if (readVendors == null) {
    return {};
  }
  final firestoreData = mapToFirestore(readVendors.toMap());

  // Add any Firestore field values
  readVendors.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getReadVendorsListFirestoreData(
  List<ReadVendorsStruct>? readVendorss,
) =>
    readVendorss?.map((e) => getReadVendorsFirestoreData(e, true)).toList() ??
    [];
