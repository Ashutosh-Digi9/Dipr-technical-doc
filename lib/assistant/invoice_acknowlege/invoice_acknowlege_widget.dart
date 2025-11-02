import '/assistant/approved_review/approved_review_widget.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/loadingindicator_widget.dart';
import '/components/select_departmentof_invoice_widget.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/vendor/invoice_details/invoice_details_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'invoice_acknowlege_model.dart';
export 'invoice_acknowlege_model.dart';

class InvoiceAcknowlegeWidget extends StatefulWidget {
  const InvoiceAcknowlegeWidget({
    super.key,
    required this.approvedref,
  });

  final DocumentReference? approvedref;

  static String routeName = 'invoiceAcknowlege';
  static String routePath = '/invoiceAcknowlege';

  @override
  State<InvoiceAcknowlegeWidget> createState() =>
      _InvoiceAcknowlegeWidgetState();
}

class _InvoiceAcknowlegeWidgetState extends State<InvoiceAcknowlegeWidget> {
  late InvoiceAcknowlegeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InvoiceAcknowlegeModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();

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

    return StreamBuilder<ApprovedAddRecord>(
      stream: ApprovedAddRecord.getDocument(widget.approvedref!),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: Container(
                width: 200.0,
                height: 200.0,
                child: LoadingindicatorWidget(),
              ),
            ),
          );
        }

        final invoiceAcknowlegeApprovedAddRecord = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: SafeArea(
              top: true,
              child: Form(
                key: _model.formKey,
                autovalidateMode: AutovalidateMode.disabled,
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(50.0, 0.0, 50.0, 0.0),
                  child: SingleChildScrollView(
                    controller: _model.columnController1,
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 15.0, 0.0, 0.0),
                          child: Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: MediaQuery.sizeOf(context).height * 0.1,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 0.0, 10.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 10.0, 0.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            context.safePop();
                                          },
                                          child: Icon(
                                            Icons.navigate_before,
                                            color: Color(0xFF14181B),
                                            size: 45.0,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 60.0,
                                        height: 60.0,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                        ),
                                        child: Image.asset(
                                          'assets/images/diprlogo-removebg-preview.png',
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            10.0, 0.0, 10.0, 0.0),
                                        child: AuthUserStreamWidget(
                                          builder: (context) => Text(
                                            currentUserDisplayName,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 24.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          FFButtonWidget(
                                            onPressed: () async {
                                              while (FFAppState().loopmin <
                                                  invoiceAcknowlegeApprovedAddRecord
                                                      .adddata.length) {
                                                _model.url = await InvoiceRequestRecord
                                                    .getDocumentOnce(
                                                        invoiceAcknowlegeApprovedAddRecord
                                                            .adddata
                                                            .elementAtOrNull(
                                                                FFAppState()
                                                                    .loopmin)!
                                                            .invoiceref!);
                                                _model.addToInvoiveUrl(
                                                    _model.url!.invoiceUrl);
                                                safeSetState(() {});
                                                FFAppState().loopmin =
                                                    FFAppState().loopmin + 1;
                                                safeSetState(() {});
                                              }
                                              FFAppState().loopmin = 0;
                                              safeSetState(() {});
                                              await actions.downloadAllbills(
                                                _model.invoiveUrl.toList(),
                                              );

                                              safeSetState(() {});
                                            },
                                            text: 'Download All Bills',
                                            options: FFButtonOptions(
                                              height: 40.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              textStyle: FlutterFlowTheme.of(
                                                      context)
                                                  .titleSmall
                                                  .override(
                                                    font: GoogleFonts.spectral(
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontStyle,
                                                    ),
                                                    color: Colors.white,
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                              elevation: 0.0,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    10.0, 0.0, 20.0, 0.0),
                                            child: FlutterFlowIconButton(
                                              borderColor: Colors.transparent,
                                              borderRadius: 8.0,
                                              borderWidth: 1.0,
                                              buttonSize: 50.0,
                                              fillColor: Color(0xFFE5F4F1),
                                              icon: Icon(
                                                Icons.person,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                size: 30.0,
                                              ),
                                              onPressed: () async {
                                                context.pushNamed(
                                                    ProfilePageWidget
                                                        .routeName);
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 15.0, 0.0, 0.0),
                              child: Container(
                                width: MediaQuery.sizeOf(context).width * 0.2,
                                height: 62.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Text(
                                    'Total Amount  - ${invoiceAcknowlegeApprovedAddRecord.totalAmount.toString()}',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.spectral(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 15.0, 0.0, 0.0),
                              child: Container(
                                width: MediaQuery.sizeOf(context).width * 0.4,
                                height: 62.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: StreamBuilder<UsersRecord>(
                                    stream: UsersRecord.getDocument(
                                        invoiceAcknowlegeApprovedAddRecord
                                            .userref!),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 50.0,
                                            height: 50.0,
                                            child: SpinKitFadingGrid(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 50.0,
                                            ),
                                          ),
                                        );
                                      }

                                      final textUsersRecord = snapshot.data!;

                                      return Text(
                                        'Newspaper Name - ${textUsersRecord.displayName}',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.spectral(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 25.0, 0.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SingleChildScrollView(
                                controller: _model.columnController2,
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    if (!valueOrDefault<bool>(
                                        currentUserDocument?.isAssistant,
                                        false))
                                      AuthUserStreamWidget(
                                        builder: (context) => Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.5,
                                          height: MediaQuery.sizeOf(context)
                                                  .height *
                                              1.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                          ),
                                          child: Builder(
                                            builder: (context) {
                                              final deputyaddedlist =
                                                  invoiceAcknowlegeApprovedAddRecord
                                                      .adddata
                                                      .toList();

                                              return FlutterFlowDataTable<
                                                  ListofapprovedStruct>(
                                                controller: _model
                                                    .paginatedDataTableController,
                                                data: deputyaddedlist,
                                                columnsBuilder:
                                                    (onSortChanged) => [
                                                  DataColumn2(
                                                    label:
                                                        DefaultTextStyle.merge(
                                                      softWrap: true,
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          'Sl.No.',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataColumn2(
                                                    label:
                                                        DefaultTextStyle.merge(
                                                      softWrap: true,
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          'Ro No.',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataColumn2(
                                                    label:
                                                        DefaultTextStyle.merge(
                                                      softWrap: true,
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          'Bill Amount',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataColumn2(
                                                    label:
                                                        DefaultTextStyle.merge(
                                                      softWrap: true,
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          'Bill Details',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataColumn2(
                                                    label:
                                                        DefaultTextStyle.merge(
                                                      softWrap: true,
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          'Ro Details',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                                dataRowBuilder:
                                                    (deputyaddedlistItem,
                                                            deputyaddedlistIndex,
                                                            selected,
                                                            onSelectChanged) =>
                                                        DataRow(
                                                  color:
                                                      WidgetStateProperty.all(
                                                    deputyaddedlistIndex % 2 ==
                                                            0
                                                        ? FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground
                                                        : FlutterFlowTheme.of(
                                                                context)
                                                            .primaryBackground,
                                                  ),
                                                  cells: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Text(
                                                        functions
                                                            .index(
                                                                deputyaddedlistIndex)
                                                            .toString(),
                                                        textAlign:
                                                            TextAlign.center,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .spectral(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                    SingleChildScrollView(
                                                      controller: _model
                                                          .columnController3,
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Text(
                                                              deputyaddedlistItem
                                                                  .id,
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .spectral(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SingleChildScrollView(
                                                      controller: _model
                                                          .columnController4,
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Text(
                                                              deputyaddedlistItem
                                                                  .amount
                                                                  .toString(),
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .spectral(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Builder(
                                                        builder: (context) =>
                                                            FFButtonWidget(
                                                          onPressed: () async {
                                                            await showDialog(
                                                              context: context,
                                                              builder:
                                                                  (dialogContext) {
                                                                return Dialog(
                                                                  elevation: 0,
                                                                  insetPadding:
                                                                      EdgeInsets
                                                                          .zero,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  alignment: AlignmentDirectional(
                                                                          0.0,
                                                                          0.0)
                                                                      .resolve(
                                                                          Directionality.of(
                                                                              context)),
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      FocusScope.of(
                                                                              dialogContext)
                                                                          .unfocus();
                                                                      FocusManager
                                                                          .instance
                                                                          .primaryFocus
                                                                          ?.unfocus();
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      height:
                                                                          MediaQuery.sizeOf(context).height *
                                                                              0.9,
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          0.7,
                                                                      child:
                                                                          InvoiceDetailsWidget(
                                                                        docref:
                                                                            deputyaddedlistItem.invoiceref!,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            );
                                                          },
                                                          text: 'View',
                                                          options:
                                                              FFButtonOptions(
                                                            height: 40.0,
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            iconPadding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .spectral(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .fontStyle,
                                                                    ),
                                                            elevation: 3.0,
                                                            borderSide:
                                                                BorderSide(
                                                              color: Colors
                                                                  .transparent,
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Builder(
                                                        builder: (context) =>
                                                            FFButtonWidget(
                                                          onPressed: () async {
                                                            await showDialog(
                                                              context: context,
                                                              builder:
                                                                  (dialogContext) {
                                                                return Dialog(
                                                                  elevation: 0,
                                                                  insetPadding:
                                                                      EdgeInsets
                                                                          .zero,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  alignment: AlignmentDirectional(
                                                                          0.0,
                                                                          0.0)
                                                                      .resolve(
                                                                          Directionality.of(
                                                                              context)),
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      FocusScope.of(
                                                                              dialogContext)
                                                                          .unfocus();
                                                                      FocusManager
                                                                          .instance
                                                                          .primaryFocus
                                                                          ?.unfocus();
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      height:
                                                                          MediaQuery.sizeOf(context).height *
                                                                              0.9,
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          0.7,
                                                                      child:
                                                                          ApprovedReviewWidget(
                                                                        docref:
                                                                            deputyaddedlistItem.adref!,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            );
                                                          },
                                                          text: 'View',
                                                          options:
                                                              FFButtonOptions(
                                                            height: 40.0,
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        24.0,
                                                                        0.0,
                                                                        24.0,
                                                                        0.0),
                                                            iconPadding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .spectral(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .fontStyle,
                                                                    ),
                                                            elevation: 3.0,
                                                            borderSide:
                                                                BorderSide(
                                                              color: Colors
                                                                  .transparent,
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ]
                                                      .map((c) => DataCell(c))
                                                      .toList(),
                                                ),
                                                paginated: false,
                                                selectable: false,
                                                headingRowHeight: 70.0,
                                                dataRowHeight: 85.0,
                                                columnSpacing: 10.0,
                                                headingRowColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                                addHorizontalDivider: true,
                                                addTopAndBottomDivider: true,
                                                hideDefaultHorizontalDivider:
                                                    true,
                                                horizontalDividerColor:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                horizontalDividerThickness: 1.0,
                                                addVerticalDivider: true,
                                                verticalDividerColor:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                verticalDividerThickness: 1.0,
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              SingleChildScrollView(
                                primary: false,
                                controller: _model.columnController5,
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    if (!((invoiceAcknowlegeApprovedAddRecord.deputyStatus == 1) ||
                                        (invoiceAcknowlegeApprovedAddRecord
                                                .directorStatus ==
                                            1) ||
                                        (invoiceAcknowlegeApprovedAddRecord
                                                .faoStatus ==
                                            1) ||
                                        (invoiceAcknowlegeApprovedAddRecord
                                                .statusUnderSecretary ==
                                            1) ||
                                        (invoiceAcknowlegeApprovedAddRecord
                                                .statusSecretary ==
                                            1)))
                                      FFButtonWidget(
                                        onPressed: () async {
                                          if (valueOrDefault<bool>(
                                              currentUserDocument?.isDeputy,
                                              false)) {
                                            if ((invoiceAcknowlegeApprovedAddRecord
                                                        .deputyStatus ==
                                                    2) ||
                                                (invoiceAcknowlegeApprovedAddRecord
                                                        .deputyStatus ==
                                                    1)) {
                                              await showDialog(
                                                context: context,
                                                builder: (alertDialogContext) {
                                                  return AlertDialog(
                                                    title: Text(' Added'),
                                                    content: Text(
                                                        'Feedback has been submitted.'),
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
                                            } else {
                                              _model.isAdded = true;
                                              safeSetState(() {});
                                            }
                                          } else if (valueOrDefault<bool>(
                                              currentUserDocument?.isDirector,
                                              false)) {
                                            if ((invoiceAcknowlegeApprovedAddRecord
                                                        .directorStatus ==
                                                    2) ||
                                                (invoiceAcknowlegeApprovedAddRecord
                                                        .directorStatus ==
                                                    1)) {
                                              await showDialog(
                                                context: context,
                                                builder: (alertDialogContext) {
                                                  return AlertDialog(
                                                    title: Text(' Added'),
                                                    content: Text(
                                                        'Feedback has been submitted.'),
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
                                            } else {
                                              _model.isAdded = true;
                                              safeSetState(() {});
                                            }
                                          } else if (valueOrDefault<bool>(
                                              currentUserDocument?.isFoa,
                                              false)) {
                                            if ((invoiceAcknowlegeApprovedAddRecord
                                                        .faoStatus ==
                                                    2) ||
                                                (invoiceAcknowlegeApprovedAddRecord
                                                        .faoStatus ==
                                                    1)) {
                                              await showDialog(
                                                context: context,
                                                builder: (alertDialogContext) {
                                                  return AlertDialog(
                                                    title: Text(' Added'),
                                                    content: Text(
                                                        'Feedback has been submitted.'),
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
                                            } else {
                                              _model.isAdded = true;
                                              safeSetState(() {});
                                            }
                                          } else if (valueOrDefault<bool>(
                                              currentUserDocument
                                                  ?.undersSecretary,
                                              false)) {
                                            if ((invoiceAcknowlegeApprovedAddRecord
                                                        .statusUnderSecretary ==
                                                    2) ||
                                                (invoiceAcknowlegeApprovedAddRecord
                                                        .statusUnderSecretary ==
                                                    1)) {
                                              await showDialog(
                                                context: context,
                                                builder: (alertDialogContext) {
                                                  return AlertDialog(
                                                    title: Text(' Added'),
                                                    content: Text(
                                                        'Feedback has been submitted.'),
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
                                            } else {
                                              _model.isAdded = true;
                                              safeSetState(() {});
                                            }
                                          } else if (valueOrDefault<bool>(
                                              currentUserDocument?.isSc,
                                              false)) {
                                            if ((invoiceAcknowlegeApprovedAddRecord
                                                        .statusSecretary ==
                                                    2) ||
                                                (invoiceAcknowlegeApprovedAddRecord
                                                        .statusSecretary ==
                                                    1)) {
                                              await showDialog(
                                                context: context,
                                                builder: (alertDialogContext) {
                                                  return AlertDialog(
                                                    title: Text(' Added'),
                                                    content: Text(
                                                        'Feedback has been submitted.'),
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
                                            } else {
                                              _model.isAdded = true;
                                              safeSetState(() {});
                                            }
                                          }
                                        },
                                        text: 'Add Notes',
                                        options: FFButtonOptions(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.4,
                                          height: 40.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  24.0, 0.0, 24.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleMedium
                                              .override(
                                                font: GoogleFonts.spectral(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(0.0),
                                        ),
                                      ),
                                    if (_model.isAdded)
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 8.0, 0.0, 0.0),
                                        child: StreamBuilder<
                                            List<UsersEmailRecord>>(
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
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    size: 50.0,
                                                  ),
                                                ),
                                              );
                                            }
                                            List<UsersEmailRecord>
                                                containerUsersEmailRecordList =
                                                snapshot.data!;
                                            final containerUsersEmailRecord =
                                                containerUsersEmailRecordList
                                                        .isNotEmpty
                                                    ? containerUsersEmailRecordList
                                                        .first
                                                    : null;

                                            return Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.4,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsets.all(15.0),
                                                      child: Text(
                                                        'Add Notes',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .spectral(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  fontSize:
                                                                      24.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  8.0,
                                                                  0.0,
                                                                  8.0,
                                                                  0.0),
                                                      child: TextFormField(
                                                        controller: _model
                                                            .textController,
                                                        focusNode: _model
                                                            .textFieldFocusNode,
                                                        autofocus: false,
                                                        obscureText: false,
                                                        decoration:
                                                            InputDecoration(
                                                          labelStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .spectral(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: Color(
                                                                        0xFF999999),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                          hintText:
                                                              'add your notes here...',
                                                          hintStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .spectral(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: Color(
                                                                        0xFF999999),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                          enabledBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .tertiary,
                                                              width: 2.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          focusedBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primary,
                                                              width: 2.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          errorBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                              width: 2.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          focusedErrorBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                              width: 2.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .spectral(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                        maxLines: 6,
                                                        validator: _model
                                                            .textControllerValidator
                                                            .asValidator(
                                                                context),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  25.0,
                                                                  0.0,
                                                                  25.0),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        15.0,
                                                                        0.0),
                                                            child:
                                                                FFButtonWidget(
                                                              onPressed: _model
                                                                      .approove
                                                                  ? null
                                                                  : () async {
                                                                      if (_model
                                                                              .formKey
                                                                              .currentState !=
                                                                          null) {
                                                                        _model
                                                                            .formKey
                                                                            .currentState!
                                                                            .validate();
                                                                      }
                                                                      _model.notesheetrefAllReject =
                                                                          await ApprovedAddRecord.getDocumentOnce(
                                                                              widget.approvedref!);
                                                                      _model.rejectedVendorUserData = await UsersRecord.getDocumentOnce(_model
                                                                          .notesheetrefAllReject!
                                                                          .userref!);
                                                                      var confirmDialogResponse = await showDialog<
                                                                              bool>(
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (alertDialogContext) {
                                                                              return AlertDialog(
                                                                                title: Text('Alert !!'),
                                                                                content: Text('Are you sure you want to reject ?'),
                                                                                actions: [
                                                                                  TextButton(
                                                                                    onPressed: () => Navigator.pop(alertDialogContext, false),
                                                                                    child: Text('Cancel'),
                                                                                  ),
                                                                                  TextButton(
                                                                                    onPressed: () => Navigator.pop(alertDialogContext, true),
                                                                                    child: Text('Confirm'),
                                                                                  ),
                                                                                ],
                                                                              );
                                                                            },
                                                                          ) ??
                                                                          false;
                                                                      if (confirmDialogResponse) {
                                                                        _model.reject =
                                                                            true;
                                                                        safeSetState(
                                                                            () {});
                                                                        if (valueOrDefault<bool>(
                                                                            currentUserDocument
                                                                                ?.isDeputy,
                                                                            false)) {
                                                                          await invoiceAcknowlegeApprovedAddRecord
                                                                              .reference
                                                                              .update({
                                                                            ...createApprovedAddRecordData(
                                                                              deputyStatus: 0,
                                                                              feedbackDeputy: _model.textController.text,
                                                                              dateofAproval: getCurrentTimestamp,
                                                                              dateTimeDD: getCurrentTimestamp,
                                                                              ispending: false,
                                                                              assitantStattus: 1,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'notesheetdetails': FieldValue.arrayUnion([
                                                                                  getNotesheetDetailsFirestoreData(
                                                                                    updateNotesheetDetailsStruct(
                                                                                      NotesheetDetailsStruct(
                                                                                        userrole: currentUserDisplayName,
                                                                                        createddate: getCurrentTimestamp,
                                                                                        feedback: _model.textController.text,
                                                                                      ),
                                                                                      clearUnsetFields: false,
                                                                                    ),
                                                                                    true,
                                                                                  )
                                                                                ]),
                                                                              },
                                                                            ),
                                                                          });

                                                                          context
                                                                              .pushNamed(DeputyDashboardWidget.routeName);

                                                                          ScaffoldMessenger.of(context)
                                                                              .showSnackBar(
                                                                            SnackBar(
                                                                              content: Text(
                                                                                'Notesheet Rejected !!',
                                                                                style: TextStyle(
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                              ),
                                                                              duration: Duration(milliseconds: 4000),
                                                                              backgroundColor: FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          );

                                                                          await NotificationAdminRecord
                                                                              .collection
                                                                              .doc()
                                                                              .set({
                                                                            ...createNotificationAdminRecordData(
                                                                              created: getCurrentTimestamp,
                                                                              notesheetRef: _model.notesheetrefAllReject?.reference,
                                                                              assistantdashboard: true,
                                                                              assistantstate: valueOrDefault<int>(
                                                                                () {
                                                                                  if (_model.rejectedVendorUserData?.vendorId == 02) {
                                                                                    return 1;
                                                                                  } else if ((_model.rejectedVendorUserData?.vendorId == 03) || (_model.rejectedVendorUserData?.vendorId == 04) || (_model.rejectedVendorUserData?.vendorId == 06)) {
                                                                                    return 2;
                                                                                  } else {
                                                                                    return 3;
                                                                                  }
                                                                                }(),
                                                                                0,
                                                                              ),
                                                                              assistantTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readAssistant: false,
                                                                              isdeputy: true,
                                                                              readDd: false,
                                                                              ddTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected  ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isFoa: true,
                                                                              readFao: false,
                                                                              faoTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isDirector: true,
                                                                              readDirector: false,
                                                                              directorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              issecretary: true,
                                                                              readSc: false,
                                                                              scTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isVendor: true,
                                                                              vendorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( RS : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readVendor: false,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'userref': [
                                                                                  _model.notesheetrefAllReject?.userref
                                                                                ],
                                                                              },
                                                                            ),
                                                                          });
                                                                          await NotesheetRejectedCall
                                                                              .call(
                                                                            to: () {
                                                                              if ((_model.rejectedVendorUserData?.displayName == 'Arun Bhoomi') || (_model.rejectedVendorUserData?.displayName == 'Eastern Sentinel') || (_model.rejectedVendorUserData?.displayName == 'The Arunachal Times') || (_model.rejectedVendorUserData?.displayName == 'The Arunachal Pioneer') || (_model.rejectedVendorUserData?.displayName == 'The Dawn Lit Post')) {
                                                                                return containerUsersEmailRecord?.idciprarungmailcom;
                                                                              } else if (_model.rejectedVendorUserData?.displayName == 'Arunachal front') {
                                                                                return containerUsersEmailRecord?.udciprgmailcom;
                                                                              } else {
                                                                                return containerUsersEmailRecord?.udc2iprgmailcom;
                                                                              }
                                                                            }(),
                                                                            notesheetNumber:
                                                                                _model.notesheetrefAllReject?.notesheetString,
                                                                            addressTo:
                                                                                'Deputy Director',
                                                                          );
                                                                        } else if (valueOrDefault<bool>(
                                                                            currentUserDocument
                                                                                ?.isDirector,
                                                                            false)) {
                                                                          await invoiceAcknowlegeApprovedAddRecord
                                                                              .reference
                                                                              .update({
                                                                            ...createApprovedAddRecordData(
                                                                              directorStatus: 10,
                                                                              feedbackDirector: _model.textController.text,
                                                                              dateofAproval: getCurrentTimestamp,
                                                                              datetimeDirector: getCurrentTimestamp,
                                                                              deputyStatus: 0,
                                                                              ispending: false,
                                                                              assitantStattus: 1,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'notesheetdetails': FieldValue.arrayUnion([
                                                                                  getNotesheetDetailsFirestoreData(
                                                                                    updateNotesheetDetailsStruct(
                                                                                      NotesheetDetailsStruct(
                                                                                        userrole: currentUserDisplayName,
                                                                                        createddate: getCurrentTimestamp,
                                                                                        feedback: _model.textController.text,
                                                                                      ),
                                                                                      clearUnsetFields: false,
                                                                                    ),
                                                                                    true,
                                                                                  )
                                                                                ]),
                                                                              },
                                                                            ),
                                                                          });

                                                                          await NotificationAdminRecord
                                                                              .collection
                                                                              .doc()
                                                                              .set({
                                                                            ...createNotificationAdminRecordData(
                                                                              created: getCurrentTimestamp,
                                                                              notesheetRef: _model.notesheetrefAllReject?.reference,
                                                                              assistantdashboard: true,
                                                                              assistantstate: valueOrDefault<int>(
                                                                                () {
                                                                                  if (_model.rejectedVendorUserData?.vendorId == 02) {
                                                                                    return 1;
                                                                                  } else if ((_model.rejectedVendorUserData?.vendorId == 03) || (_model.rejectedVendorUserData?.vendorId == 04) || (_model.rejectedVendorUserData?.vendorId == 06)) {
                                                                                    return 2;
                                                                                  } else {
                                                                                    return 3;
                                                                                  }
                                                                                }(),
                                                                                0,
                                                                              ),
                                                                              assistantTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readAssistant: false,
                                                                              isdeputy: true,
                                                                              readDd: false,
                                                                              ddTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isFoa: true,
                                                                              readFao: false,
                                                                              faoTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isDirector: true,
                                                                              readDirector: false,
                                                                              directorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected  ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              issecretary: true,
                                                                              readSc: false,
                                                                              scTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isVendor: true,
                                                                              vendorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( RS : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readVendor: false,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'userref': [
                                                                                  _model.notesheetrefAllReject?.userref
                                                                                ],
                                                                              },
                                                                            ),
                                                                          });
                                                                          await NotesheetRejectedCall
                                                                              .call(
                                                                            to: () {
                                                                              if ((_model.rejectedVendorUserData?.displayName == 'Arun Bhoomi') || (_model.rejectedVendorUserData?.displayName == 'Eastern Sentinel') || (_model.rejectedVendorUserData?.displayName == 'The Arunachal Times') || (_model.rejectedVendorUserData?.displayName == 'The Arunachal Pioneer') || (_model.rejectedVendorUserData?.displayName == 'The Dawn Lit Post')) {
                                                                                return containerUsersEmailRecord?.idciprarungmailcom;
                                                                              } else if (_model.rejectedVendorUserData?.displayName == 'Arunachal front') {
                                                                                return containerUsersEmailRecord?.udciprgmailcom;
                                                                              } else {
                                                                                return containerUsersEmailRecord?.udc2iprgmailcom;
                                                                              }
                                                                            }(),
                                                                            notesheetNumber:
                                                                                _model.notesheetrefAllReject?.notesheetString,
                                                                            addressTo:
                                                                                'FAO',
                                                                            cc: containerUsersEmailRecord?.ddipradvtgmailcom,
                                                                          );

                                                                          context
                                                                              .pushNamed(DirectorDashBoardWidget.routeName);

                                                                          ScaffoldMessenger.of(context)
                                                                              .showSnackBar(
                                                                            SnackBar(
                                                                              content: Text(
                                                                                'Notesheet Rejected !!',
                                                                                style: TextStyle(
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                              ),
                                                                              duration: Duration(milliseconds: 4000),
                                                                              backgroundColor: FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          );
                                                                        } else if (valueOrDefault<bool>(
                                                                            currentUserDocument
                                                                                ?.isFoa,
                                                                            false)) {
                                                                          await invoiceAcknowlegeApprovedAddRecord
                                                                              .reference
                                                                              .update({
                                                                            ...createApprovedAddRecordData(
                                                                              faoStatus: 10,
                                                                              feedbackFao: _model.textController.text,
                                                                              dateofAproval: getCurrentTimestamp,
                                                                              datetimeFao: getCurrentTimestamp,
                                                                              deputyStatus: 0,
                                                                              directorStatus: 10,
                                                                              assitantStattus: 1,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'notesheetdetails': FieldValue.arrayUnion([
                                                                                  getNotesheetDetailsFirestoreData(
                                                                                    updateNotesheetDetailsStruct(
                                                                                      NotesheetDetailsStruct(
                                                                                        userrole: currentUserDisplayName,
                                                                                        createddate: getCurrentTimestamp,
                                                                                        feedback: _model.textController.text,
                                                                                      ),
                                                                                      clearUnsetFields: false,
                                                                                    ),
                                                                                    true,
                                                                                  )
                                                                                ]),
                                                                              },
                                                                            ),
                                                                          });

                                                                          await NotificationAdminRecord
                                                                              .collection
                                                                              .doc()
                                                                              .set({
                                                                            ...createNotificationAdminRecordData(
                                                                              created: getCurrentTimestamp,
                                                                              notesheetRef: _model.notesheetrefAllReject?.reference,
                                                                              assistantdashboard: true,
                                                                              assistantstate: valueOrDefault<int>(
                                                                                () {
                                                                                  if (_model.rejectedVendorUserData?.vendorId == 02) {
                                                                                    return 1;
                                                                                  } else if ((_model.rejectedVendorUserData?.vendorId == 03) || (_model.rejectedVendorUserData?.vendorId == 04) || (_model.rejectedVendorUserData?.vendorId == 06)) {
                                                                                    return 2;
                                                                                  } else {
                                                                                    return 3;
                                                                                  }
                                                                                }(),
                                                                                0,
                                                                              ),
                                                                              assistantTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readAssistant: false,
                                                                              isdeputy: true,
                                                                              readDd: false,
                                                                              ddTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isFoa: true,
                                                                              readFao: false,
                                                                              faoTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected  ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isDirector: true,
                                                                              readDirector: false,
                                                                              directorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              issecretary: true,
                                                                              readSc: false,
                                                                              scTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isVendor: true,
                                                                              vendorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( RS : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readVendor: false,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'userref': [
                                                                                  _model.notesheetrefAllReject?.userref
                                                                                ],
                                                                              },
                                                                            ),
                                                                          });
                                                                          await NotesheetRejectedCall
                                                                              .call(
                                                                            to: containerUsersEmailRecord?.faoiprgmailcom,
                                                                            notesheetNumber:
                                                                                _model.notesheetrefAllReject?.notesheetString,
                                                                            cc: '${containerUsersEmailRecord?.ddipradvtgmailcom},${() {
                                                                              if ((_model.rejectedVendorUserData?.displayName == 'Arun Bhoomi') || (_model.rejectedVendorUserData?.displayName == 'Eastern Sentinel') || (_model.rejectedVendorUserData?.displayName == 'The Arunachal Times') || (_model.rejectedVendorUserData?.displayName == 'The Arunachal Pioneer') || (_model.rejectedVendorUserData?.displayName == 'The Dawn Lit Post')) {
                                                                                return containerUsersEmailRecord?.idciprarungmailcom;
                                                                              } else if (_model.rejectedVendorUserData?.displayName == 'Arunachal front') {
                                                                                return containerUsersEmailRecord?.udciprgmailcom;
                                                                              } else {
                                                                                return containerUsersEmailRecord?.udc2iprgmailcom;
                                                                              }
                                                                            }()}',
                                                                            addressTo:
                                                                                'Director',
                                                                          );

                                                                          context
                                                                              .goNamed(FaoDashBoardWidget.routeName);

                                                                          ScaffoldMessenger.of(context)
                                                                              .showSnackBar(
                                                                            SnackBar(
                                                                              content: Text(
                                                                                'Notesheet Rejected !!',
                                                                                style: TextStyle(
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                              ),
                                                                              duration: Duration(milliseconds: 4000),
                                                                              backgroundColor: FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          );
                                                                        } else if (valueOrDefault<bool>(
                                                                            currentUserDocument
                                                                                ?.undersSecretary,
                                                                            false)) {
                                                                          await invoiceAcknowlegeApprovedAddRecord
                                                                              .reference
                                                                              .update({
                                                                            ...createApprovedAddRecordData(
                                                                              deputyStatus: 0,
                                                                              directorStatus: 10,
                                                                              faoStatus: 10,
                                                                              ispending: false,
                                                                              assitantStattus: 1,
                                                                              statusUnderSecretary: 10,
                                                                              datetimeUnderSeceretary: getCurrentTimestamp,
                                                                              feedbackUnderSecretary: _model.textController.text,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'notesheetdetails': FieldValue.arrayUnion([
                                                                                  getNotesheetDetailsFirestoreData(
                                                                                    updateNotesheetDetailsStruct(
                                                                                      NotesheetDetailsStruct(
                                                                                        userrole: currentUserDisplayName,
                                                                                        createddate: getCurrentTimestamp,
                                                                                        feedback: _model.textController.text,
                                                                                      ),
                                                                                      clearUnsetFields: false,
                                                                                    ),
                                                                                    true,
                                                                                  )
                                                                                ]),
                                                                              },
                                                                            ),
                                                                          });

                                                                          await NotificationAdminRecord
                                                                              .collection
                                                                              .doc()
                                                                              .set({
                                                                            ...createNotificationAdminRecordData(
                                                                              created: getCurrentTimestamp,
                                                                              notesheetRef: _model.notesheetrefAllReject?.reference,
                                                                              assistantdashboard: true,
                                                                              assistantstate: valueOrDefault<int>(
                                                                                () {
                                                                                  if (_model.rejectedVendorUserData?.vendorId == 02) {
                                                                                    return 1;
                                                                                  } else if ((_model.rejectedVendorUserData?.vendorId == 03) || (_model.rejectedVendorUserData?.vendorId == 04) || (_model.rejectedVendorUserData?.vendorId == 06)) {
                                                                                    return 2;
                                                                                  } else {
                                                                                    return 3;
                                                                                  }
                                                                                }(),
                                                                                0,
                                                                              ),
                                                                              assistantTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readAssistant: false,
                                                                              isdeputy: true,
                                                                              readDd: false,
                                                                              ddTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isFoa: true,
                                                                              readFao: false,
                                                                              faoTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isDirector: true,
                                                                              readDirector: false,
                                                                              directorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              issecretary: true,
                                                                              readSc: false,
                                                                              scTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isVendor: true,
                                                                              vendorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( RS : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isUnderSc: true,
                                                                              underSCTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected  ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readUnderSC: false,
                                                                              readVendor: false,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'userref': [
                                                                                  _model.notesheetrefAllReject?.userref
                                                                                ],
                                                                              },
                                                                            ),
                                                                          });
                                                                          await NotesheetRejectedCall
                                                                              .call(
                                                                            to: containerUsersEmailRecord?.dyauniprgmailcom,
                                                                            notesheetNumber:
                                                                                _model.notesheetrefAllReject?.notesheetString,
                                                                            cc: '${containerUsersEmailRecord?.faoiprgmailcom},${containerUsersEmailRecord?.ddipradvtgmailcom},${() {
                                                                              if ((_model.rejectedVendorUserData?.displayName == 'Arun Bhoomi') || (_model.rejectedVendorUserData?.displayName == 'Eastern Sentinel') || (_model.rejectedVendorUserData?.displayName == 'The Arunachal Times') || (_model.rejectedVendorUserData?.displayName == 'The Arunachal Pioneer') || (_model.rejectedVendorUserData?.displayName == 'The Dawn Lit Post')) {
                                                                                return containerUsersEmailRecord?.idciprarungmailcom;
                                                                              } else if (_model.rejectedVendorUserData?.displayName == 'Arunachal front') {
                                                                                return containerUsersEmailRecord?.udciprgmailcom;
                                                                              } else {
                                                                                return containerUsersEmailRecord?.udc2iprgmailcom;
                                                                              }
                                                                            }()}',
                                                                            addressTo:
                                                                                'UnderSecretary',
                                                                          );

                                                                          context
                                                                              .goNamed(UnderSecretaryDashboardWidget.routeName);

                                                                          ScaffoldMessenger.of(context)
                                                                              .showSnackBar(
                                                                            SnackBar(
                                                                              content: Text(
                                                                                'Notesheet Rejected !!',
                                                                                style: TextStyle(
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                              ),
                                                                              duration: Duration(milliseconds: 4000),
                                                                              backgroundColor: FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          );
                                                                        } else if (valueOrDefault<bool>(
                                                                            currentUserDocument?.isSc,
                                                                            false)) {
                                                                          await invoiceAcknowlegeApprovedAddRecord
                                                                              .reference
                                                                              .update({
                                                                            ...createApprovedAddRecordData(
                                                                              statusSecretary: 10,
                                                                              feedbacksc: _model.textController.text,
                                                                              dateofAproval: getCurrentTimestamp,
                                                                              datetimeSc: getCurrentTimestamp,
                                                                              deputyStatus: 0,
                                                                              directorStatus: 10,
                                                                              faoStatus: 10,
                                                                              ispending: false,
                                                                              assitantStattus: 1,
                                                                              statusUnderSecretary: 10,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'notesheetdetails': FieldValue.arrayUnion([
                                                                                  getNotesheetDetailsFirestoreData(
                                                                                    updateNotesheetDetailsStruct(
                                                                                      NotesheetDetailsStruct(
                                                                                        userrole: currentUserDisplayName,
                                                                                        createddate: getCurrentTimestamp,
                                                                                        feedback: _model.textController.text,
                                                                                      ),
                                                                                      clearUnsetFields: false,
                                                                                    ),
                                                                                    true,
                                                                                  )
                                                                                ]),
                                                                              },
                                                                            ),
                                                                          });

                                                                          await NotificationAdminRecord
                                                                              .collection
                                                                              .doc()
                                                                              .set({
                                                                            ...createNotificationAdminRecordData(
                                                                              created: getCurrentTimestamp,
                                                                              notesheetRef: _model.notesheetrefAllReject?.reference,
                                                                              assistantdashboard: true,
                                                                              assistantstate: valueOrDefault<int>(
                                                                                () {
                                                                                  if (_model.rejectedVendorUserData?.vendorId == 02) {
                                                                                    return 1;
                                                                                  } else if ((_model.rejectedVendorUserData?.vendorId == 03) || (_model.rejectedVendorUserData?.vendorId == 04) || (_model.rejectedVendorUserData?.vendorId == 06)) {
                                                                                    return 2;
                                                                                  } else {
                                                                                    return 3;
                                                                                  }
                                                                                }(),
                                                                                0,
                                                                              ),
                                                                              assistantTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readAssistant: false,
                                                                              isdeputy: true,
                                                                              readDd: false,
                                                                              ddTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isFoa: true,
                                                                              readFao: false,
                                                                              faoTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isDirector: true,
                                                                              readDirector: false,
                                                                              directorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              issecretary: true,
                                                                              readSc: false,
                                                                              scTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected  ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              isVendor: true,
                                                                              vendorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( RS : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readUnderSC: false,
                                                                              isUnderSc: true,
                                                                              underSCTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefAllReject?.notesheetString} ) has been Rejected by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefAllReject?.totalAmount.toString()}).',
                                                                              readVendor: false,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'userref': [
                                                                                  _model.notesheetrefAllReject?.userref
                                                                                ],
                                                                              },
                                                                            ),
                                                                          });
                                                                          await NotesheetRejectedCall
                                                                              .call(
                                                                            to: containerUsersEmailRecord?.undersecretaryiprgmailcom,
                                                                            notesheetNumber:
                                                                                _model.notesheetrefAllReject?.notesheetString,
                                                                            cc: '${containerUsersEmailRecord?.dyauniprgmailcom},${containerUsersEmailRecord?.faoiprgmailcom},${containerUsersEmailRecord?.ddipradvtgmailcom},${() {
                                                                              if ((_model.rejectedVendorUserData?.displayName == 'Arun Bhoomi') || (_model.rejectedVendorUserData?.displayName == 'Eastern Sentinel') || (_model.rejectedVendorUserData?.displayName == 'The Arunachal Times') || (_model.rejectedVendorUserData?.displayName == 'The Arunachal Pioneer') || (_model.rejectedVendorUserData?.displayName == 'The Dawn Lit Post')) {
                                                                                return containerUsersEmailRecord?.idciprarungmailcom;
                                                                              } else if (_model.rejectedVendorUserData?.displayName == 'Arunachal front') {
                                                                                return containerUsersEmailRecord?.udciprgmailcom;
                                                                              } else {
                                                                                return containerUsersEmailRecord?.udc2iprgmailcom;
                                                                              }
                                                                            }()}',
                                                                            addressTo:
                                                                                'Secretary',
                                                                          );

                                                                          context
                                                                              .goNamed(SecretaryDashboardWidget.routeName);

                                                                          ScaffoldMessenger.of(context)
                                                                              .showSnackBar(
                                                                            SnackBar(
                                                                              content: Text(
                                                                                'Notesheet Rejected !!',
                                                                                style: TextStyle(
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                              ),
                                                                              duration: Duration(milliseconds: 4000),
                                                                              backgroundColor: FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          );
                                                                        }
                                                                      }

                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                              text: 'Reject',
                                                              options:
                                                                  FFButtonOptions(
                                                                width: MediaQuery.sizeOf(
                                                                            context)
                                                                        .width *
                                                                    0.15,
                                                                height: MediaQuery.sizeOf(
                                                                            context)
                                                                        .height *
                                                                    0.05,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        24.0,
                                                                        0.0,
                                                                        24.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color: Color(
                                                                    0xFFF13E3E),
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .spectral(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .fontStyle,
                                                                    ),
                                                                elevation: 3.0,
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: Colors
                                                                      .transparent,
                                                                  width: 1.0,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            0.0),
                                                              ),
                                                            ),
                                                          ),
                                                          Builder(
                                                            builder: (context) =>
                                                                FFButtonWidget(
                                                              onPressed: _model
                                                                      .reject
                                                                  ? null
                                                                  : () async {
                                                                      if (_model.formKey.currentState ==
                                                                              null ||
                                                                          !_model
                                                                              .formKey
                                                                              .currentState!
                                                                              .validate()) {
                                                                        return;
                                                                      }
                                                                      _model.notesheetrefall =
                                                                          await ApprovedAddRecord.getDocumentOnce(
                                                                              widget.approvedref!);
                                                                      var confirmDialogResponse = await showDialog<
                                                                              bool>(
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (alertDialogContext) {
                                                                              return AlertDialog(
                                                                                title: Text('Alert !!'),
                                                                                content: Text('Are you sure you want to approve ?'),
                                                                                actions: [
                                                                                  TextButton(
                                                                                    onPressed: () => Navigator.pop(alertDialogContext, false),
                                                                                    child: Text('Cancel'),
                                                                                  ),
                                                                                  TextButton(
                                                                                    onPressed: () => Navigator.pop(alertDialogContext, true),
                                                                                    child: Text('Confirm'),
                                                                                  ),
                                                                                ],
                                                                              );
                                                                            },
                                                                          ) ??
                                                                          false;
                                                                      if (confirmDialogResponse) {
                                                                        _model.approove =
                                                                            true;
                                                                        safeSetState(
                                                                            () {});
                                                                        if (valueOrDefault<bool>(
                                                                            currentUserDocument
                                                                                ?.isDeputy,
                                                                            false)) {
                                                                          await invoiceAcknowlegeApprovedAddRecord
                                                                              .reference
                                                                              .update({
                                                                            ...createApprovedAddRecordData(
                                                                              deputyStatus: 2,
                                                                              feedbackDeputy: _model.textController.text,
                                                                              ispending: true,
                                                                              dateofAproval: getCurrentTimestamp,
                                                                              directorStatus: 0,
                                                                              dateTimeDD: getCurrentTimestamp,
                                                                              assitantStattus: 3,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'notesheetdetails': FieldValue.arrayUnion([
                                                                                  getNotesheetDetailsFirestoreData(
                                                                                    updateNotesheetDetailsStruct(
                                                                                      NotesheetDetailsStruct(
                                                                                        userrole: currentUserDisplayName,
                                                                                        createddate: getCurrentTimestamp,
                                                                                        feedback: _model.textController.text,
                                                                                      ),
                                                                                      clearUnsetFields: false,
                                                                                    ),
                                                                                    true,
                                                                                  )
                                                                                ]),
                                                                              },
                                                                            ),
                                                                          });

                                                                          await NotificationAdminRecord
                                                                              .collection
                                                                              .doc()
                                                                              .set(createNotificationAdminRecordData(
                                                                                created: getCurrentTimestamp,
                                                                                notesheetRef: _model.notesheetrefall?.reference,
                                                                                ddTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}) and submitted to FAO for approval.',
                                                                                isdeputy: true,
                                                                                readDd: false,
                                                                                directorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}) and submitted for your approval. Please review and take necessary action.',
                                                                                isDirector: true,
                                                                                readDirector: false,
                                                                              ));
                                                                          await FaoNotesheetCall
                                                                              .call(
                                                                            notesheetNumber:
                                                                                _model.notesheetrefall?.notesheetString,
                                                                            amount:
                                                                                _model.notesheetrefall?.totalAmount.toString(),
                                                                            to: containerUsersEmailRecord?.faoiprgmailcom,
                                                                          );

                                                                          context
                                                                              .pushNamed(DeputyDashboardWidget.routeName);
                                                                        } else if (valueOrDefault<bool>(
                                                                            currentUserDocument
                                                                                ?.isDirector,
                                                                            false)) {
                                                                          await invoiceAcknowlegeApprovedAddRecord
                                                                              .reference
                                                                              .update({
                                                                            ...createApprovedAddRecordData(
                                                                              directorStatus: 2,
                                                                              feedbackDirector: _model.textController.text,
                                                                              faoStatus: 0,
                                                                              datetimeDirector: getCurrentTimestamp,
                                                                              dateofAproval: getCurrentTimestamp,
                                                                              datetimeSc: getCurrentTimestamp,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'notesheetdetails': FieldValue.arrayUnion([
                                                                                  getNotesheetDetailsFirestoreData(
                                                                                    updateNotesheetDetailsStruct(
                                                                                      NotesheetDetailsStruct(
                                                                                        userrole: currentUserDisplayName,
                                                                                        createddate: getCurrentTimestamp,
                                                                                        feedback: _model.textController.text,
                                                                                      ),
                                                                                      clearUnsetFields: false,
                                                                                    ),
                                                                                    true,
                                                                                  )
                                                                                ]),
                                                                              },
                                                                            ),
                                                                          });

                                                                          await NotificationAdminRecord
                                                                              .collection
                                                                              .doc()
                                                                              .set(createNotificationAdminRecordData(
                                                                                created: getCurrentTimestamp,
                                                                                notesheetRef: _model.notesheetrefall?.reference,
                                                                                directorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}) and submitted to Director for approval.',
                                                                                isDirector: true,
                                                                                readDirector: false,
                                                                                faoTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}) and submitted for your approval. Please review and take necessary action.',
                                                                                isFoa: true,
                                                                                readFao: false,
                                                                              ));
                                                                          await DirectorNotesheetCall
                                                                              .call(
                                                                            to: containerUsersEmailRecord?.dyauniprgmailcom,
                                                                            notesheetNumber:
                                                                                _model.notesheetrefall?.notesheetString,
                                                                            amount:
                                                                                _model.notesheetrefall?.totalAmount.toString(),
                                                                            regardsFrom:
                                                                                'FAO',
                                                                            addressTo:
                                                                                'Director',
                                                                          );

                                                                          context
                                                                              .pushNamed(DirectorDashBoardWidget.routeName);
                                                                        } else if (valueOrDefault<bool>(
                                                                            currentUserDocument
                                                                                ?.isFoa,
                                                                            false)) {
                                                                          await invoiceAcknowlegeApprovedAddRecord
                                                                              .reference
                                                                              .update({
                                                                            ...createApprovedAddRecordData(
                                                                              feedbackFao: _model.textController.text,
                                                                              dateofAproval: getCurrentTimestamp,
                                                                              totalAmount: invoiceAcknowlegeApprovedAddRecord.totalAmount,
                                                                              isAssistantpending: false,
                                                                              datetimeFao: getCurrentTimestamp,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'notesheetdetails': FieldValue.arrayUnion([
                                                                                  getNotesheetDetailsFirestoreData(
                                                                                    updateNotesheetDetailsStruct(
                                                                                      NotesheetDetailsStruct(
                                                                                        userrole: currentUserDisplayName,
                                                                                        createddate: getCurrentTimestamp,
                                                                                        feedback: _model.textController.text,
                                                                                      ),
                                                                                      clearUnsetFields: false,
                                                                                    ),
                                                                                    true,
                                                                                  )
                                                                                ]),
                                                                              },
                                                                            ),
                                                                          });
                                                                          if (invoiceAcknowlegeApprovedAddRecord.totalAmount >
                                                                              35000.0) {
                                                                            await showDialog(
                                                                              barrierDismissible: false,
                                                                              context: context,
                                                                              builder: (dialogContext) {
                                                                                return Dialog(
                                                                                  elevation: 0,
                                                                                  insetPadding: EdgeInsets.zero,
                                                                                  backgroundColor: Colors.transparent,
                                                                                  alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                                  child: GestureDetector(
                                                                                    onTap: () {
                                                                                      FocusScope.of(dialogContext).unfocus();
                                                                                      FocusManager.instance.primaryFocus?.unfocus();
                                                                                    },
                                                                                    child: Container(
                                                                                      height: MediaQuery.sizeOf(context).height * 0.4,
                                                                                      width: MediaQuery.sizeOf(context).width * 0.6,
                                                                                      child: SelectDepartmentofInvoiceWidget(
                                                                                        approvedref: widget.approvedref!,
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              },
                                                                            );
                                                                          } else {
                                                                            await showDialog(
                                                                              barrierDismissible: false,
                                                                              context: context,
                                                                              builder: (dialogContext) {
                                                                                return Dialog(
                                                                                  elevation: 0,
                                                                                  insetPadding: EdgeInsets.zero,
                                                                                  backgroundColor: Colors.transparent,
                                                                                  alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                                  child: GestureDetector(
                                                                                    onTap: () {
                                                                                      FocusScope.of(dialogContext).unfocus();
                                                                                      FocusManager.instance.primaryFocus?.unfocus();
                                                                                    },
                                                                                    child: Container(
                                                                                      height: MediaQuery.sizeOf(context).height * 0.5,
                                                                                      width: MediaQuery.sizeOf(context).width * 0.6,
                                                                                      child: SelectDepartmentofInvoiceWidget(
                                                                                        approvedref: widget.approvedref!,
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              },
                                                                            );
                                                                          }
                                                                        } else if (valueOrDefault<bool>(
                                                                            currentUserDocument
                                                                                ?.undersSecretary,
                                                                            false)) {
                                                                          await invoiceAcknowlegeApprovedAddRecord
                                                                              .reference
                                                                              .update({
                                                                            ...createApprovedAddRecordData(
                                                                              ispending: true,
                                                                              isaprroved: false,
                                                                              dateofAproval: getCurrentTimestamp,
                                                                              statusUnderSecretary: 2,
                                                                              datetimeUnderSeceretary: getCurrentTimestamp,
                                                                              feedbackUnderSecretary: _model.textController.text,
                                                                              statusSecretary: 0,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'notesheetdetails': FieldValue.arrayUnion([
                                                                                  getNotesheetDetailsFirestoreData(
                                                                                    updateNotesheetDetailsStruct(
                                                                                      NotesheetDetailsStruct(
                                                                                        userrole: currentUserDisplayName,
                                                                                        createddate: getCurrentTimestamp,
                                                                                        feedback: _model.textController.text,
                                                                                      ),
                                                                                      clearUnsetFields: false,
                                                                                    ),
                                                                                    true,
                                                                                  )
                                                                                ]),
                                                                              },
                                                                            ),
                                                                          });

                                                                          await NotificationAdminRecord
                                                                              .collection
                                                                              .doc()
                                                                              .set(createNotificationAdminRecordData(
                                                                                created: getCurrentTimestamp,
                                                                                notesheetRef: _model.notesheetrefall?.reference,
                                                                                underSCTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved  and sent to Secretary for approval ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}).',
                                                                                isUnderSc: true,
                                                                                readUnderSC: false,
                                                                                scTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved  by ${currentUserDisplayName} ( Rs :  ${_model.notesheetrefall?.totalAmount.toString()}) and submitted for your approval. Please review and take necessary action.',
                                                                                issecretary: true,
                                                                                readSc: false,
                                                                              ));
                                                                          await DirectorNotesheetCall
                                                                              .call(
                                                                            to: containerUsersEmailRecord?.diprarunsecretarygmailcom,
                                                                            notesheetNumber:
                                                                                _model.notesheetrefall?.notesheetString,
                                                                            amount:
                                                                                _model.notesheetrefall?.totalAmount.toString(),
                                                                            regardsFrom:
                                                                                'UnderSecretary',
                                                                            addressTo:
                                                                                'Secretary',
                                                                          );

                                                                          context
                                                                              .pushNamed(UnderSecretaryDashboardWidget.routeName);
                                                                        } else if (valueOrDefault<bool>(
                                                                            currentUserDocument?.isSc,
                                                                            false)) {
                                                                          await invoiceAcknowlegeApprovedAddRecord
                                                                              .reference
                                                                              .update({
                                                                            ...createApprovedAddRecordData(
                                                                              statusSecretary: 2,
                                                                              feedbacksc: _model.textController.text,
                                                                              ispending: false,
                                                                              isaprroved: true,
                                                                              dateofAproval: getCurrentTimestamp,
                                                                              faoStatus: 5,
                                                                              accountantStatus: 1,
                                                                              deputyStatus: 5,
                                                                              directorStatus: 5,
                                                                              datetimeSc: getCurrentTimestamp,
                                                                              assitantStattus: 5,
                                                                              statusUnderSecretary: 5,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'notesheetdetails': FieldValue.arrayUnion([
                                                                                  getNotesheetDetailsFirestoreData(
                                                                                    updateNotesheetDetailsStruct(
                                                                                      NotesheetDetailsStruct(
                                                                                        userrole: currentUserDisplayName,
                                                                                        createddate: getCurrentTimestamp,
                                                                                        feedback: _model.textController.text,
                                                                                      ),
                                                                                      clearUnsetFields: false,
                                                                                    ),
                                                                                    true,
                                                                                  )
                                                                                ]),
                                                                              },
                                                                            ),
                                                                          });
                                                                          _model.budgetDeatils =
                                                                              await queryAdmindataRecordOnce(
                                                                            singleRecord:
                                                                                true,
                                                                          ).then((s) => s.firstOrNull);

                                                                          await _model
                                                                              .budgetDeatils!
                                                                              .reference
                                                                              .update(createAdmindataRecordData(
                                                                            budget:
                                                                                valueOrDefault<double>(
                                                                              functions.subtractBudget(_model.budgetDeatils!.budget, invoiceAcknowlegeApprovedAddRecord.totalAmount),
                                                                              0.0,
                                                                            ),
                                                                          ));
                                                                          _model.vendorRef2 = await UsersRecord.getDocumentOnce(_model
                                                                              .notesheetrefall!
                                                                              .userref!);

                                                                          await NotificationAdminRecord
                                                                              .collection
                                                                              .doc()
                                                                              .set({
                                                                            ...createNotificationAdminRecordData(
                                                                              created: getCurrentTimestamp,
                                                                              notesheetRef: _model.notesheetrefall?.reference,
                                                                              assistantstate: valueOrDefault<int>(
                                                                                () {
                                                                                  if (_model.vendorRef2?.vendorId == 02) {
                                                                                    return 1;
                                                                                  } else if ((_model.vendorRef2?.vendorId == 04) || (_model.vendorRef2?.vendorId == 03) || (_model.vendorRef2?.vendorId == 06)) {
                                                                                    return 2;
                                                                                  } else {
                                                                                    return 3;
                                                                                  }
                                                                                }(),
                                                                                0,
                                                                              ),
                                                                              assistantdashboard: true,
                                                                              assistantTitle: ' A new NoteSheet ( NoteSheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefall?.notesheetString}).Please review and take necessary action.',
                                                                              readAssistant: false,
                                                                              vendorTitle: ' A new NoteSheet ( NoteSheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}).',
                                                                              isVendor: true,
                                                                              ddTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}).',
                                                                              isdeputy: true,
                                                                              readDd: false,
                                                                              directorTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}).',
                                                                              isDirector: true,
                                                                              readDirector: false,
                                                                              faoTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}).',
                                                                              isFoa: true,
                                                                              readFao: false,
                                                                              readSc: false,
                                                                              issecretary: true,
                                                                              scTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved  ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}).',
                                                                              isUnderSc: true,
                                                                              readUnderSC: false,
                                                                              underSCTitle: ' A new Notesheet ( Notesheet number : ${_model.notesheetrefall?.notesheetString} ) has been approved by ${currentUserDisplayName} ( Rs : ${_model.notesheetrefall?.totalAmount.toString()}).',
                                                                              readVendor: false,
                                                                            ),
                                                                            ...mapToFirestore(
                                                                              {
                                                                                'userref': [
                                                                                  _model.vendorRef2?.reference
                                                                                ],
                                                                              },
                                                                            ),
                                                                          });
                                                                          await ApprovedTFaoCall
                                                                              .call(
                                                                            to: containerUsersEmailRecord?.undersecretaryiprgmailcom,
                                                                            notesheetNumber:
                                                                                _model.notesheetrefall?.notesheetString,
                                                                            amount:
                                                                                _model.notesheetrefall?.totalAmount.toString(),
                                                                            cc: '${containerUsersEmailRecord?.dyauniprgmailcom},${containerUsersEmailRecord?.faoiprgmailcom},${containerUsersEmailRecord?.ddipradvtgmailcom},${() {
                                                                              if ((_model.vendorRef2?.displayName == 'Arun Bhoomi') || (_model.vendorRef2?.displayName == 'Eastern Sentinel') || (_model.vendorRef2?.displayName == 'The Arunachal Times') || (_model.vendorRef2?.displayName == 'The Arunachal Pioneer') || (_model.vendorRef2?.displayName == 'The Dawn Lit Post')) {
                                                                                return containerUsersEmailRecord?.idciprarungmailcom;
                                                                              } else if (_model.vendorRef2?.displayName == 'Arunachal front') {
                                                                                return containerUsersEmailRecord?.udciprgmailcom;
                                                                              } else {
                                                                                return containerUsersEmailRecord?.udc2iprgmailcom;
                                                                              }
                                                                            }()}',
                                                                          );

                                                                          await UploadSanctionCall
                                                                              .call(
                                                                            to: () {
                                                                              if ((_model.vendorRef2?.displayName == 'Arun Bhoomi') || (_model.vendorRef2?.displayName == 'Eastern Sentinel') || (_model.vendorRef2?.displayName == 'The Arunachal Times') || (_model.vendorRef2?.displayName == 'The Arunachal Pioneer') || (_model.vendorRef2?.displayName == 'The Dawn Lit Post')) {
                                                                                return containerUsersEmailRecord?.idciprarungmailcom;
                                                                              } else if (_model.vendorRef2?.displayName == 'Arunachal front') {
                                                                                return containerUsersEmailRecord?.udciprgmailcom;
                                                                              } else {
                                                                                return containerUsersEmailRecord?.udc2iprgmailcom;
                                                                              }
                                                                            }(),
                                                                            notesheetNumber:
                                                                                _model.notesheetrefall?.notesheetString,
                                                                          );

                                                                          context
                                                                              .pushNamed(SecretaryDashboardWidget.routeName);
                                                                        }
                                                                      }

                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                              text: 'Approve',
                                                              options:
                                                                  FFButtonOptions(
                                                                width: MediaQuery.sizeOf(
                                                                            context)
                                                                        .width *
                                                                    0.15,
                                                                height: MediaQuery.sizeOf(
                                                                            context)
                                                                        .height *
                                                                    0.05,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        24.0,
                                                                        0.0,
                                                                        24.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color: Color(
                                                                    0xFF60E44B),
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .spectral(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Colors
                                                                          .white,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                                elevation: 3.0,
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: Colors
                                                                      .transparent,
                                                                  width: 1.0,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            0.0),
                                                              ),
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
                                      ),
                                    if (!(invoiceAcknowlegeApprovedAddRecord
                                        .notesheetdetails.isNotEmpty))
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          if ((invoiceAcknowlegeApprovedAddRecord
                                                      .statusSecretary ==
                                                  2) ||
                                              (invoiceAcknowlegeApprovedAddRecord
                                                      .statusSecretary ==
                                                  1))
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 8.0, 0.0, 0.0),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.4,
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.3,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  border: Border.all(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 0.0, 20.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets.all(
                                                            15.0),
                                                        child: Text(
                                                          'Secretary',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                0.4,
                                                        height:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .height *
                                                                0.17,
                                                        decoration:
                                                            BoxDecoration(
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .tertiary,
                                                          ),
                                                        ),
                                                        child:
                                                            SingleChildScrollView(
                                                          controller: _model
                                                              .columnController6,
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        -1.0,
                                                                        -1.0),
                                                                child: Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              10.0),
                                                                  child: Text(
                                                                    invoiceAcknowlegeApprovedAddRecord
                                                                        .feedbacksc,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.spectral(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        1.0,
                                                                        1.0),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          5.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    dateTimeFormat(
                                                                        "MMM-dd-yyyy - hh:mm a",
                                                                        invoiceAcknowlegeApprovedAddRecord
                                                                            .datetimeSc!),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.spectral(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).success,
                                                                          fontSize:
                                                                              14.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if ((invoiceAcknowlegeApprovedAddRecord
                                                      .statusUnderSecretary ==
                                                  2) ||
                                              (invoiceAcknowlegeApprovedAddRecord
                                                      .statusUnderSecretary ==
                                                  1))
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 8.0, 0.0, 0.0),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.4,
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.3,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  border: Border.all(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 0.0, 20.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets.all(
                                                            15.0),
                                                        child: Text(
                                                          'Under Secretary',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                0.4,
                                                        height:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .height *
                                                                0.17,
                                                        decoration:
                                                            BoxDecoration(
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .tertiary,
                                                          ),
                                                        ),
                                                        child:
                                                            SingleChildScrollView(
                                                          controller: _model
                                                              .columnController7,
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        -1.0,
                                                                        -1.0),
                                                                child: Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              10.0),
                                                                  child: Text(
                                                                    invoiceAcknowlegeApprovedAddRecord
                                                                        .feedbackUnderSecretary,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.spectral(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        1.0,
                                                                        1.0),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          5.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    dateTimeFormat(
                                                                        "MMM-dd-yyyy - hh:mm a",
                                                                        invoiceAcknowlegeApprovedAddRecord
                                                                            .datetimeUnderSeceretary!),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.spectral(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).success,
                                                                          fontSize:
                                                                              14.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if ((invoiceAcknowlegeApprovedAddRecord
                                                      .faoStatus ==
                                                  2) ||
                                              (invoiceAcknowlegeApprovedAddRecord
                                                      .faoStatus ==
                                                  1))
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 8.0, 0.0, 0.0),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.4,
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.3,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  border: Border.all(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 0.0, 20.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets.all(
                                                            15.0),
                                                        child: Text(
                                                          'Director',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                0.4,
                                                        height:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .height *
                                                                0.17,
                                                        decoration:
                                                            BoxDecoration(
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .tertiary,
                                                          ),
                                                        ),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      -1.0,
                                                                      -1.0),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .all(
                                                                            10.0),
                                                                child: Text(
                                                                  invoiceAcknowlegeApprovedAddRecord
                                                                      .feedbackFao,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .spectral(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      1.0, 1.0),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            5.0,
                                                                            0.0),
                                                                child: Text(
                                                                  dateTimeFormat(
                                                                      "MMM-dd-yyyy - hh:mm a",
                                                                      invoiceAcknowlegeApprovedAddRecord
                                                                          .datetimeFao!),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .spectral(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .success,
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if ((invoiceAcknowlegeApprovedAddRecord
                                                      .directorStatus ==
                                                  2) ||
                                              (invoiceAcknowlegeApprovedAddRecord
                                                      .directorStatus ==
                                                  1))
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 8.0, 0.0, 0.0),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.4,
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.3,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  border: Border.all(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 0.0, 20.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets.all(
                                                            15.0),
                                                        child: Text(
                                                          'FAO',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                0.4,
                                                        height:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .height *
                                                                0.17,
                                                        decoration:
                                                            BoxDecoration(
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .tertiary,
                                                          ),
                                                        ),
                                                        child:
                                                            SingleChildScrollView(
                                                          controller: _model
                                                              .columnController8,
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        -1.0,
                                                                        -1.0),
                                                                child: Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              10.0),
                                                                  child: Text(
                                                                    valueOrDefault<
                                                                        String>(
                                                                      invoiceAcknowlegeApprovedAddRecord
                                                                          .feedbackDirector,
                                                                      'abc',
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.spectral(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        1.0,
                                                                        1.0),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          5.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    dateTimeFormat(
                                                                        "MMM-dd-yyyy - hh:mm a",
                                                                        invoiceAcknowlegeApprovedAddRecord
                                                                            .datetimeDirector!),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.spectral(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).success,
                                                                          fontSize:
                                                                              14.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if ((invoiceAcknowlegeApprovedAddRecord
                                                      .deputyStatus ==
                                                  2) ||
                                              (invoiceAcknowlegeApprovedAddRecord
                                                      .deputyStatus ==
                                                  1))
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 8.0, 0.0, 0.0),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.4,
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.3,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  border: Border.all(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 0.0, 20.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets.all(
                                                            15.0),
                                                        child: Text(
                                                          'Deputy Director',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                0.4,
                                                        height:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .height *
                                                                0.17,
                                                        decoration:
                                                            BoxDecoration(
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .tertiary,
                                                          ),
                                                        ),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      -1.0,
                                                                      -1.0),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .all(
                                                                            10.0),
                                                                child: Text(
                                                                  valueOrDefault<
                                                                      String>(
                                                                    invoiceAcknowlegeApprovedAddRecord
                                                                        .feedbackDeputy,
                                                                    'abc',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .spectral(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      1.0, 1.0),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            5.0,
                                                                            0.0),
                                                                child: Text(
                                                                  dateTimeFormat(
                                                                      "MMM-dd-yyyy - hh:mm a",
                                                                      invoiceAcknowlegeApprovedAddRecord
                                                                          .dateTimeDD!),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .spectral(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .success,
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 8.0, 0.0, 10.0),
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.4,
                                              height: MediaQuery.sizeOf(context)
                                                      .height *
                                                  0.3,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsets.all(15.0),
                                                      child: Text(
                                                        () {
                                                          if (invoiceAcknowlegeApprovedAddRecord
                                                                  .division ==
                                                              1) {
                                                            return 'UDC - 2 ';
                                                          } else if (invoiceAcknowlegeApprovedAddRecord
                                                                  .division ==
                                                              2) {
                                                            return 'LDC - 1';
                                                          } else {
                                                            return 'UDC - 1';
                                                          }
                                                        }(),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelLarge
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .spectral(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelLarge
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.4,
                                                      height: MediaQuery.sizeOf(
                                                                  context)
                                                              .height *
                                                          0.17,
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .tertiary,
                                                        ),
                                                      ),
                                                      child:
                                                          SingleChildScrollView(
                                                        controller: _model
                                                            .columnController9,
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      -1.0,
                                                                      -1.0),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .all(
                                                                            10.0),
                                                                child: Text(
                                                                  invoiceAcknowlegeApprovedAddRecord
                                                                      .assitantFeedback,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .spectral(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      1.0, 1.0),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            5.0,
                                                                            0.0),
                                                                child: Text(
                                                                  dateTimeFormat(
                                                                      "MMM-dd-yyyy - hh:mm a",
                                                                      invoiceAcknowlegeApprovedAddRecord
                                                                          .dateTimeAssistant!),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .spectral(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .success,
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    if (invoiceAcknowlegeApprovedAddRecord
                                        .notesheetdetails.isNotEmpty)
                                      Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.4,
                                        child: Builder(
                                          builder: (context) {
                                            final notedetails =
                                                invoiceAcknowlegeApprovedAddRecord
                                                    .notesheetdetails
                                                    .toList();

                                            return ListView.builder(
                                              padding: EdgeInsets.zero,
                                              shrinkWrap: true,
                                              scrollDirection: Axis.vertical,
                                              itemCount: notedetails.length,
                                              itemBuilder:
                                                  (context, notedetailsIndex) {
                                                final notedetailsItem =
                                                    notedetails[
                                                        notedetailsIndex];
                                                return Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 8.0, 0.0, 10.0),
                                                  child: Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.4,
                                                    height: MediaQuery.sizeOf(
                                                                context)
                                                            .height *
                                                        0.3,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      border: Border.all(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    15.0),
                                                            child: Text(
                                                              notedetailsItem
                                                                  .userrole,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .labelLarge
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .spectral(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelLarge
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelLarge
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                          Container(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                0.4,
                                                            height: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .height *
                                                                0.17,
                                                            decoration:
                                                                BoxDecoration(
                                                              border:
                                                                  Border.all(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .tertiary,
                                                              ),
                                                            ),
                                                            child:
                                                                SingleChildScrollView(
                                                              controller: _model
                                                                  .columnController10,
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                    child:
                                                                        Padding(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              10.0),
                                                                      child:
                                                                          Text(
                                                                        notedetailsItem
                                                                            .feedback,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.spectral(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            1.0,
                                                                            1.0),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          5.0,
                                                                          0.0),
                                                                      child:
                                                                          Text(
                                                                        dateTimeFormat(
                                                                            "MMM-dd-yyyy-hh:mm a",
                                                                            notedetailsItem.createddate!),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.spectral(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).success,
                                                                              fontSize: 14.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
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
                      ],
                    ),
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
