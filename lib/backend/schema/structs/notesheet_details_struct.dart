// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class NotesheetDetailsStruct extends FFFirebaseStruct {
  NotesheetDetailsStruct({
    String? userrole,
    DateTime? createddate,
    String? feedback,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _userrole = userrole,
        _createddate = createddate,
        _feedback = feedback,
        super(firestoreUtilData);

  // "userrole" field.
  String? _userrole;
  String get userrole => _userrole ?? '';
  set userrole(String? val) => _userrole = val;

  bool hasUserrole() => _userrole != null;

  // "createddate" field.
  DateTime? _createddate;
  DateTime? get createddate => _createddate;
  set createddate(DateTime? val) => _createddate = val;

  bool hasCreateddate() => _createddate != null;

  // "feedback" field.
  String? _feedback;
  String get feedback => _feedback ?? '';
  set feedback(String? val) => _feedback = val;

  bool hasFeedback() => _feedback != null;

  static NotesheetDetailsStruct fromMap(Map<String, dynamic> data) =>
      NotesheetDetailsStruct(
        userrole: data['userrole'] as String?,
        createddate: data['createddate'] as DateTime?,
        feedback: data['feedback'] as String?,
      );

  static NotesheetDetailsStruct? maybeFromMap(dynamic data) => data is Map
      ? NotesheetDetailsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'userrole': _userrole,
        'createddate': _createddate,
        'feedback': _feedback,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'userrole': serializeParam(
          _userrole,
          ParamType.String,
        ),
        'createddate': serializeParam(
          _createddate,
          ParamType.DateTime,
        ),
        'feedback': serializeParam(
          _feedback,
          ParamType.String,
        ),
      }.withoutNulls;

  static NotesheetDetailsStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      NotesheetDetailsStruct(
        userrole: deserializeParam(
          data['userrole'],
          ParamType.String,
          false,
        ),
        createddate: deserializeParam(
          data['createddate'],
          ParamType.DateTime,
          false,
        ),
        feedback: deserializeParam(
          data['feedback'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'NotesheetDetailsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is NotesheetDetailsStruct &&
        userrole == other.userrole &&
        createddate == other.createddate &&
        feedback == other.feedback;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([userrole, createddate, feedback]);
}

NotesheetDetailsStruct createNotesheetDetailsStruct({
  String? userrole,
  DateTime? createddate,
  String? feedback,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    NotesheetDetailsStruct(
      userrole: userrole,
      createddate: createddate,
      feedback: feedback,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

NotesheetDetailsStruct? updateNotesheetDetailsStruct(
  NotesheetDetailsStruct? notesheetDetails, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    notesheetDetails
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addNotesheetDetailsStructData(
  Map<String, dynamic> firestoreData,
  NotesheetDetailsStruct? notesheetDetails,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (notesheetDetails == null) {
    return;
  }
  if (notesheetDetails.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && notesheetDetails.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final notesheetDetailsData =
      getNotesheetDetailsFirestoreData(notesheetDetails, forFieldValue);
  final nestedData =
      notesheetDetailsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = notesheetDetails.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getNotesheetDetailsFirestoreData(
  NotesheetDetailsStruct? notesheetDetails, [
  bool forFieldValue = false,
]) {
  if (notesheetDetails == null) {
    return {};
  }
  final firestoreData = mapToFirestore(notesheetDetails.toMap());

  // Add any Firestore field values
  notesheetDetails.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getNotesheetDetailsListFirestoreData(
  List<NotesheetDetailsStruct>? notesheetDetailss,
) =>
    notesheetDetailss
        ?.map((e) => getNotesheetDetailsFirestoreData(e, true))
        .toList() ??
    [];
