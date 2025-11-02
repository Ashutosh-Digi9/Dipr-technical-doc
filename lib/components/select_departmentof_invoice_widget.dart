import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'select_departmentof_invoice_model.dart';
export 'select_departmentof_invoice_model.dart';

class SelectDepartmentofInvoiceWidget extends StatefulWidget {
  const SelectDepartmentofInvoiceWidget({
    super.key,
    required this.approvedref,
  });

  final DocumentReference? approvedref;

  @override
  State<SelectDepartmentofInvoiceWidget> createState() =>
      _SelectDepartmentofInvoiceWidgetState();
}

class _SelectDepartmentofInvoiceWidgetState
    extends State<SelectDepartmentofInvoiceWidget> {
  late SelectDepartmentofInvoiceModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SelectDepartmentofInvoiceModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.aprrovedadd =
          await ApprovedAddRecord.getDocumentOnce(widget.approvedref!);
      _model.useremails = await queryUsersEmailRecordOnce(
        singleRecord: true,
      ).then((s) => s.firstOrNull);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<AdmindataRecord>>(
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
                color: FlutterFlowTheme.of(context).primary,
                size: 50.0,
              ),
            ),
          );
        }
        List<AdmindataRecord> containerAdmindataRecordList = snapshot.data!;
        final containerAdmindataRecord = containerAdmindataRecordList.isNotEmpty
            ? containerAdmindataRecordList.first
            : null;

        return Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: MediaQuery.sizeOf(context).height * 1.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 10.0),
                  child: Text(
                    'Please select the division to\n send Notesheet request',
                    textAlign: TextAlign.center,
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
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FFButtonWidget(
                    onPressed: () async {
                      await _model.aprrovedadd!.reference
                          .update(createApprovedAddRecordData(
                        isaprroved: true,
                        deputyStatus: 5,
                        directorStatus: 5,
                        faoStatus: 5,
                        accountantStatus: 1,
                        ispending: false,
                        assitantStattus: 5,
                        dateofAproval: getCurrentTimestamp,
                      ));
                      _model.vendorRef = await UsersRecord.getDocumentOnce(
                          _model.aprrovedadd!.userref!);

                      await containerAdmindataRecord!.reference
                          .update(createAdmindataRecordData(
                        budget: valueOrDefault<double>(
                          functions.subtractBudget(
                              containerAdmindataRecord.budget,
                              _model.aprrovedadd!.totalAmount),
                          0.0,
                        ),
                      ));

                      await NotificationAdminRecord.collection.doc().set({
                        ...createNotificationAdminRecordData(
                          created: getCurrentTimestamp,
                          notesheetRef: _model.aprrovedadd?.reference,
                          assistantstate: valueOrDefault<int>(
                            () {
                              if (valueOrDefault(
                                      currentUserDocument?.vendorId, 0) ==
                                  02) {
                                return 1;
                              } else if ((_model.vendorRef?.vendorId == 04) ||
                                  (_model.vendorRef?.vendorId == 03) ||
                                  (_model.vendorRef?.vendorId == 06)) {
                                return 2;
                              } else {
                                return 3;
                              }
                            }(),
                            0,
                          ),
                          assistantdashboard: true,
                          assistantTitle:
                              ' A new Notesheet ( Notesheet number : ${_model.aprrovedadd?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.aprrovedadd?.totalAmount.toString()}).Please review and take necessary action.',
                          readAssistant: false,
                          vendorTitle:
                              ' A new Notesheet ( Notesheet number : ${_model.aprrovedadd?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.aprrovedadd?.totalAmount.toString()}).',
                          isVendor: true,
                          ddTitle:
                              ' A new Notesheet ( Notesheet number : ${_model.aprrovedadd?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.aprrovedadd?.totalAmount.toString()}).',
                          isdeputy: true,
                          readDd: false,
                          directorTitle:
                              ' A new Notesheet ( Notesheet number : ${_model.aprrovedadd?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.aprrovedadd?.totalAmount.toString()}).',
                          isDirector: true,
                          readDirector: false,
                          faoTitle:
                              ' A new Notesheet ( Notesheet number : ${_model.aprrovedadd?.notesheetString} ) has been approved ( Rs : ${_model.aprrovedadd?.totalAmount.toString()}).',
                          isFoa: true,
                          readFao: false,
                          readVendor: false,
                        ),
                        ...mapToFirestore(
                          {
                            'userref': [_model.vendorRef?.reference],
                          },
                        ),
                      });
                      await UploadSanctionCall.call(
                        to: () {
                          if ((currentUserDisplayName == 'Arun Bhoomi') ||
                              (currentUserDisplayName == 'Eastern Sentinel') ||
                              (currentUserDisplayName ==
                                  'The Arunachal Times') ||
                              (currentUserDisplayName ==
                                  'The Arunachal Pioneer') ||
                              (currentUserDisplayName == 'The Dawn Lit Post')) {
                            return _model.useremails?.idciprarungmailcom;
                          } else if (currentUserDisplayName ==
                              'Arunachal front') {
                            return _model.useremails?.udciprgmailcom;
                          } else {
                            return _model.useremails?.udc2iprgmailcom;
                          }
                        }(),
                        notesheetNumber: _model.aprrovedadd?.notesheetString,
                      );

                      _model.sendmail = await AcceptthreefiveCall.call(
                        to: _model.useremails?.faoiprgmailcom,
                        addressTo: 'FAO',
                        result: 'accepted.',
                        notesheetNumber: _model.aprrovedadd?.notesheetString,
                        cc: _model.useremails?.ddipradvtgmailcom,
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Notesheet Approved !!',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                          ),
                          duration: Duration(milliseconds: 4000),
                          backgroundColor: FlutterFlowTheme.of(context).primary,
                        ),
                      );

                      context.goNamed(FaoDashBoardWidget.routeName);

                      safeSetState(() {});
                    },
                    text: 'LDC/UDC',
                    options: FFButtonOptions(
                      height: 40.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                font: GoogleFonts.spectral(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Colors.white,
                                fontSize: 26.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  FFButtonWidget(
                    onPressed: () async {
                      await widget.approvedref!
                          .update(createApprovedAddRecordData(
                        faoStatus: 2,
                        statusUnderSecretary: 0,
                      ));

                      await NotificationAdminRecord.collection
                          .doc()
                          .set(createNotificationAdminRecordData(
                            created: getCurrentTimestamp,
                            notesheetRef: widget.approvedref,
                            faoTitle:
                                ' A new Notesheet ( Notesheet number : ${_model.aprrovedadd?.notesheetString} ) has been approved ( Rs : ${_model.aprrovedadd?.totalAmount.toString()}) and submitted to Under Secretary for approval.',
                            isFoa: true,
                            readFao: false,
                            underSCTitle:
                                ' A new Notesheet ( Notesheet number : ${_model.aprrovedadd?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.aprrovedadd?.totalAmount.toString()}) and submitted for your approval. Please review and take necessary action.',
                            readUnderSC: false,
                            isUnderSc: true,
                          ));
                      await DirectorNotesheetCall.call(
                        to: _model.useremails?.undersecretaryiprgmailcom,
                        amount: _model.aprrovedadd?.totalAmount.toString(),
                        notesheetNumber: _model.aprrovedadd?.notesheetString,
                        regardsFrom: 'Director',
                        addressTo: 'UnderSecretary',
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Notesheet Approved !!',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                          ),
                          duration: Duration(milliseconds: 4000),
                          backgroundColor: FlutterFlowTheme.of(context).primary,
                        ),
                      );

                      context.goNamed(FaoDashBoardWidget.routeName);
                    },
                    text: 'Under Secretary',
                    options: FFButtonOptions(
                      height: 40.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                font: GoogleFonts.spectral(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Colors.white,
                                fontSize: 26.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ].divide(SizedBox(width: 16.0)),
              ),
            ].divide(SizedBox(height: 20.0)),
          ),
        );
      },
    );
  }
}
