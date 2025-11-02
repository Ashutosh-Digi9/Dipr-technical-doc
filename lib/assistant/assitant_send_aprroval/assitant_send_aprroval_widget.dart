import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'assitant_send_aprroval_model.dart';
export 'assitant_send_aprroval_model.dart';

class AssitantSendAprrovalWidget extends StatefulWidget {
  const AssitantSendAprrovalWidget({
    super.key,
    required this.userrerf,
    required this.approved,
    required this.totalamount,
  });

  final DocumentReference? userrerf;
  final ListofapprovedStruct? approved;
  final double? totalamount;

  @override
  State<AssitantSendAprrovalWidget> createState() =>
      _AssitantSendAprrovalWidgetState();
}

class _AssitantSendAprrovalWidgetState
    extends State<AssitantSendAprrovalWidget> {
  late AssitantSendAprrovalModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AssitantSendAprrovalModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
      child: StreamBuilder<UsersRecord>(
        stream: UsersRecord.getDocument(widget.userrerf!),
        builder: (context, snapshot) {
          // Customize what your widget looks like when it's loading.
          if (!snapshot.hasData) {
            return Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: SpinKitFadingGrid(
                  color: FlutterFlowTheme.of(context).primary,
                  size: 50.0,
                ),
              ),
            );
          }

          final containerUsersRecord = snapshot.data!;

          return Container(
            width: MediaQuery.sizeOf(context).width * 0.989,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              border: Border.all(
                color: FlutterFlowTheme.of(context).primary,
              ),
            ),
            child: Form(
              key: _model.formKey,
              autovalidateMode: AutovalidateMode.disabled,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: EdgeInsets.all(15.0),
                    child: Text(
                      'Add Notes',
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.spectral(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
                    child: TextFormField(
                      controller: _model.textController,
                      focusNode: _model.textFieldFocusNode,
                      autofocus: false,
                      obscureText: false,
                      decoration: InputDecoration(
                        labelStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.spectral(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF999999),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                        hintText: 'Please add your notes ..',
                        hintStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.spectral(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF999999),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).tertiary,
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).primary,
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.spectral(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                      maxLines: 6,
                      validator:
                          _model.textControllerValidator.asValidator(context),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 25.0, 0.0, 0.0),
                    child: StreamBuilder<List<UsersEmailRecord>>(
                      stream: queryUsersEmailRecord(
                        singleRecord: true,
                      ),
                      builder: (context, snapshot) {
                        // Customize what your widget looks like when it's loading.
                        if (!snapshot.hasData) {
                          return Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: SpinKitFadingGrid(
                                color: FlutterFlowTheme.of(context).primary,
                                size: 50.0,
                              ),
                            ),
                          );
                        }
                        List<UsersEmailRecord> rowUsersEmailRecordList =
                            snapshot.data!;
                        final rowUsersEmailRecord =
                            rowUsersEmailRecordList.isNotEmpty
                                ? rowUsersEmailRecordList.first
                                : null;

                        return Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: StreamBuilder<List<AdmindataRecord>>(
                                stream: queryAdmindataRecord(
                                  singleRecord: true,
                                ),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 50.0,
                                        height: 50.0,
                                        child: SpinKitFadingGrid(
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 50.0,
                                        ),
                                      ),
                                    );
                                  }
                                  List<AdmindataRecord>
                                      buttonAdmindataRecordList =
                                      snapshot.data!;
                                  // Return an empty Container when the item does not exist.
                                  if (snapshot.data!.isEmpty) {
                                    return Container();
                                  }
                                  final buttonAdmindataRecord =
                                      buttonAdmindataRecordList.isNotEmpty
                                          ? buttonAdmindataRecordList.first
                                          : null;

                                  return FFButtonWidget(
                                    onPressed: () async {
                                      if (_model.formKey.currentState == null ||
                                          !_model.formKey.currentState!
                                              .validate()) {
                                        return;
                                      }

                                      await buttonAdmindataRecord!.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'notesheetno':
                                                FieldValue.increment(1),
                                          },
                                        ),
                                      });

                                      var approvedAddRecordReference =
                                          ApprovedAddRecord.collection.doc();
                                      await approvedAddRecordReference.set({
                                        ...createApprovedAddRecordData(
                                          deputyStatus: 0,
                                          assitantStattus: 3,
                                          assitantFeedback:
                                              _model.textController.text,
                                          totalAmount: widget.totalamount,
                                          ispending: true,
                                          dateofAproval: getCurrentTimestamp,
                                          division: valueOrDefault<int>(
                                            () {
                                              if (valueOrDefault<bool>(
                                                  currentUserDocument?.isLdc1,
                                                  false)) {
                                                return 1;
                                              } else if (valueOrDefault<bool>(
                                                  currentUserDocument?.isLdc2,
                                                  false)) {
                                                return 2;
                                              } else {
                                                return 3;
                                              }
                                            }(),
                                            0,
                                          ),
                                          notesheetString:
                                              'NS/DIPR-${buttonAdmindataRecord.notesheetno.toString()}',
                                          directorStatus: 10,
                                          faoStatus: 10,
                                          statusSecretary: 10,
                                          dateTimeAssistant:
                                              getCurrentTimestamp,
                                          userref: widget.userrerf,
                                          statusUnderSecretary: 10,
                                        ),
                                        ...mapToFirestore(
                                          {
                                            'adddata':
                                                getListofapprovedListFirestoreData(
                                              (currentUserDocument?.approvedlist
                                                          .toList() ??
                                                      [])
                                                  .where((e) =>
                                                      e.userrerf ==
                                                      widget.userrerf)
                                                  .toList(),
                                            ),
                                            'notesheetdetails': [
                                              getNotesheetDetailsFirestoreData(
                                                updateNotesheetDetailsStruct(
                                                  NotesheetDetailsStruct(
                                                    userrole:
                                                        currentUserDisplayName,
                                                    createddate:
                                                        getCurrentTimestamp,
                                                    feedback: _model
                                                        .textController.text,
                                                  ),
                                                  clearUnsetFields: false,
                                                  create: true,
                                                ),
                                                true,
                                              )
                                            ],
                                          },
                                        ),
                                      });
                                      _model.aprrovedData = ApprovedAddRecord
                                          .getDocumentFromData({
                                        ...createApprovedAddRecordData(
                                          deputyStatus: 0,
                                          assitantStattus: 3,
                                          assitantFeedback:
                                              _model.textController.text,
                                          totalAmount: widget.totalamount,
                                          ispending: true,
                                          dateofAproval: getCurrentTimestamp,
                                          division: valueOrDefault<int>(
                                            () {
                                              if (valueOrDefault<bool>(
                                                  currentUserDocument?.isLdc1,
                                                  false)) {
                                                return 1;
                                              } else if (valueOrDefault<bool>(
                                                  currentUserDocument?.isLdc2,
                                                  false)) {
                                                return 2;
                                              } else {
                                                return 3;
                                              }
                                            }(),
                                            0,
                                          ),
                                          notesheetString:
                                              'NS/DIPR-${buttonAdmindataRecord.notesheetno.toString()}',
                                          directorStatus: 10,
                                          faoStatus: 10,
                                          statusSecretary: 10,
                                          dateTimeAssistant:
                                              getCurrentTimestamp,
                                          userref: widget.userrerf,
                                          statusUnderSecretary: 10,
                                        ),
                                        ...mapToFirestore(
                                          {
                                            'adddata':
                                                getListofapprovedListFirestoreData(
                                              (currentUserDocument?.approvedlist
                                                          .toList() ??
                                                      [])
                                                  .where((e) =>
                                                      e.userrerf ==
                                                      widget.userrerf)
                                                  .toList(),
                                            ),
                                            'notesheetdetails': [
                                              getNotesheetDetailsFirestoreData(
                                                updateNotesheetDetailsStruct(
                                                  NotesheetDetailsStruct(
                                                    userrole:
                                                        currentUserDisplayName,
                                                    createddate:
                                                        getCurrentTimestamp,
                                                    feedback: _model
                                                        .textController.text,
                                                  ),
                                                  clearUnsetFields: false,
                                                  create: true,
                                                ),
                                                true,
                                              )
                                            ],
                                          },
                                        ),
                                      }, approvedAddRecordReference);

                                      await BugdetDetailsRecord.collection
                                          .doc()
                                          .set(createBugdetDetailsRecordData(
                                            amountDeducted: _model
                                                .aprrovedData?.totalAmount,
                                            date: getCurrentTimestamp,
                                            invoiceRoNumber: _model
                                                .aprrovedData?.notesheetString,
                                            invoice: () {
                                              if (valueOrDefault<bool>(
                                                  currentUserDocument?.isLdc1,
                                                  false)) {
                                                return 'UDC - 2';
                                              } else if (valueOrDefault<bool>(
                                                  currentUserDocument?.isLdc2,
                                                  false)) {
                                                return 'LDC - 1';
                                              } else {
                                                return 'UDC - 1';
                                              }
                                            }(),
                                            total:
                                                buttonAdmindataRecord.budget,
                                            remaining: functions.subtractBudget(
                                                buttonAdmindataRecord.budget,
                                                valueOrDefault<double>(
                                                  functions.addAmount(
                                                      (currentUserDocument
                                                                  ?.approvedlist
                                                                  .toList() ??
                                                              [])
                                                          .where((e) =>
                                                              e.userrerf ==
                                                              widget.userrerf)
                                                          .toList()),
                                                  0.0,
                                                )),
                                            approvedRef:
                                                _model.aprrovedData?.reference,
                                          ));

                                      await NotificationAdminRecord.collection
                                          .doc()
                                          .set(
                                              createNotificationAdminRecordData(
                                            created: getCurrentTimestamp,
                                            assistantstate: () {
                                              if (valueOrDefault<bool>(
                                                  currentUserDocument?.isLdc1,
                                                  false)) {
                                                return 2;
                                              } else if (valueOrDefault<bool>(
                                                  currentUserDocument?.isLdc2,
                                                  false)) {
                                                return 3;
                                              } else {
                                                return 1;
                                              }
                                            }(),
                                            assistantdashboard: true,
                                            notesheetRef:
                                                _model.aprrovedData?.reference,
                                            assistantTitle:
                                                ' A new Notesheet ( Notesheet no : ${_model.aprrovedData?.notesheetString} ) has been approved with feedback \"${_model.textController.text} \" ( Rs : ${_model.aprrovedData?.totalAmount.toString()}) and submitted to Deputy Director for  approval.',
                                            readAssistant: false,
                                            isdeputy: true,
                                            readDd: false,
                                            ddTitle:
                                                ' A new Notesheet ( Notesheet no : ${_model.aprrovedData?.notesheetString} ) has been approved by ${currentUserDisplayName} with feedback \"${_model.textController.text}\" ( Rs : ${_model.aprrovedData?.totalAmount.toString()}) and submitted for your approval. Please review and take necessary action.',
                                          ));
                                      await NotesheetcreateCall.call(
                                        to: rowUsersEmailRecord
                                            ?.ddipradvtgmailcom,
                                        notesheetNumber: _model
                                            .aprrovedData?.notesheetString,
                                        amount: _model.aprrovedData?.totalAmount
                                            .toString(),
                                      );

                                      FFAppState()
                                          .testlist = (currentUserDocument
                                                  ?.approvedlist
                                                  .toList() ??
                                              [])
                                          .where((e) =>
                                              e.userrerf != widget.userrerf)
                                          .toList()
                                          .cast<ListofapprovedStruct>();
                                      safeSetState(() {});

                                      await currentUserReference!.update({
                                        ...mapToFirestore(
                                          {
                                            'approvedlist':
                                                getListofapprovedListFirestoreData(
                                              FFAppState().testlist,
                                            ),
                                          },
                                        ),
                                      });
                                      FFAppState().testlist = [];
                                      safeSetState(() {});
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Notesheet has been created..',
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                        ),
                                      );

                                      context.pushNamed(
                                          ClerkDashboardWidget.routeName);

                                      safeSetState(() {});
                                    },
                                    text: 'Add ',
                                    options: FFButtonOptions(
                                      width: 150.0,
                                      height: 50.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24.0, 0.0, 24.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: Color(0xFF60E44B),
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .override(
                                            font: GoogleFonts.spectral(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                            ),
                                            fontSize: 24.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                      elevation: 3.0,
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(0.0),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
