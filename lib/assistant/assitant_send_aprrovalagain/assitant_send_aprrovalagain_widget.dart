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
import 'assitant_send_aprrovalagain_model.dart';
export 'assitant_send_aprrovalagain_model.dart';

class AssitantSendAprrovalagainWidget extends StatefulWidget {
  const AssitantSendAprrovalagainWidget({
    super.key,
    required this.aprroveref,
  });

  final DocumentReference? aprroveref;

  @override
  State<AssitantSendAprrovalagainWidget> createState() =>
      _AssitantSendAprrovalagainWidgetState();
}

class _AssitantSendAprrovalagainWidgetState
    extends State<AssitantSendAprrovalagainWidget> {
  late AssitantSendAprrovalagainModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AssitantSendAprrovalagainModel());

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
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
      child: StreamBuilder<ApprovedAddRecord>(
        stream: ApprovedAddRecord.getDocument(widget.aprroveref!),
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

          final containerApprovedAddRecord = snapshot.data!;

          return Container(
            width: MediaQuery.sizeOf(context).width * 0.989,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              border: Border.all(
                color: FlutterFlowTheme.of(context).primary,
              ),
            ),
            child: StreamBuilder<List<BugdetDetailsRecord>>(
              stream: queryBugdetDetailsRecord(
                queryBuilder: (bugdetDetailsRecord) =>
                    bugdetDetailsRecord.where(
                  'approvedRef',
                  isEqualTo: widget.aprroveref,
                ),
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
                List<BugdetDetailsRecord> formBugdetDetailsRecordList =
                    snapshot.data!;
                final formBugdetDetailsRecord =
                    formBugdetDetailsRecordList.isNotEmpty
                        ? formBugdetDetailsRecordList.first
                        : null;

                return Form(
                  key: _model.formKey,
                  autovalidateMode: AutovalidateMode.disabled,
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(15.0),
                          child: Text(
                            'Add Notes',
                            style: FlutterFlowTheme.of(context)
                                .labelLarge
                                .override(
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
                          padding: EdgeInsetsDirectional.fromSTEB(
                              8.0, 0.0, 8.0, 0.0),
                          child: TextFormField(
                            controller: _model.textController,
                            focusNode: _model.textFieldFocusNode,
                            autofocus: false,
                            obscureText: false,
                            decoration: InputDecoration(
                              labelStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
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
                              hintText: 'Add your notes here...',
                              hintStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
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
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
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
                            validator: _model.textControllerValidator
                                .asValidator(context),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 25.0, 0.0, 0.0),
                          child: Row(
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
                                    final buttonAdmindataRecord =
                                        buttonAdmindataRecordList.isNotEmpty
                                            ? buttonAdmindataRecordList.first
                                            : null;

                                    return FFButtonWidget(
                                      onPressed: () async {
                                        if (_model.formKey.currentState ==
                                                null ||
                                            !_model.formKey.currentState!
                                                .validate()) {
                                          return;
                                        }

                                        await buttonAdmindataRecord!.reference
                                            .update(createAdmindataRecordData(
                                          budget: functions.addamount(
                                              buttonAdmindataRecord.budget,
                                              functions.addAmount(
                                                  containerApprovedAddRecord
                                                      .adddata
                                                      .toList())),
                                        ));

                                        await containerApprovedAddRecord
                                            .reference
                                            .update(createApprovedAddRecordData(
                                          deputyStatus: 0,
                                          isaprroved: false,
                                          directorStatus: 10,
                                          faoStatus: 10,
                                          statusSecretary: 10,
                                          assitantStattus: 3,
                                          assitantFeedback:
                                              _model.textController.text,
                                          dateTimeAssistant:
                                              getCurrentTimestamp,
                                          feedbackDeputy: '',
                                          feedbackDirector: '',
                                          feedbackFao: '',
                                          feedbacksc: '',
                                          statusUnderSecretary: 10,
                                          feedbackUnderSecretary: '',
                                          totalAmount: functions.addAmount(
                                              containerApprovedAddRecord.adddata
                                                  .toList()),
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
                                                  containerApprovedAddRecord
                                                      .reference,
                                              assistantTitle:
                                                  ' A new Notesheet ( Notesheet no : ${containerApprovedAddRecord.notesheetString} ) has been approved with feedback \"${_model.textController.text} \" ( Rs : ${containerApprovedAddRecord.totalAmount.toString()}) and submitted to Deputy Director for  approval.',
                                              readAssistant: false,
                                              isdeputy: true,
                                              readDd: false,
                                              ddTitle:
                                                  ' A new Notesheet ( Notesheet no : ${containerApprovedAddRecord.notesheetString} ) has been approved by ${currentUserDisplayName} with feedback \"${_model.textController.text}\" ( Rs : ${containerApprovedAddRecord.totalAmount.toString()}) and submitted for your approval. Please review and take necessary action.',
                                            ));

                                        await formBugdetDetailsRecord!.reference
                                            .update(
                                                createBugdetDetailsRecordData(
                                          amountDeducted:
                                              containerApprovedAddRecord
                                                  .totalAmount,
                                        ));
                                        await NotesheetcreateCall.call(
                                          to: 'ddipradvt@gmail.com',
                                          notesheetNumber:
                                              containerApprovedAddRecord
                                                  .notesheetString,
                                          amount: containerApprovedAddRecord
                                              .totalAmount
                                              .toString(),
                                        );

                                        context.pushNamed(
                                          AssistantDashboardWidget.routeName,
                                          queryParameters: {
                                            'useref': serializeParam(
                                              containerApprovedAddRecord
                                                  .userref,
                                              ParamType.DocumentReference,
                                            ),
                                          }.withoutNulls,
                                        );

                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Notesheet has been sent for approval again',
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
                                      },
                                      text: 'Add ',
                                      options: FFButtonOptions(
                                        width: 100.0,
                                        height: 60.0,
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
                                        borderRadius:
                                            BorderRadius.circular(0.0),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
