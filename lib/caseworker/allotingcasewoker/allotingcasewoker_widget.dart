import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'allotingcasewoker_model.dart';
export 'allotingcasewoker_model.dart';

class AllotingcasewokerWidget extends StatefulWidget {
  const AllotingcasewokerWidget({
    super.key,
    required this.advertisementref,
    required this.allwaitinglist,
    required this.joblogic,
    required this.numberOfvendros,
  });

  final DocumentReference? advertisementref;
  final List<DocumentReference>? allwaitinglist;
  final DocumentReference? joblogic;
  final int? numberOfvendros;

  static String routeName = 'allotingcasewoker';
  static String routePath = '/allotingcasewoker';

  @override
  State<AllotingcasewokerWidget> createState() =>
      _AllotingcasewokerWidgetState();
}

class _AllotingcasewokerWidgetState extends State<AllotingcasewokerWidget> {
  late AllotingcasewokerModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AllotingcasewokerModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return StreamBuilder<List<JoblogicRecord>>(
      stream: queryJoblogicRecord(
        singleRecord: true,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: SpinKitFadingGrid(
                  color: FlutterFlowTheme.of(context).primary,
                  size: 50.0,
                ),
              ),
            ),
          );
        }
        List<JoblogicRecord> allotingcasewokerJoblogicRecordList =
            snapshot.data!;
        final allotingcasewokerJoblogicRecord =
            allotingcasewokerJoblogicRecordList.isNotEmpty
                ? allotingcasewokerJoblogicRecordList.first
                : null;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: PopScope(
            canPop: false,
            child: Scaffold(
              key: scaffoldKey,
              backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
              body: SafeArea(
                top: true,
                child: Padding(
                  padding: EdgeInsets.all(50.0),
                  child: StreamBuilder<AdvertisementRecord>(
                    stream: AdvertisementRecord.getDocument(
                        widget.advertisementref!),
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

                      final columnAdvertisementRecord = snapshot.data!;

                      return Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          if (!_model.isvisible)
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 0.0, 20.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  context.safePop();
                                },
                                child: Text(
                                  'Allotted To :',
                                  style: FlutterFlowTheme.of(context)
                                      .displayMedium
                                      .override(
                                        font: GoogleFonts.spectral(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .displayMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .displayMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .displayMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .displayMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ),
                          Expanded(
                            child: Align(
                              alignment: AlignmentDirectional(0.0, -1.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16.0),
                                  border: Border.all(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                  ),
                                ),
                                child: Builder(
                                  builder: (context) {
                                    final allotedlist = functions
                                            .returnfirsttwousers(
                                                widget.allwaitinglist
                                                    ?.toList(),
                                                widget.numberOfvendros!)
                                            ?.toList() ??
                                        [];

                                    return FlutterFlowDataTable<
                                        DocumentReference>(
                                      controller:
                                          _model.paginatedDataTableController,
                                      data: allotedlist,
                                      columnsBuilder: (onSortChanged) => [
                                        DataColumn2(
                                          label: DefaultTextStyle.merge(
                                            softWrap: true,
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Text(
                                                'Sr No.',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelLarge
                                                    .override(
                                                      font:
                                                          GoogleFonts.spectral(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelLarge
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondary,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelLarge
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        DataColumn2(
                                          label: DefaultTextStyle.merge(
                                            softWrap: true,
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Text(
                                                'Newspaper Name',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelLarge
                                                    .override(
                                                      font:
                                                          GoogleFonts.spectral(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelLarge
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondary,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelLarge
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                      dataRowBuilder: (allotedlistItem,
                                              allotedlistIndex,
                                              selected,
                                              onSelectChanged) =>
                                          DataRow(
                                        color: WidgetStateProperty.all(
                                          allotedlistIndex % 2 == 0
                                              ? FlutterFlowTheme.of(context)
                                                  .secondaryBackground
                                              : FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        cells: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Text(
                                              functions
                                                  .index(allotedlistIndex)
                                                  .toString(),
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    font: GoogleFonts.spectral(
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: StreamBuilder<UsersRecord>(
                                              stream: UsersRecord.getDocument(
                                                  allotedlistItem),
                                              builder: (context, snapshot) {
                                                // Customize what your widget looks like when it's loading.
                                                if (!snapshot.hasData) {
                                                  return Center(
                                                    child: SizedBox(
                                                      width: 50.0,
                                                      height: 50.0,
                                                      child: SpinKitFadingGrid(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        size: 50.0,
                                                      ),
                                                    ),
                                                  );
                                                }

                                                final textUsersRecord =
                                                    snapshot.data!;

                                                return Text(
                                                  valueOrDefault<String>(
                                                    textUsersRecord.displayName,
                                                    'Display Name is not set',
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts
                                                            .spectral(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                );
                                              },
                                            ),
                                          ),
                                        ].map((c) => DataCell(c)).toList(),
                                      ),
                                      paginated: false,
                                      selectable: false,
                                      headingRowHeight: 56.0,
                                      dataRowHeight: 48.0,
                                      columnSpacing: 20.0,
                                      headingRowColor:
                                          FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                      borderRadius: BorderRadius.circular(16.0),
                                      addHorizontalDivider: true,
                                      addTopAndBottomDivider: true,
                                      hideDefaultHorizontalDivider: true,
                                      horizontalDividerColor:
                                          FlutterFlowTheme.of(context).tertiary,
                                      horizontalDividerThickness: 2.0,
                                      addVerticalDivider: true,
                                      verticalDividerColor:
                                          FlutterFlowTheme.of(context).tertiary,
                                      verticalDividerThickness: 1.0,
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 40.0),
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
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    FFButtonWidget(
                                      onPressed: (FFAppState().sendDd == true)
                                          ? null
                                          : () async {
                                              var confirmDialogResponse =
                                                  await showDialog<bool>(
                                                        context: context,
                                                        builder:
                                                            (alertDialogContext) {
                                                          return AlertDialog(
                                                            title:
                                                                Text('Alert!'),
                                                            content: Text(
                                                                'Are you sure you want to send this release order to the respective newspapers ?'),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        false),
                                                                child: Text(
                                                                    'Cancel'),
                                                              ),
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        true),
                                                                child: Text(
                                                                    'Confirm'),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      ) ??
                                                      false;
                                              if (confirmDialogResponse) {
                                                await widget.advertisementref!
                                                    .update({
                                                  ...createAdvertisementRecordData(
                                                    releaseOrderNo:
                                                        functions.rOnumberNEW(
                                                            allotingcasewokerJoblogicRecord!
                                                                .ronumbers),
                                                    statusDeputy: 2,
                                                    statusVendor: 1,
                                                    statusCaseworker: 5,
                                                    approved: true,
                                                    isCaseWorker: true,
                                                    dateOfApproval:
                                                        getCurrentTimestamp,
                                                    isDarft: false,
                                                    approvedstatus: 0,
                                                  ),
                                                  ...mapToFirestore(
                                                    {
                                                      'allotednewspapers': functions
                                                          .returnfirsttwousers(
                                                              widget
                                                                  .allwaitinglist
                                                                  ?.toList(),
                                                              widget
                                                                  .numberOfvendros!),
                                                    },
                                                  ),
                                                });
                                                FFAppState().sendNews = true;
                                                FFAppState().approvedCase =
                                                    true;
                                                safeSetState(() {});
                                                while (FFAppState().loopmin <
                                                    widget.numberOfvendros!) {
                                                  _model.joblogic =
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
                                                    newspaperrefuserref: widget
                                                        .allwaitinglist
                                                        ?.elementAtOrNull(
                                                            FFAppState()
                                                                .loopmin),
                                                    adref: widget
                                                        .advertisementref,
                                                    completed: false,
                                                    aprovedcw: true,
                                                    invoiceraised: false,
                                                    duetime: functions
                                                        .return7pmdatetime(
                                                            getCurrentTimestamp),
                                                    ronumber: functions
                                                        .rOnumberNEW(_model
                                                            .joblogic!
                                                            .ronumbers),
                                                  ));
                                                  _model.outputVar =
                                                      NewspaperJobAllocationRecord
                                                          .getDocumentFromData(
                                                              createNewspaperJobAllocationRecordData(
                                                                timeofallotment:
                                                                    getCurrentTimestamp,
                                                                acknowledgedboolean:
                                                                    false,
                                                                newspaperrefuserref: widget
                                                                    .allwaitinglist
                                                                    ?.elementAtOrNull(
                                                                        FFAppState()
                                                                            .loopmin),
                                                                adref: widget
                                                                    .advertisementref,
                                                                completed:
                                                                    false,
                                                                aprovedcw: true,
                                                                invoiceraised:
                                                                    false,
                                                                duetime: functions
                                                                    .return7pmdatetime(
                                                                        getCurrentTimestamp),
                                                                ronumber: functions
                                                                    .rOnumberNEW(_model
                                                                        .joblogic!
                                                                        .ronumbers),
                                                              ),
                                                              newspaperJobAllocationRecordReference);

                                                  await _model
                                                      .joblogic!.reference
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'ronumbers': FieldValue
                                                            .increment(1),
                                                      },
                                                    ),
                                                  });
                                                  _model.vendoremail =
                                                      await UsersRecord
                                                          .getDocumentOnce(_model
                                                              .outputVar!
                                                              .newspaperrefuserref!);
                                                  _model.sendmail1 =
                                                      await ReleaseOrderEmailCall
                                                          .call(
                                                    to: _model
                                                        .vendoremail?.email,
                                                    roNumber: _model
                                                        .outputVar?.ronumber,
                                                    addressTo:
                                                        'Technical Assistant',
                                                  );

                                                  _model.addToNewspaperName(
                                                      _model.vendoremail!
                                                          .displayName);
                                                  safeSetState(() {});
                                                  FFAppState().loopmin =
                                                      FFAppState().loopmin + 1;
                                                  safeSetState(() {});
                                                }
                                                FFAppState().loopmin = 0;
                                                safeSetState(() {});

                                                await widget.joblogic!.update({
                                                  ...mapToFirestore(
                                                    {
                                                      'waitingquuelist': functions
                                                          .remove2andadd2atend(
                                                              widget
                                                                  .allwaitinglist
                                                                  ?.toList(),
                                                              widget
                                                                  .numberOfvendros!),
                                                    },
                                                  ),
                                                });
                                                _model.adv1 =
                                                    await AdvertisementRecord
                                                        .getDocumentOnce(widget
                                                            .advertisementref!);
                                                await InformDeptCall.call(
                                                  advertisementNumber:
                                                      valueOrDefault<String>(
                                                    columnAdvertisementRecord
                                                        .advertisementId,
                                                    'Advertisement Number',
                                                  ),
                                                  to: _model.adv1?.bearingno,
                                                  cc: 'diprarunx@gmail.com,diprarunpub@gmail.com',
                                                  listOfNewspapersList:
                                                      _model.newspaperName,
                                                );

                                                await showDialog(
                                                  context: context,
                                                  builder:
                                                      (alertDialogContext) {
                                                    return AlertDialog(
                                                      title: Text('Success!!'),
                                                      content: Text(
                                                          'The release order has been sent to allocated newspapers.'),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                  alertDialogContext),
                                                          child: Text('Ok'),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                );

                                                context.goNamed(
                                                    CaseworkerDashboardWidget
                                                        .routeName);

                                                FFAppState().sendNews = false;
                                                safeSetState(() {});
                                              }

                                              safeSetState(() {});
                                            },
                                      text: 'Send to Newspaper',
                                      options: FFButtonOptions(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.1,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            24.0, 0.0, 24.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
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
                                            BorderRadius.circular(8.0),
                                        disabledColor:
                                            FlutterFlowTheme.of(context)
                                                .tertiary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: (FFAppState().sendNews == true)
                                          ? null
                                          : () async {
                                              var confirmDialogResponse =
                                                  await showDialog<bool>(
                                                        context: context,
                                                        builder:
                                                            (alertDialogContext) {
                                                          return AlertDialog(
                                                            title: Text(
                                                                'Alert !!'),
                                                            content: Text(
                                                                'Are you sure you want to send this release order to deputy director for approval ?'),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        false),
                                                                child: Text(
                                                                    'Cancel'),
                                                              ),
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        true),
                                                                child: Text(
                                                                    'Confirm'),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      ) ??
                                                      false;
                                              if (confirmDialogResponse) {
                                                await widget.advertisementref!
                                                    .update({
                                                  ...createAdvertisementRecordData(
                                                    statusVendor: 1,
                                                    statusDeputy: 0,
                                                    manuallyallotted: false,
                                                    releaseOrderNo:
                                                        functions.rOnumberNEW(
                                                            allotingcasewokerJoblogicRecord!
                                                                .ronumbers),
                                                    isrequesPending: true,
                                                    statusCaseworker: 5,
                                                    isCaseWorker: true,
                                                    approved: false,
                                                    dateOfApproval:
                                                        getCurrentTimestamp,
                                                    isDarft: false,
                                                    approvedstatus: 0,
                                                  ),
                                                  ...mapToFirestore(
                                                    {
                                                      'caseworkerdraftnewspapers':
                                                          functions.returnfirsttwousers(
                                                              widget
                                                                  .allwaitinglist
                                                                  ?.toList(),
                                                              widget
                                                                  .numberOfvendros!),
                                                    },
                                                  ),
                                                });
                                                FFAppState().sendDd = true;
                                                FFAppState().approvedCase =
                                                    false;
                                                safeSetState(() {});
                                                while (FFAppState().loopmin <
                                                    widget.numberOfvendros!) {
                                                  _model.joblogicdeputy =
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
                                                    newspaperrefuserref: widget
                                                        .allwaitinglist
                                                        ?.elementAtOrNull(
                                                            FFAppState()
                                                                .loopmin),
                                                    adref: widget
                                                        .advertisementref,
                                                    completed: false,
                                                    aprovedcw: false,
                                                    invoiceraised: false,
                                                    duetime: functions
                                                        .return7pmdatetime(
                                                            getCurrentTimestamp),
                                                    ronumber: functions
                                                        .rOnumberNEW(_model
                                                            .joblogicdeputy!
                                                            .ronumbers),
                                                  ));
                                                  _model.outputVardeputy =
                                                      NewspaperJobAllocationRecord
                                                          .getDocumentFromData(
                                                              createNewspaperJobAllocationRecordData(
                                                                timeofallotment:
                                                                    getCurrentTimestamp,
                                                                acknowledgedboolean:
                                                                    false,
                                                                newspaperrefuserref: widget
                                                                    .allwaitinglist
                                                                    ?.elementAtOrNull(
                                                                        FFAppState()
                                                                            .loopmin),
                                                                adref: widget
                                                                    .advertisementref,
                                                                completed:
                                                                    false,
                                                                aprovedcw:
                                                                    false,
                                                                invoiceraised:
                                                                    false,
                                                                duetime: functions
                                                                    .return7pmdatetime(
                                                                        getCurrentTimestamp),
                                                                ronumber: functions
                                                                    .rOnumberNEW(_model
                                                                        .joblogicdeputy!
                                                                        .ronumbers),
                                                              ),
                                                              newspaperJobAllocationRecordReference);

                                                  await _model
                                                      .joblogicdeputy!.reference
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'ronumbers': FieldValue
                                                            .increment(1),
                                                      },
                                                    ),
                                                  });

                                                  await NotificationAdminRecord
                                                      .collection
                                                      .doc()
                                                      .set({
                                                    ...createNotificationAdminRecordData(
                                                      documentref: widget
                                                          .advertisementref,
                                                      created:
                                                          getCurrentTimestamp,
                                                      isdeputy: true,
                                                      ddTitle:
                                                          'A new Release Order ( RO Number : ${_model.outputVardeputy?.ronumber}) has been  submitted for your approval. Please review and take necessary action (Automatic Allocation).',
                                                      readDd: false,
                                                      isCaseWorker: true,
                                                      readCaseworker: false,
                                                      cwTitle:
                                                          'A new Release Order ( RO Number : ${_model.outputVardeputy?.ronumber}) has been  submitted for Deputy Directors approval (Automatic Allocation).',
                                                    ),
                                                    ...mapToFirestore(
                                                      {
                                                        'userref': [
                                                          widget.allwaitinglist
                                                              ?.elementAtOrNull(
                                                                  FFAppState()
                                                                      .loopmin)
                                                        ],
                                                      },
                                                    ),
                                                  });
                                                  await ReleaseOrderEmailCall
                                                      .call(
                                                    to: rowUsersEmailRecord
                                                        ?.ddipradvtgmailcom,
                                                    roNumber: _model
                                                        .outputVardeputy
                                                        ?.ronumber,
                                                    addressTo:
                                                        'Technical Assistant',
                                                  );

                                                  FFAppState().loopmin =
                                                      FFAppState().loopmin + 1;
                                                  safeSetState(() {});
                                                }
                                                FFAppState().loopmin = 0;
                                                safeSetState(() {});

                                                await widget.joblogic!.update({
                                                  ...mapToFirestore(
                                                    {
                                                      'waitingquuelist': functions
                                                          .remove2andadd2atend(
                                                              widget
                                                                  .allwaitinglist
                                                                  ?.toList(),
                                                              widget
                                                                  .numberOfvendros!),
                                                    },
                                                  ),
                                                });
                                                await showDialog(
                                                  context: context,
                                                  builder:
                                                      (alertDialogContext) {
                                                    return AlertDialog(
                                                      title: Text('Success!!'),
                                                      content: Text(
                                                          'The release order has been sent to deputy director for approval . '),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                  alertDialogContext),
                                                          child: Text('Ok'),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                );

                                                context.goNamed(
                                                    CaseworkerDashboardWidget
                                                        .routeName);

                                                FFAppState().sendDd = false;
                                                safeSetState(() {});
                                              }

                                              safeSetState(() {});
                                            },
                                      text: 'Send to Deputy Director',
                                      options: FFButtonOptions(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.1,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            24.0, 0.0, 24.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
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
                                              fontSize: 20.0,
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
                                            BorderRadius.circular(8.0),
                                        disabledColor:
                                            FlutterFlowTheme.of(context)
                                                .tertiary,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
