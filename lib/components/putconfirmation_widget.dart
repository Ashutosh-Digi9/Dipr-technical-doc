import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/loadingindicator_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'putconfirmation_model.dart';
export 'putconfirmation_model.dart';

class PutconfirmationWidget extends StatefulWidget {
  const PutconfirmationWidget({
    super.key,
    required this.adsref,
    required this.invoicref,
  });

  final DocumentReference? adsref;
  final DocumentReference? invoicref;

  @override
  State<PutconfirmationWidget> createState() => _PutconfirmationWidgetState();
}

class _PutconfirmationWidgetState extends State<PutconfirmationWidget> {
  late PutconfirmationModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PutconfirmationModel());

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

    return StreamBuilder<InvoiceRequestRecord>(
      stream: InvoiceRequestRecord.getDocument(widget.invoicref!),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Center(
            child: Container(
              width: 200.0,
              height: 200.0,
              child: LoadingindicatorWidget(),
            ),
          );
        }

        final bottomSheetEditInvoiceRequestRecord = snapshot.data!;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            boxShadow: [
              BoxShadow(
                blurRadius: 5.0,
                color: FlutterFlowTheme.of(context).primary,
                offset: Offset(
                  0.0,
                  -3.0,
                ),
              )
            ],
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Please select the option below',
                  style: FlutterFlowTheme.of(context).headlineSmall.override(
                        font: GoogleFonts.spectral(
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineSmall
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineSmall
                            .fontStyle,
                      ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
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
                      List<UsersEmailRecord> buttonUsersEmailRecordList =
                          snapshot.data!;
                      final buttonUsersEmailRecord =
                          buttonUsersEmailRecordList.isNotEmpty
                              ? buttonUsersEmailRecordList.first
                              : null;

                      return FFButtonWidget(
                        onPressed: (FFAppState().sendForward == true)
                            ? null
                            : () async {
                                _model.signedPdf = await actions.generateSign(
                                  bottomSheetEditInvoiceRequestRecord
                                      .invoiceUrl,
                                );

                                await widget.invoicref!
                                    .update(createInvoiceRequestRecordData(
                                  assitanttatus: 0,
                                  deputyDirectorStatus: 2,
                                  dateOfInvoice: getCurrentTimestamp,
                                  invoiceUrl: _model.signedPdf,
                                ));
                                FFAppState().putUp = true;
                                safeSetState(() {});

                                await widget.adsref!
                                    .update(createAdvertisementRecordData(
                                  invoiceAssistant: 1,
                                  invoiceDeputy: 0,
                                ));
                                _model.invoiceDataPutup =
                                    await InvoiceRequestRecord.getDocumentOnce(
                                        widget.invoicref!);
                                _model.userPutup =
                                    await UsersRecord.getDocumentOnce(
                                        _model.invoiceDataPutup!.userref!);

                                await NotificationAdminRecord.collection
                                    .doc()
                                    .set({
                                  ...createNotificationAdminRecordData(
                                    created: getCurrentTimestamp,
                                    documentref: widget.adsref,
                                    invoiceRef: widget.invoicref,
                                    ddTitle:
                                        ' A new bill request ( RO number : ${_model.invoiceDataPutup?.ronumber} ) has been approved ( Rs : ${_model.invoiceDataPutup?.invoiceamount.toString()}).',
                                    isdeputy: true,
                                    readDd: false,
                                    assistantTitle:
                                        ' A new bill request ( RO number : ${_model.invoiceDataPutup?.ronumber} ) has been Approved  by ${currentUserDisplayName} ( Rs : ${_model.invoiceDataPutup?.invoiceamount.toString()}).',
                                    assistantdashboard: true,
                                    assistantstate: valueOrDefault<int>(
                                      () {
                                        if (_model.userPutup?.vendorId == 02) {
                                          return 1;
                                        } else if ((_model.userPutup?.vendorId ==
                                                04) ||
                                            (_model.userPutup?.vendorId ==
                                                03) ||
                                            (_model.userPutup?.vendorId ==
                                                06)) {
                                          return 2;
                                        } else {
                                          return 3;
                                        }
                                      }(),
                                      0,
                                    ),
                                    readAssistant: false,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'userref': [
                                        _model.invoiceDataPutup?.userref
                                      ],
                                    },
                                  ),
                                });
                                await AssistantBillCall.call(
                                  to: () {
                                    if ((currentUserDisplayName ==
                                            'Arun Bhoomi') ||
                                        (currentUserDisplayName ==
                                            'Eastern Sentinel') ||
                                        (currentUserDisplayName ==
                                            'The Arunachal Times') ||
                                        (currentUserDisplayName ==
                                            'The Arunachal Pioneer') ||
                                        (currentUserDisplayName ==
                                            'The Dawn Lit Post')) {
                                      return buttonUsersEmailRecord
                                          ?.idciprarungmailcom;
                                    } else if (currentUserDisplayName ==
                                        'Arunachal front') {
                                      return buttonUsersEmailRecord
                                          ?.udciprgmailcom;
                                    } else {
                                      return buttonUsersEmailRecord
                                          ?.udc2iprgmailcom;
                                    }
                                  }(),
                                  roNumber: _model.invoiceDataPutup?.ronumber,
                                  vendorName: 'Deputy Director',
                                  vendorContact:
                                      buttonUsersEmailRecord?.ddipradvtgmailcom,
                                  resultComment: 'put up',
                                );

                                await ApprovedTDCaseCall.call(
                                  to: _model.userPutup?.email,
                                  roNumber: _model.invoiceDataPutup?.ronumber,
                                  advertisementNumber: _model
                                      .invoiceDataPutup?.invoiceamount
                                      .toString(),
                                );

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Bill Approved!!',
                                      style: TextStyle(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).primary,
                                  ),
                                );

                                context
                                    .pushNamed(DeputyDashboardWidget.routeName);

                                FFAppState().putUp = false;
                                safeSetState(() {});

                                safeSetState(() {});
                              },
                        text: 'Put Up',
                        options: FFButtonOptions(
                          width: double.infinity,
                          height: 50.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: FlutterFlowTheme.of(context).primaryBackground,
                          textStyle:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.spectral(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                          elevation: 2.0,
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).primary,
                            width: 1.0,
                          ),
                          disabledColor: FlutterFlowTheme.of(context).tertiary,
                          hoverColor: FlutterFlowTheme.of(context).alternate,
                          hoverTextColor:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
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
                      List<UsersEmailRecord> buttonUsersEmailRecordList =
                          snapshot.data!;
                      final buttonUsersEmailRecord =
                          buttonUsersEmailRecordList.isNotEmpty
                              ? buttonUsersEmailRecordList.first
                              : null;

                      return FFButtonWidget(
                        onPressed: (FFAppState().putUp == true)
                            ? null
                            : () async {
                                _model.signedPdfforward =
                                    await actions.generateSignforwarded(
                                  bottomSheetEditInvoiceRequestRecord
                                      .invoiceUrl,
                                );

                                await widget.invoicref!
                                    .update(createInvoiceRequestRecordData(
                                  isSendForward: true,
                                  deputyDirectorStatus: 2,
                                  isCompleted: false,
                                  isRead: false,
                                  invoiceUrl: _model.signedPdfforward,
                                ));
                                FFAppState().sendForward = true;
                                safeSetState(() {});
                                _model.invoiceForwarded =
                                    await InvoiceRequestRecord.getDocumentOnce(
                                        widget.invoicref!);
                                _model.userForwarded =
                                    await UsersRecord.getDocumentOnce(
                                        _model.invoiceForwarded!.userref!);

                                await NotificationAdminRecord.collection
                                    .doc()
                                    .set({
                                  ...createNotificationAdminRecordData(
                                    created: getCurrentTimestamp,
                                    documentref: widget.adsref,
                                    invoiceRef: widget.invoicref,
                                    ddTitle:
                                        ' A new bill request ( RO number : ${_model.invoiceForwarded?.ronumber} ) has been approved and forwarded ( Rs : ${_model.invoiceForwarded?.invoiceamount.toString()}).',
                                    isdeputy: true,
                                    readDd: false,
                                    assistantTitle:
                                        ' A new bill request ( RO number : ${_model.invoiceForwarded?.ronumber} ) has been approved and forwarded by ${currentUserDisplayName} ( Rs : ${_model.invoiceForwarded?.invoiceamount.toString()}).',
                                    assistantdashboard: true,
                                    assistantstate: valueOrDefault<int>(
                                      () {
                                        if (_model.userForwarded?.vendorId ==
                                            02) {
                                          return 1;
                                        } else if ((_model.userForwarded?.vendorId ==
                                                04) ||
                                            (_model.userForwarded?.vendorId ==
                                                03) ||
                                            (_model.userForwarded?.vendorId ==
                                                06)) {
                                          return 2;
                                        } else {
                                          return 3;
                                        }
                                      }(),
                                      0,
                                    ),
                                    readAssistant: false,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'userref': [
                                        _model.invoiceForwarded?.userref
                                      ],
                                    },
                                  ),
                                });
                                await AssistantBillCall.call(
                                  to: () {
                                    if ((currentUserDisplayName ==
                                            'Arun Bhoomi') ||
                                        (currentUserDisplayName ==
                                            'Eastern Sentinel') ||
                                        (currentUserDisplayName ==
                                            'The Arunachal Times') ||
                                        (currentUserDisplayName ==
                                            'The Arunachal Pioneer') ||
                                        (currentUserDisplayName ==
                                            'The Dawn Lit Post')) {
                                      return buttonUsersEmailRecord
                                          ?.idciprarungmailcom;
                                    } else if (currentUserDisplayName ==
                                        'Arunachal front') {
                                      return buttonUsersEmailRecord
                                          ?.udciprgmailcom;
                                    } else {
                                      return buttonUsersEmailRecord
                                          ?.udc2iprgmailcom;
                                    }
                                  }(),
                                  roNumber: _model.invoiceForwarded?.ronumber,
                                  vendorName: 'Deputy Director',
                                  vendorContact:
                                      buttonUsersEmailRecord?.ddipradvtgmailcom,
                                  resultComment: 'forwarded',
                                );

                                await ApprovedTDCaseCall.call(
                                  to: _model.userForwarded?.email,
                                  roNumber: _model.invoiceForwarded?.ronumber,
                                  advertisementNumber: _model
                                      .invoiceForwarded?.invoiceamount
                                      .toString(),
                                );

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Bill has been sent forward !!',
                                      style: TextStyle(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).primary,
                                  ),
                                );

                                context
                                    .pushNamed(DeputyDashboardWidget.routeName);

                                FFAppState().sendForward = false;
                                safeSetState(() {});

                                safeSetState(() {});
                              },
                        text: 'Send Forward',
                        options: FFButtonOptions(
                          width: double.infinity,
                          height: 50.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          textStyle:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.spectral(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                          elevation: 0.0,
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).primary,
                            width: 0.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                          disabledColor: FlutterFlowTheme.of(context).tertiary,
                          hoverColor: FlutterFlowTheme.of(context).error,
                          hoverTextColor:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
