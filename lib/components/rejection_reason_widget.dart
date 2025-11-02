import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'rejection_reason_model.dart';
export 'rejection_reason_model.dart';

class RejectionReasonWidget extends StatefulWidget {
  const RejectionReasonWidget({
    super.key,
    required this.adref,
    required this.news,
    required this.jobLogic,
  });

  final DocumentReference? adref;
  final DocumentReference? news;
  final DocumentReference? jobLogic;

  @override
  State<RejectionReasonWidget> createState() => _RejectionReasonWidgetState();
}

class _RejectionReasonWidgetState extends State<RejectionReasonWidget> {
  late RejectionReasonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RejectionReasonModel());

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
      child: StreamBuilder<NewspaperJobAllocationRecord>(
        stream: NewspaperJobAllocationRecord.getDocument(widget.news!),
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

          final containerNewspaperJobAllocationRecord = snapshot.data!;

          return Container(
            width: MediaQuery.sizeOf(context).width * 1.0,
            height: MediaQuery.sizeOf(context).height * 0.5,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              borderRadius: BorderRadius.circular(20.0),
              border: Border.all(
                color: FlutterFlowTheme.of(context).primary,
              ),
            ),
            child: Form(
              key: _model.formKey,
              autovalidateMode: AutovalidateMode.disabled,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      'Reason for rejection',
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
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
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
                          hintText: 'Add your reason for rejection here..',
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
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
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
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 15.0, 15.0),
                                child: StreamBuilder<JoblogicRecord>(
                                  stream: JoblogicRecord.getDocument(
                                      widget.jobLogic!),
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

                                    final buttonJoblogicRecord = snapshot.data!;

                                    return FFButtonWidget(
                                      onPressed: () async {
                                        if (_model.formKey.currentState ==
                                                null ||
                                            !_model.formKey.currentState!
                                                .validate()) {
                                          return;
                                        }

                                        await widget.news!.update(
                                            createNewspaperJobAllocationRecordData(
                                          reasonRejection:
                                              _model.textController.text,
                                          acknowledgementtime:
                                              getCurrentTimestamp,
                                          timeofallotment: getCurrentTimestamp,
                                        ));

                                        await widget.adref!.update({
                                          ...createAdvertisementRecordData(
                                            statusVendor: 1,
                                            reasonOfRejection:
                                                _model.textController.text,
                                            isrequesPending: false,
                                            isDarft: false,
                                            dateOfRejection:
                                                getCurrentTimestamp,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'allotednewspapers':
                                                  FieldValue.arrayRemove(
                                                      [currentUserReference]),
                                              'Rejectednewspapers':
                                                  FieldValue.arrayUnion(
                                                      [currentUserReference]),
                                            },
                                          ),
                                        });

                                        await widget.news!.update(
                                            createNewspaperJobAllocationRecordData(
                                          completed: true,
                                          aprovedcw: false,
                                          acknowledgementtime:
                                              getCurrentTimestamp,
                                        ));

                                        await NotificationAdminRecord.collection
                                            .doc()
                                            .set({
                                          ...createNotificationAdminRecordData(
                                            documentref:
                                                containerNewspaperJobAllocationRecord
                                                    .adref,
                                            created: getCurrentTimestamp,
                                            isVendor: true,
                                            vendorTitle:
                                                'Release order rejected( RO Number : ${containerNewspaperJobAllocationRecord.ronumber}).',
                                            readVendor: false,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'userref': [currentUserReference],
                                            },
                                          ),
                                        });
                                        _model.advtdoc =
                                            await AdvertisementRecord
                                                .getDocumentOnce(
                                                    widget.adref!);
                                        if (_model.advtdoc?.manuallyallotted ==
                                            true) {
                                          await NotificationAdminRecord
                                              .collection
                                              .doc()
                                              .set({
                                            ...createNotificationAdminRecordData(
                                              documentref:
                                                  containerNewspaperJobAllocationRecord
                                                      .adref,
                                              created: getCurrentTimestamp,
                                              isCaseWorker: true,
                                              cwTitle:
                                                  '${currentUserDisplayName} rejected the manually allocated release order ( RO Number : ${containerNewspaperJobAllocationRecord.ronumber}).',
                                              readCaseworker: false,
                                              readDd: false,
                                              isdeputy: true,
                                              ddTitle:
                                                  '${currentUserDisplayName} rejected the manually allocated release order ( RO Number : ${containerNewspaperJobAllocationRecord.ronumber}).',
                                            ),
                                            ...mapToFirestore(
                                              {
                                                'userref': [
                                                  currentUserReference
                                                ],
                                              },
                                            ),
                                          });
                                          await RoStatusEmailCall.call(
                                            to: rowUsersEmailRecord
                                                ?.technicalassistantadvtgmailcom,
                                            roNumber:
                                                containerNewspaperJobAllocationRecord
                                                    .ronumber,
                                            vendorName: currentUserDisplayName,
                                            vendorContact: currentUserEmail,
                                            result:
                                                'rejected (manually allocated)',
                                            resultComment:
                                                'Please review the feedback provided.',
                                            addressTo: 'ADVT-  Cell',
                                          );

                                          await RoStatusEmailCall.call(
                                            to: rowUsersEmailRecord
                                                ?.ddipradvtgmailcom,
                                            roNumber:
                                                containerNewspaperJobAllocationRecord
                                                    .ronumber,
                                            vendorName: currentUserDisplayName,
                                            vendorContact: currentUserEmail,
                                            result:
                                                'rejected (manually allocated)',
                                            resultComment:
                                                'Please review the feedback provided.',
                                            addressTo: 'Deputy Director',
                                          );
                                        } else {
                                          await widget.jobLogic!.update({
                                            ...mapToFirestore(
                                              {
                                                'waitingquuelist': functions
                                                    .remove1andadd1atendCopy(
                                                        buttonJoblogicRecord
                                                            .waitingquuelist
                                                            .toList()),
                                              },
                                            ),
                                          });

                                          await widget.adref!.update({
                                            ...mapToFirestore(
                                              {
                                                'allotednewspapers':
                                                    FieldValue.arrayUnion([
                                                  buttonJoblogicRecord
                                                      .waitingquuelist
                                                      .elementAtOrNull(0)
                                                ]),
                                              },
                                            ),
                                          });
                                          _model.latestronumberjobdocument =
                                              await queryJoblogicRecordOnce(
                                            singleRecord: true,
                                          ).then((s) => s.firstOrNull);

                                          var newspaperJobAllocationRecordReference =
                                              NewspaperJobAllocationRecord
                                                  .collection
                                                  .doc();
                                          await newspaperJobAllocationRecordReference
                                              .set(
                                                  createNewspaperJobAllocationRecordData(
                                            timeofallotment:
                                                getCurrentTimestamp,
                                            acknowledgedboolean: false,
                                            adref: widget.adref,
                                            completed: false,
                                            newspaperrefuserref:
                                                buttonJoblogicRecord
                                                    .waitingquuelist
                                                    .elementAtOrNull(0),
                                            aprovedcw: true,
                                            ronumber: functions.rOnumberNEW(
                                                buttonJoblogicRecord.ronumbers),
                                          ));
                                          _model.newlyAllotedVendorDoc =
                                              NewspaperJobAllocationRecord
                                                  .getDocumentFromData(
                                                      createNewspaperJobAllocationRecordData(
                                                        timeofallotment:
                                                            getCurrentTimestamp,
                                                        acknowledgedboolean:
                                                            false,
                                                        adref: widget.adref,
                                                        completed: false,
                                                        newspaperrefuserref:
                                                            buttonJoblogicRecord
                                                                .waitingquuelist
                                                                .elementAtOrNull(
                                                                    0),
                                                        aprovedcw: true,
                                                        ronumber: functions
                                                            .rOnumberNEW(
                                                                buttonJoblogicRecord
                                                                    .ronumbers),
                                                      ),
                                                      newspaperJobAllocationRecordReference);

                                          await buttonJoblogicRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'ronumbers':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                          _model.newlyallotednewspaper =
                                              await UsersRecord.getDocumentOnce(
                                                  buttonJoblogicRecord
                                                      .waitingquuelist
                                                      .elementAtOrNull(0)!);
                                          _model.newVendorDetails =
                                              await UsersRecord.getDocumentOnce(
                                                  _model.newlyAllotedVendorDoc!
                                                      .newspaperrefuserref!);

                                          await NotificationAdminRecord
                                              .collection
                                              .doc()
                                              .set({
                                            ...createNotificationAdminRecordData(
                                              documentref: widget.adref,
                                              created: getCurrentTimestamp,
                                              isCaseWorker: true,
                                              cwTitle:
                                                  '${currentUserDisplayName} rejected the release order ( Ro Number : ${containerNewspaperJobAllocationRecord.ronumber}) and assigned to ${_model.newVendorDetails?.displayName} through Automatic allocation.',
                                              readCaseworker: false,
                                              ddTitle:
                                                  '${currentUserDisplayName} rejected the release order ( RO Number : ${containerNewspaperJobAllocationRecord.ronumber}) and assigned to ${_model.newVendorDetails?.displayName} through Automatic allocation.',
                                              readDd: false,
                                              isdeputy: true,
                                              vendorTitle:
                                                  'Release order rejected (${containerNewspaperJobAllocationRecord.ronumber}).',
                                              isVendor: false,
                                              readVendor: false,
                                            ),
                                            ...mapToFirestore(
                                              {
                                                'userref': [
                                                  currentUserReference
                                                ],
                                              },
                                            ),
                                          });

                                          await NotificationAdminRecord
                                              .collection
                                              .doc()
                                              .set({
                                            ...createNotificationAdminRecordData(
                                              documentref: widget.adref,
                                              created: getCurrentTimestamp,
                                              isVendor: true,
                                              vendorTitle:
                                                  'A new Release Order ( RO Number : ${_model.newlyAllotedVendorDoc?.ronumber}) for advertisement publication has been received. Please review and take necessary action.',
                                              readVendor: false,
                                            ),
                                            ...mapToFirestore(
                                              {
                                                'userref': [
                                                  _model.newlyAllotedVendorDoc
                                                      ?.newspaperrefuserref
                                                ],
                                              },
                                            ),
                                          });
                                          _model.sendmail1 =
                                              await ReleaseOrderEmailCall.call(
                                            to: _model
                                                .newlyallotednewspaper?.email,
                                            roNumber: _model
                                                .newlyAllotedVendorDoc
                                                ?.ronumber,
                                            addressTo: ' ',
                                          );

                                          await RoStatusEmailCall.call(
                                            to: rowUsersEmailRecord
                                                ?.technicalassistantadvtgmailcom,
                                            roNumber:
                                                containerNewspaperJobAllocationRecord
                                                    .ronumber,
                                            vendorName: currentUserDisplayName,
                                            vendorContact: currentUserEmail,
                                            result: 'rejected',
                                            resultComment:
                                                'Please review the feedback provided.',
                                            addressTo: 'ADVT-  Cell',
                                          );

                                          await RoStatusEmailCall.call(
                                            to: rowUsersEmailRecord
                                                ?.ddipradvtgmailcom,
                                            roNumber:
                                                containerNewspaperJobAllocationRecord
                                                    .ronumber,
                                            vendorName: currentUserDisplayName,
                                            vendorContact: currentUserEmail,
                                            result: 'rejected',
                                            resultComment:
                                                'Please review the feedback provided.',
                                            addressTo: 'Deputy Director',
                                          );
                                        }

                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Request Rejected!!',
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
                                        context.safePop();

                                        safeSetState(() {});
                                      },
                                      text: 'Submit',
                                      options: FFButtonOptions(
                                        width: 200.0,
                                        height: 50.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            24.0, 0.0, 24.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: Color(0xFFF13E3E),
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.spectral(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color: Colors.white,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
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
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
