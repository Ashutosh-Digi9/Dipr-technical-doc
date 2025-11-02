import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start DiprEnhancements Live Group Code

class DiprEnhancementsLiveGroup {
  static String getBaseUrl() => 'https://dipr-arunachal-backend.vercel.app';
  static Map<String, String> headers = {};
  static AutomaticAllocationCall automaticAllocationCall =
      AutomaticAllocationCall();
}

class AutomaticAllocationCall {
  Future<ApiCallResponse> call({
    List<String>? documentIdsList,
    String? addressTo = '',
    String? to = '',
    String? advertisementNumber = '',
  }) async {
    final baseUrl = DiprEnhancementsLiveGroup.getBaseUrl();
    final documentIds = _serializeList(documentIdsList);

    final ffApiRequestBody = '''
{
  "documentIds": ${documentIds},
  "addressTo": "${escapeStringForJson(addressTo)}",
  "to": "${escapeStringForJson(to)}",
  "advertisementNumber": "${escapeStringForJson(advertisementNumber)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'automaticAllocation',
      apiUrl:
          '${baseUrl}/newsPaperJobAllocation/updateApproveCvAndTimeAllotment',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End DiprEnhancements Live Group Code

/// Start DiprEnhancements test Group Code

class DiprEnhancementsTestGroup {
  static String getBaseUrl() =>
      'https://dipr-arunachal-backend-l2qq.vercel.app';
  static Map<String, String> headers = {};
  static AutomaticAllocationTestCall automaticAllocationTestCall =
      AutomaticAllocationTestCall();
}

class AutomaticAllocationTestCall {
  Future<ApiCallResponse> call({
    List<String>? documentIdsList,
    String? addressTo = '',
    String? to = '',
    String? advertisementNumber = '',
  }) async {
    final baseUrl = DiprEnhancementsTestGroup.getBaseUrl();
    final documentIds = _serializeList(documentIdsList);

    final ffApiRequestBody = '''
{
  "documentIds": ${documentIds},
  "addressTo": "${escapeStringForJson(addressTo)}",
  "to": "${escapeStringForJson(to)}",
  "advertisementNumber": "${escapeStringForJson(advertisementNumber)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'automaticAllocationTest',
      apiUrl:
          '${baseUrl}/newsPaperJobAllocation/updateApproveCvAndTimeAllotment',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End DiprEnhancements test Group Code

class BillRaisedEmailCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? roNumber = '',
    String? vendorName = '',
    String? vendorContact = '',
    String? billAddress = '',
    String? billNumber = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "vendorName": "${vendorName}",
  "vendorContact": "${vendorContact}",
  "billAddress": "${billAddress}",
  "billNumber":"${billNumber}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'billRaisedEmail',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/bill-raised',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RoStatusEmailCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? roNumber = '',
    String? vendorName = '',
    String? vendorContact = '',
    String? result = '',
    String? resultComment = '',
    String? cc = '',
    String? addressTo = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "vendorName": "${vendorName}",
  "vendorContact": "${vendorContact}",
  "result": "${result}",
  "resultComment": "${resultComment}",
  "cc": "${cc}",
  "addressTo": "${addressTo}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'roStatusEmail',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/ro-status',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApprovalRequestEmailCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? roNumber = '',
    String? articleTitle = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "articleTitle": "${roNumber}"
 
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'approvalRequestEmail',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/approval-request',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ReleaseOrderEmailCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? roNumber = '',
    String? addressTo = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "addressTo": "${addressTo}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'releaseOrderEmail',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/release-order',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AcceptOrderCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? roNumber = '',
    String? result = '',
    String? resultComment = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "result": "${result}",
  "resultComment": "${resultComment}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'acceptOrder',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/accepting',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class VendorreplyCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? roNumber = '',
    String? vendorName = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "vendorName": "${vendorName}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'vendorreply',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/vendorreply',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class BillRaisedCtdCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? roNumber = '',
    String? vendorName = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "vendorName": "${vendorName}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'billRaisedCtd',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/billRaisedCtd',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AssistantBillCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? vendorName = '',
    String? vendorContact = '',
    String? roNumber = '',
    String? resultComment = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "vendorName": "${vendorName}",
  "vendorContact": "${vendorContact}",
  "roNumber": "${roNumber}",
  "resultComment": "${resultComment}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'assistantBill',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/assistantBill',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class NotesheetcreateCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? notesheetNumber = '',
    String? amount = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "notesheetNumber": "${notesheetNumber}",
  "amount": "${amount}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'notesheetcreate',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/notesheetcreate',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FaoNotesheetCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? notesheetNumber = '',
    String? amount = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "notesheetNumber": "${notesheetNumber}",
 
  "amount": "${amount}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'faoNotesheet',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/faoNotesheet',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DirectorNotesheetCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? notesheetNumber = '',
    String? amount = '',
    String? regardsFrom = '',
    String? addressTo = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "notesheetNumber": "${notesheetNumber}",
  "amount": "${amount}",
  "addressTo": "${addressTo}",
  "regardsFrom": "${regardsFrom}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'directorNotesheet',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/directorNotesheet',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SecretaryNotesheetCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? notesheetNumber = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "notesheetNumber": "${notesheetNumber}"

}''';
    return ApiManager.instance.makeApiCall(
      callName: 'secretaryNotesheet',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/secretaryNotesheet',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UploadSanctionCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? notesheetNumber = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "notesheetNumber": "${notesheetNumber}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'uploadSanction',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/uploadSanction',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApprovalSanctionCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? notesheetNumber = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "notesheetNumber": "${notesheetNumber}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'approvalSanction',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/approvalSanction',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApprovedTFaoCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? notesheetNumber = '',
    String? amount = '',
    String? cc = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "notesheetNumber": "${notesheetNumber}",
  "amount": "${amount}",
  "cc": "${cc}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'approvedTFao',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/approvedTFao',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApprovedTCaseCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? roNumber = '',
    String? vendorName = '',
    String? advertisementNumber = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "vendorName": "${vendorName}",
  "advertisementNumber": "${advertisementNumber}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'approvedTCase',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/approvedTCase',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApprovedTDdCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? roNumber = '',
    String? advertisementNumber = '',
    String? vendorName = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "vendorName": "${vendorName}",
  "advertisementNumber": "${advertisementNumber}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'approvedTDd',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/approvedTDd',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApprovedTDCaseCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? vendorName = '',
    String? roNumber = '',
    String? advertisementNumber = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "vendorName": "${vendorName}",
  "advertisementNumber": "${advertisementNumber}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'approvedTDCase',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/approvedTDCase',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class NotesheetRejectedCall {
  static Future<ApiCallResponse> call({
    String? addressTo = '',
    String? notesheetNumber = '',
    String? to = '',
    String? cc = '',
  }) async {
    final ffApiRequestBody = '''
{
  "addressTo": "${addressTo}",
  "notesheetNumber": "${notesheetNumber}",
  "to": "${to}",
  "cc": "${cc}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'notesheetRejected',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/notesheetRejected',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class InformDeptCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? advertisementNumber = '',
    String? cc = '',
    List<String>? listOfNewspapersList,
  }) async {
    final listOfNewspapers = _serializeList(listOfNewspapersList);

    final ffApiRequestBody = '''
{
  "to": "${to}",
  "advertisementNumber": "${advertisementNumber}",
  "cc": "${cc}",
  "listOfNewspapers": ${listOfNewspapers}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'informDept',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/informDept',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AcceptthreefiveCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? result = '',
    String? addressTo = '',
    String? notesheetNumber = '',
    String? cc = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "result": "${result}",
  "addressTo": "${addressTo}",
  "notesheetNumber": "${notesheetNumber}",
  "cc": "${cc}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'acceptthreefive',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/accept35',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class BillRejectDDCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? addressTo = '',
    String? roNumber = '',
    String? vendorName = '',
    String? vendorContact = '',
    String? reasonOfRejection = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "addressTo": "${addressTo}",
  "roNumber": "${roNumber}",
  "vendorName": "${vendorName}",
  "vendorContact": "${vendorContact}",
  "reasonOfRejection": "${reasonOfRejection}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'BillRejectDD',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/BillRejectDD',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class BillSendAgainDDCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? addressTo = '',
    String? roNumber = '',
    String? vendorName = '',
    String? vendorContact = '',
    String? reasonOfRejection = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "addressTo": "${addressTo}",
  "roNumber": "${roNumber}",
  "vendorName": "${vendorName}",
  "vendorContact": "${vendorContact}",
  "reasonOfRejection": "${reasonOfRejection}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'BillSendAgainDD',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/BillResubmittedDD',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class VendorStausDeptCall {
  static Future<ApiCallResponse> call({
    String? to = '',
    String? roNumber = '',
    String? vendorName = '',
    String? vendorContact = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${to}",
  "roNumber": "${roNumber}",
  "vendorName": "${vendorName}",
  "vendorContact": "${vendorContact}"

}''';
    return ApiManager.instance.makeApiCall(
      callName: 'VendorStausDept',
      apiUrl: 'https://nodemailer-henna.vercel.app/email/VendorStausDept',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
