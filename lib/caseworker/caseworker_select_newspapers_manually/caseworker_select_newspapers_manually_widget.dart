import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/loadingindicator_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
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
import 'caseworker_select_newspapers_manually_model.dart';
export 'caseworker_select_newspapers_manually_model.dart';

class CaseworkerSelectNewspapersManuallyWidget extends StatefulWidget {
  const CaseworkerSelectNewspapersManuallyWidget({
    super.key,
    required this.docRef,
  });

  final DocumentReference? docRef;

  static String routeName = 'Caseworker_select_newspapers_manually';
  static String routePath = '/caseworkerSelectNewspapersManually';

  @override
  State<CaseworkerSelectNewspapersManuallyWidget> createState() =>
      _CaseworkerSelectNewspapersManuallyWidgetState();
}

class _CaseworkerSelectNewspapersManuallyWidgetState
    extends State<CaseworkerSelectNewspapersManuallyWidget> {
  late CaseworkerSelectNewspapersManuallyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => CaseworkerSelectNewspapersManuallyModel());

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

    return StreamBuilder<AdvertisementRecord>(
      stream: AdvertisementRecord.getDocument(widget.docRef!),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: Container(
                width: MediaQuery.sizeOf(context).width * 2.0,
                height: MediaQuery.sizeOf(context).height * 2.0,
                child: LoadingindicatorWidget(),
              ),
            ),
          );
        }

        final caseworkerSelectNewspapersManuallyAdvertisementRecord =
            snapshot.data!;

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
              child: SingleChildScrollView(
                controller: _model.columnController1,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(50.0, 15.0, 50.0, 0.0),
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: MediaQuery.sizeOf(context).height * 0.1,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              10.0, 0.0, 10.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if (!_model.isClicked)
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
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              fontSize: 24.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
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
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 20.0, 0.0),
                                    child: FlutterFlowIconButton(
                                      borderColor: Colors.transparent,
                                      borderRadius: 8.0,
                                      borderWidth: 1.0,
                                      buttonSize: 50.0,
                                      fillColor: Color(0xFFE5F4F1),
                                      icon: Icon(
                                        Icons.person_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        size: 30.0,
                                      ),
                                      onPressed: () async {
                                        context.pushNamed(
                                            ProfilePageWidget.routeName);
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          50.0, 20.0, 50.0, 20.0),
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: MediaQuery.sizeOf(context).height * 1.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(30.0),
                          child: SingleChildScrollView(
                            controller: _model.columnController2,
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Text(
                                    'Select Newspaper',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.spectral(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          fontSize: 25.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                if ((caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .isbothnationalandlocal ==
                                        true) ||
                                    (caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .localnewspapers ==
                                        true))
                                  Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 10.0),
                                      child: Text(
                                        'Local Newspaper',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.spectral(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              fontSize: 20.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                if ((caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .isbothnationalandlocal ==
                                        true) ||
                                    (caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .localnewspapers ==
                                        true))
                                  StreamBuilder<List<UsersRecord>>(
                                    stream: queryUsersRecord(
                                      queryBuilder: (usersRecord) => usersRecord
                                          .where(
                                            'isVendor',
                                            isEqualTo: true,
                                          )
                                          .where(
                                            'localnewspapers',
                                            isEqualTo: true,
                                          )
                                          .orderBy('vendorId'),
                                    ),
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
                                      List<UsersRecord>
                                          listViewUsersRecordList =
                                          snapshot.data!;

                                      return ListView.builder(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount:
                                            listViewUsersRecordList.length,
                                        itemBuilder: (context, listViewIndex) {
                                          final listViewUsersRecord =
                                              listViewUsersRecordList[
                                                  listViewIndex];
                                          return Material(
                                            color: Colors.transparent,
                                            child: Theme(
                                              data: ThemeData(
                                                checkboxTheme:
                                                    CheckboxThemeData(
                                                  visualDensity:
                                                      VisualDensity.compact,
                                                  materialTapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                ),
                                                unselectedWidgetColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                              ),
                                              child: CheckboxListTile(
                                                value: _model
                                                        .checkboxListTileValueMap1[
                                                    listViewUsersRecord] ??= false,
                                                onChanged: (newValue) async {
                                                  safeSetState(() => _model
                                                              .checkboxListTileValueMap1[
                                                          listViewUsersRecord] =
                                                      newValue!);
                                                  if (newValue!) {
                                                    _model.isClicked = true;
                                                    safeSetState(() {});
                                                    if (FFAppState()
                                                            .allotednewspapers
                                                            .contains(
                                                                listViewUsersRecord
                                                                    .reference) ==
                                                        false) {
                                                      FFAppState()
                                                          .addToSelectednewspaperlist(
                                                              listViewUsersRecord
                                                                  .displayName);
                                                      FFAppState()
                                                          .addToAllotednewspapers(
                                                              listViewUsersRecord
                                                                  .reference);
                                                      safeSetState(() {});
                                                    }
                                                  } else {
                                                    _model.isClicked = false;
                                                    safeSetState(() {});
                                                    if (FFAppState()
                                                            .allotednewspapers
                                                            .contains(
                                                                listViewUsersRecord
                                                                    .reference) ==
                                                        true) {
                                                      FFAppState()
                                                          .removeFromSelectednewspaperlist(
                                                              listViewUsersRecord
                                                                  .displayName);
                                                      FFAppState()
                                                          .removeFromAllotednewspapers(
                                                              listViewUsersRecord
                                                                  .reference);
                                                      safeSetState(() {});
                                                    }
                                                  }
                                                },
                                                title: Text(
                                                  listViewUsersRecord
                                                      .displayName,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleLarge
                                                      .override(
                                                        font: GoogleFonts
                                                            .spectral(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                                tileColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                activeColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                checkColor:
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                dense: false,
                                                controlAffinity:
                                                    ListTileControlAffinity
                                                        .leading,
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                if ((caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .isbothnationalandlocal ==
                                        true) ||
                                    (caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .regionalNewspaper ==
                                        true))
                                  Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 10.0),
                                      child: Text(
                                        'Regional Newspaper',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.spectral(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              fontSize: 20.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                if ((caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .isbothnationalandlocal ==
                                        true) ||
                                    (caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .regionalNewspaper ==
                                        true))
                                  StreamBuilder<List<UsersRecord>>(
                                    stream: queryUsersRecord(
                                      queryBuilder: (usersRecord) => usersRecord
                                          .where(
                                            'isVendor',
                                            isEqualTo: true,
                                          )
                                          .where(
                                            'RegionalNewspaper',
                                            isEqualTo: true,
                                          )
                                          .orderBy('display_name'),
                                    ),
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
                                      List<UsersRecord>
                                          listViewUsersRecordList =
                                          snapshot.data!;

                                      return ListView.builder(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount:
                                            listViewUsersRecordList.length,
                                        itemBuilder: (context, listViewIndex) {
                                          final listViewUsersRecord =
                                              listViewUsersRecordList[
                                                  listViewIndex];
                                          return Material(
                                            color: Colors.transparent,
                                            child: Theme(
                                              data: ThemeData(
                                                checkboxTheme:
                                                    CheckboxThemeData(
                                                  visualDensity:
                                                      VisualDensity.compact,
                                                  materialTapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                ),
                                                unselectedWidgetColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                              ),
                                              child: CheckboxListTile(
                                                value: _model
                                                        .checkboxListTileValueMap2[
                                                    listViewUsersRecord] ??= false,
                                                onChanged: (newValue) async {
                                                  safeSetState(() => _model
                                                              .checkboxListTileValueMap2[
                                                          listViewUsersRecord] =
                                                      newValue!);
                                                  if (newValue!) {
                                                    _model.isClicked = true;
                                                    safeSetState(() {});
                                                    if (FFAppState()
                                                            .allotednewspapers
                                                            .contains(
                                                                listViewUsersRecord
                                                                    .reference) ==
                                                        false) {
                                                      FFAppState()
                                                          .addToSelectednewspaperlist(
                                                              listViewUsersRecord
                                                                  .displayName);
                                                      FFAppState()
                                                          .addToAllotednewspapers(
                                                              listViewUsersRecord
                                                                  .reference);
                                                      safeSetState(() {});
                                                    }
                                                  } else {
                                                    _model.isClicked = false;
                                                    safeSetState(() {});
                                                    if (FFAppState()
                                                            .allotednewspapers
                                                            .contains(
                                                                listViewUsersRecord
                                                                    .reference) ==
                                                        true) {
                                                      FFAppState()
                                                          .removeFromSelectednewspaperlist(
                                                              listViewUsersRecord
                                                                  .displayName);
                                                      FFAppState()
                                                          .removeFromAllotednewspapers(
                                                              listViewUsersRecord
                                                                  .reference);
                                                      safeSetState(() {});
                                                    }
                                                  }
                                                },
                                                title: Text(
                                                  listViewUsersRecord
                                                      .displayName,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleLarge
                                                      .override(
                                                        font: GoogleFonts
                                                            .spectral(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                                tileColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                activeColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                checkColor:
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                dense: false,
                                                controlAffinity:
                                                    ListTileControlAffinity
                                                        .leading,
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                if ((caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .isbothnationalandlocal ==
                                        true) ||
                                    (caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .isnational ==
                                        true))
                                  Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 10.0),
                                      child: Text(
                                        'National Newspaper',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.spectral(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              fontSize: 20.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                if ((caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .isbothnationalandlocal ==
                                        true) ||
                                    (caseworkerSelectNewspapersManuallyAdvertisementRecord
                                            .isnational ==
                                        true))
                                  StreamBuilder<List<UsersRecord>>(
                                    stream: queryUsersRecord(
                                      queryBuilder: (usersRecord) => usersRecord
                                          .where(
                                            'isVendor',
                                            isEqualTo: true,
                                          )
                                          .where(
                                            'isnationalnewspaper',
                                            isEqualTo: true,
                                          )
                                          .orderBy('display_name'),
                                    ),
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
                                      List<UsersRecord>
                                          listViewUsersRecordList =
                                          snapshot.data!;

                                      return ListView.builder(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount:
                                            listViewUsersRecordList.length,
                                        itemBuilder: (context, listViewIndex) {
                                          final listViewUsersRecord =
                                              listViewUsersRecordList[
                                                  listViewIndex];
                                          return Material(
                                            color: Colors.transparent,
                                            child: Theme(
                                              data: ThemeData(
                                                checkboxTheme:
                                                    CheckboxThemeData(
                                                  visualDensity:
                                                      VisualDensity.compact,
                                                  materialTapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                ),
                                                unselectedWidgetColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                              ),
                                              child: CheckboxListTile(
                                                value: _model
                                                        .checkboxListTileValueMap3[
                                                    listViewUsersRecord] ??= false,
                                                onChanged: (newValue) async {
                                                  safeSetState(() => _model
                                                              .checkboxListTileValueMap3[
                                                          listViewUsersRecord] =
                                                      newValue!);
                                                  if (newValue!) {
                                                    _model.isClicked = true;
                                                    safeSetState(() {});
                                                    if (FFAppState()
                                                            .allotednewspapers
                                                            .contains(
                                                                listViewUsersRecord
                                                                    .reference) ==
                                                        false) {
                                                      FFAppState()
                                                          .addToSelectednewspaperlist(
                                                              listViewUsersRecord
                                                                  .displayName);
                                                      FFAppState()
                                                          .addToAllotednewspapers(
                                                              listViewUsersRecord
                                                                  .reference);
                                                      safeSetState(() {});
                                                    }
                                                  } else {
                                                    _model.isClicked = false;
                                                    safeSetState(() {});
                                                    if (FFAppState()
                                                            .allotednewspapers
                                                            .contains(
                                                                listViewUsersRecord
                                                                    .reference) ==
                                                        true) {
                                                      FFAppState()
                                                          .removeFromSelectednewspaperlist(
                                                              listViewUsersRecord
                                                                  .displayName);
                                                      FFAppState()
                                                          .removeFromAllotednewspapers(
                                                              listViewUsersRecord
                                                                  .reference);
                                                      safeSetState(() {});
                                                    }
                                                  }
                                                },
                                                title: Text(
                                                  listViewUsersRecord
                                                      .displayName,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleLarge
                                                      .override(
                                                        font: GoogleFonts
                                                            .spectral(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                                tileColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                activeColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                checkColor:
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                dense: false,
                                                controlAffinity:
                                                    ListTileControlAffinity
                                                        .leading,
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 20.0, 0.0, 0.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      StreamBuilder<List<JoblogicRecord>>(
                                        stream: queryJoblogicRecord(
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
                                          List<JoblogicRecord>
                                              buttonJoblogicRecordList =
                                              snapshot.data!;
                                          // Return an empty Container when the item does not exist.
                                          if (snapshot.data!.isEmpty) {
                                            return Container();
                                          }
                                          final buttonJoblogicRecord =
                                              buttonJoblogicRecordList
                                                      .isNotEmpty
                                                  ? buttonJoblogicRecordList
                                                      .first
                                                  : null;

                                          return FFButtonWidget(
                                            onPressed:
                                                (FFAppState().sendDd == true)
                                                    ? null
                                                    : () async {
                                                        if (_model.isClicked) {
                                                          var confirmDialogResponse =
                                                              await showDialog<
                                                                      bool>(
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (alertDialogContext) {
                                                                      return AlertDialog(
                                                                        title: Text(
                                                                            'Alert!'),
                                                                        content:
                                                                            Text('Are you sure you want to send this release order to respective newspapers directly?'),
                                                                        actions: [
                                                                          TextButton(
                                                                            onPressed: () =>
                                                                                Navigator.pop(alertDialogContext, false),
                                                                            child:
                                                                                Text('Cancel'),
                                                                          ),
                                                                          TextButton(
                                                                            onPressed: () =>
                                                                                Navigator.pop(alertDialogContext, true),
                                                                            child:
                                                                                Text('Confirm'),
                                                                          ),
                                                                        ],
                                                                      );
                                                                    },
                                                                  ) ??
                                                                  false;
                                                          if (confirmDialogResponse) {
                                                            await widget
                                                                .docRef!
                                                                .update({
                                                              ...createAdvertisementRecordData(
                                                                statusVendor: 1,
                                                                statusDeputy: 2,
                                                                statusCaseworker:
                                                                    5,
                                                                isCaseWorker:
                                                                    true,
                                                                dateOfApproval:
                                                                    getCurrentTimestamp,
                                                                manuallyallotted:
                                                                    true,
                                                                isDarft: false,
                                                                approved: true,
                                                              ),
                                                              ...mapToFirestore(
                                                                {
                                                                  'allotednewspapers':
                                                                      FFAppState()
                                                                          .allotednewspapers,
                                                                },
                                                              ),
                                                            });
                                                            FFAppState()
                                                                    .sendNews =
                                                                true;
                                                            safeSetState(() {});
                                                            await showDialog(
                                                              context: context,
                                                              builder:
                                                                  (alertDialogContext) {
                                                                return AlertDialog(
                                                                  title: Text(
                                                                      'Success!!'),
                                                                  content: Text(
                                                                      'The advertisement has been sent to respective newspapers.'),
                                                                  actions: [
                                                                    TextButton(
                                                                      onPressed:
                                                                          () =>
                                                                              Navigator.pop(alertDialogContext),
                                                                      child: Text(
                                                                          'Ok'),
                                                                    ),
                                                                  ],
                                                                );
                                                              },
                                                            );
                                                            while (FFAppState()
                                                                    .loopmin <
                                                                FFAppState()
                                                                    .allotednewspapers
                                                                    .length) {
                                                              _model.joblogicdocumentone =
                                                                  await queryJoblogicRecordOnce(
                                                                singleRecord:
                                                                    true,
                                                              ).then((s) => s
                                                                      .firstOrNull);

                                                              var newspaperJobAllocationRecordReference =
                                                                  NewspaperJobAllocationRecord
                                                                      .collection
                                                                      .doc();
                                                              await newspaperJobAllocationRecordReference
                                                                  .set(
                                                                      createNewspaperJobAllocationRecordData(
                                                                timeofallotment:
                                                                    getCurrentTimestamp,
                                                                acknowledgedboolean:
                                                                    false,
                                                                newspaperrefuserref: FFAppState()
                                                                    .allotednewspapers
                                                                    .elementAtOrNull(
                                                                        FFAppState()
                                                                            .loopmin),
                                                                adref: caseworkerSelectNewspapersManuallyAdvertisementRecord
                                                                    .reference,
                                                                completed:
                                                                    false,
                                                                aprovedcw: true,
                                                                ronumber: functions
                                                                    .rOnumberNEW(_model
                                                                        .joblogicdocumentone!
                                                                        .ronumbers),
                                                                invoiceraised:
                                                                    false,
                                                                duetime: functions
                                                                    .return7pmdatetime(
                                                                        getCurrentTimestamp),
                                                              ));
                                                              _model.ronumber =
                                                                  NewspaperJobAllocationRecord
                                                                      .getDocumentFromData(
                                                                          createNewspaperJobAllocationRecordData(
                                                                            timeofallotment:
                                                                                getCurrentTimestamp,
                                                                            acknowledgedboolean:
                                                                                false,
                                                                            newspaperrefuserref:
                                                                                FFAppState().allotednewspapers.elementAtOrNull(FFAppState().loopmin),
                                                                            adref:
                                                                                caseworkerSelectNewspapersManuallyAdvertisementRecord.reference,
                                                                            completed:
                                                                                false,
                                                                            aprovedcw:
                                                                                true,
                                                                            ronumber:
                                                                                functions.rOnumberNEW(_model.joblogicdocumentone!.ronumbers),
                                                                            invoiceraised:
                                                                                false,
                                                                            duetime:
                                                                                functions.return7pmdatetime(getCurrentTimestamp),
                                                                          ),
                                                                          newspaperJobAllocationRecordReference);

                                                              await NotificationAdminRecord
                                                                  .collection
                                                                  .doc()
                                                                  .set({
                                                                ...createNotificationAdminRecordData(
                                                                  documentref:
                                                                      caseworkerSelectNewspapersManuallyAdvertisementRecord
                                                                          .reference,
                                                                  created:
                                                                      getCurrentTimestamp,
                                                                  isVendor:
                                                                      true,
                                                                  vendorTitle:
                                                                      'A new Release Order ( RO Number : ${_model.ronumber?.ronumber}) for advertisement publications has been received. please review and take necessary action',
                                                                  ddTitle:
                                                                      'A new Release Order ( RO Number : ${_model.ronumber?.ronumber}) created and sent to allocated newspapers directly (Manual Allocation).',
                                                                  isdeputy:
                                                                      true,
                                                                  readDd: false,
                                                                  cwTitle:
                                                                      'A new Release Order ( RO Number : ${_model.ronumber?.ronumber}) created and sent to allocated newspapers directly (Manual Allocation).',
                                                                  isCaseWorker:
                                                                      true,
                                                                  readCaseworker:
                                                                      false,
                                                                  readVendor:
                                                                      false,
                                                                ),
                                                                ...mapToFirestore(
                                                                  {
                                                                    'userref': [
                                                                      FFAppState()
                                                                          .allotednewspapers
                                                                          .elementAtOrNull(
                                                                              FFAppState().loopmin)
                                                                    ],
                                                                  },
                                                                ),
                                                              });
                                                              _model.useref = await UsersRecord.getDocumentOnce(FFAppState()
                                                                  .allotednewspapers
                                                                  .elementAtOrNull(
                                                                      FFAppState()
                                                                          .loopmin)!);
                                                              await ReleaseOrderEmailCall
                                                                  .call(
                                                                to: _model
                                                                    .useref
                                                                    ?.email,
                                                                roNumber:
                                                                    caseworkerSelectNewspapersManuallyAdvertisementRecord
                                                                        .releaseOrderNo,
                                                                addressTo:
                                                                    'Technical Assistant',
                                                              );

                                                              await buttonJoblogicRecord!
                                                                  .reference
                                                                  .update({
                                                                ...mapToFirestore(
                                                                  {
                                                                    'ronumbers':
                                                                        FieldValue
                                                                            .increment(1),
                                                                  },
                                                                ),
                                                              });
                                                              _model.addToNewspaperName(
                                                                  _model.useref!
                                                                      .displayName);
                                                              safeSetState(
                                                                  () {});
                                                              FFAppState()
                                                                      .loopmin =
                                                                  FFAppState()
                                                                          .loopmin +
                                                                      1;
                                                              safeSetState(
                                                                  () {});
                                                            }
                                                            await InformDeptCall
                                                                .call(
                                                              to: caseworkerSelectNewspapersManuallyAdvertisementRecord
                                                                  .bearingno,
                                                              advertisementNumber:
                                                                  caseworkerSelectNewspapersManuallyAdvertisementRecord
                                                                      .advertisementId,
                                                              cc: 'diprarunx@gmail.com,diprarunpub@gmail.com',
                                                              listOfNewspapersList:
                                                                  _model
                                                                      .newspaperName,
                                                            );

                                                            FFAppState()
                                                                .loopmin = 0;
                                                            FFAppState()
                                                                .allotednewspapers = [];
                                                            safeSetState(() {});
                                                            _model.isClicked =
                                                                false;
                                                            safeSetState(() {});

                                                            context.goNamed(
                                                                CaseworkerDashboardWidget
                                                                    .routeName);

                                                            FFAppState()
                                                                    .sendNews =
                                                                false;
                                                            safeSetState(() {});
                                                          }
                                                        } else {
                                                          await showDialog(
                                                            context: context,
                                                            builder:
                                                                (alertDialogContext) {
                                                              return AlertDialog(
                                                                title: Text(
                                                                    'Alert !! '),
                                                                content: Text(
                                                                    'Please select at least 1 vendor'),
                                                                actions: [
                                                                  TextButton(
                                                                    onPressed: () =>
                                                                        Navigator.pop(
                                                                            alertDialogContext),
                                                                    child: Text(
                                                                        'Ok'),
                                                                  ),
                                                                ],
                                                              );
                                                            },
                                                          );
                                                        }

                                                        safeSetState(() {});
                                                      },
                                            text: 'Send to Newspaper',
                                            options: FFButtonOptions(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.2,
                                              height: MediaQuery.sizeOf(context)
                                                      .height *
                                                  0.07,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      24.0, 0.0, 24.0, 0.0),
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
                                              elevation: 3.0,
                                              borderSide: BorderSide(
                                                color: Colors.transparent,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                          );
                                        },
                                      ),
                                      StreamBuilder<List<UsersEmailRecord>>(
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
                                            decoration: BoxDecoration(),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      30.0, 0.0, 10.0, 0.0),
                                              child: StreamBuilder<
                                                  List<JoblogicRecord>>(
                                                stream: queryJoblogicRecord(
                                                  singleRecord: true,
                                                ),
                                                builder: (context, snapshot) {
                                                  // Customize what your widget looks like when it's loading.
                                                  if (!snapshot.hasData) {
                                                    return Center(
                                                      child: SizedBox(
                                                        width: 50.0,
                                                        height: 50.0,
                                                        child:
                                                            SpinKitFadingGrid(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primary,
                                                          size: 50.0,
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                  List<JoblogicRecord>
                                                      buttonJoblogicRecordList =
                                                      snapshot.data!;
                                                  // Return an empty Container when the item does not exist.
                                                  if (snapshot.data!.isEmpty) {
                                                    return Container();
                                                  }
                                                  final buttonJoblogicRecord =
                                                      buttonJoblogicRecordList
                                                              .isNotEmpty
                                                          ? buttonJoblogicRecordList
                                                              .first
                                                          : null;

                                                  return FFButtonWidget(
                                                    onPressed:
                                                        (FFAppState()
                                                                    .sendNews ==
                                                                true)
                                                            ? null
                                                            : () async {
                                                                if (_model
                                                                    .isClicked) {
                                                                  var confirmDialogResponse =
                                                                      await showDialog<
                                                                              bool>(
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (alertDialogContext) {
                                                                              return AlertDialog(
                                                                                title: Text('Alert!'),
                                                                                content: Text('Are you sure you want to send this release order to deputy director for approval ?'),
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
                                                                    await widget
                                                                        .docRef!
                                                                        .update({
                                                                      ...createAdvertisementRecordData(
                                                                        statusVendor:
                                                                            1,
                                                                        statusDeputy:
                                                                            0,
                                                                        manuallyallotted:
                                                                            true,
                                                                        isrequesPending:
                                                                            true,
                                                                        statusCaseworker:
                                                                            5,
                                                                        isCaseWorker:
                                                                            true,
                                                                        dateOfApproval:
                                                                            getCurrentTimestamp,
                                                                        isDarft:
                                                                            false,
                                                                      ),
                                                                      ...mapToFirestore(
                                                                        {
                                                                          'caseworkerdraftnewspapers':
                                                                              FFAppState().allotednewspapers,
                                                                        },
                                                                      ),
                                                                    });
                                                                    FFAppState()
                                                                            .sendDd =
                                                                        true;
                                                                    safeSetState(
                                                                        () {});
                                                                    while (FFAppState()
                                                                            .loopmin <
                                                                        FFAppState()
                                                                            .allotednewspapers
                                                                            .length) {
                                                                      _model.joblogicdocument1 =
                                                                          await queryJoblogicRecordOnce(
                                                                        singleRecord:
                                                                            true,
                                                                      ).then((s) =>
                                                                              s.firstOrNull);

                                                                      var newspaperJobAllocationRecordReference = NewspaperJobAllocationRecord
                                                                          .collection
                                                                          .doc();
                                                                      await newspaperJobAllocationRecordReference
                                                                          .set(
                                                                              createNewspaperJobAllocationRecordData(
                                                                        timeofallotment:
                                                                            getCurrentTimestamp,
                                                                        acknowledgedboolean:
                                                                            false,
                                                                        newspaperrefuserref: _model
                                                                            .checkboxListTileCheckedItems1
                                                                            .elementAtOrNull(FFAppState().loopmin)
                                                                            ?.reference,
                                                                        adref: caseworkerSelectNewspapersManuallyAdvertisementRecord
                                                                            .reference,
                                                                        completed:
                                                                            false,
                                                                        aprovedcw:
                                                                            false,
                                                                        ronumber: functions.rOnumberNEW(_model
                                                                            .joblogicdocument1!
                                                                            .ronumbers),
                                                                        invoiceraised:
                                                                            false,
                                                                        duetime:
                                                                            functions.return7pmdatetime(getCurrentTimestamp),
                                                                      ));
                                                                      _model.ro2 = NewspaperJobAllocationRecord.getDocumentFromData(
                                                                          createNewspaperJobAllocationRecordData(
                                                                            timeofallotment:
                                                                                getCurrentTimestamp,
                                                                            acknowledgedboolean:
                                                                                false,
                                                                            newspaperrefuserref:
                                                                                _model.checkboxListTileCheckedItems1.elementAtOrNull(FFAppState().loopmin)?.reference,
                                                                            adref:
                                                                                caseworkerSelectNewspapersManuallyAdvertisementRecord.reference,
                                                                            completed:
                                                                                false,
                                                                            aprovedcw:
                                                                                false,
                                                                            ronumber:
                                                                                functions.rOnumberNEW(_model.joblogicdocument1!.ronumbers),
                                                                            invoiceraised:
                                                                                false,
                                                                            duetime:
                                                                                functions.return7pmdatetime(getCurrentTimestamp),
                                                                          ),
                                                                          newspaperJobAllocationRecordReference);

                                                                      await NotificationAdminRecord
                                                                          .collection
                                                                          .doc()
                                                                          .set({
                                                                        ...createNotificationAdminRecordData(
                                                                          documentref:
                                                                              caseworkerSelectNewspapersManuallyAdvertisementRecord.reference,
                                                                          created:
                                                                              getCurrentTimestamp,
                                                                          isdeputy:
                                                                              true,
                                                                          ddTitle:
                                                                              'A new Release Order ( RO Number : ${_model.ro2?.ronumber}) has been submitted for your approval. Please review and take necessary action (Manual Allocation).',
                                                                          readDd:
                                                                              false,
                                                                          cwTitle:
                                                                              'A new Release Order ( RO Number : ${_model.ro2?.ronumber}) has been submitted for Deputy Director\'s approval (Manual Allocation).',
                                                                          isCaseWorker:
                                                                              true,
                                                                          readCaseworker:
                                                                              false,
                                                                        ),
                                                                        ...mapToFirestore(
                                                                          {
                                                                            'userref':
                                                                                [
                                                                              _model.checkboxListTileCheckedItems1.elementAtOrNull(FFAppState().loopmin)?.reference
                                                                            ],
                                                                          },
                                                                        ),
                                                                      });
                                                                      await ApprovalRequestEmailCall
                                                                          .call(
                                                                        to: containerUsersEmailRecord
                                                                            ?.ddipradvtgmailcom,
                                                                        roNumber: _model
                                                                            .ro2
                                                                            ?.ronumber,
                                                                      );

                                                                      await buttonJoblogicRecord!
                                                                          .reference
                                                                          .update({
                                                                        ...mapToFirestore(
                                                                          {
                                                                            'ronumbers':
                                                                                FieldValue.increment(1),
                                                                          },
                                                                        ),
                                                                      });
                                                                      FFAppState()
                                                                              .loopmin =
                                                                          FFAppState().loopmin +
                                                                              1;
                                                                      safeSetState(
                                                                          () {});
                                                                    }
                                                                    FFAppState()
                                                                        .loopmin = 0;
                                                                    FFAppState()
                                                                        .allotednewspapers = [];
                                                                    safeSetState(
                                                                        () {});
                                                                    _model.isClicked =
                                                                        false;
                                                                    safeSetState(
                                                                        () {});
                                                                    FFAppState()
                                                                        .allotednewspapers = [];
                                                                    safeSetState(
                                                                        () {});
                                                                    await showDialog(
                                                                      context:
                                                                          context,
                                                                      builder:
                                                                          (alertDialogContext) {
                                                                        return AlertDialog(
                                                                          title:
                                                                              Text('Success!!'),
                                                                          content:
                                                                              Text('The advertisement has been sent to deputy director'),
                                                                          actions: [
                                                                            TextButton(
                                                                              onPressed: () => Navigator.pop(alertDialogContext),
                                                                              child: Text('Ok'),
                                                                            ),
                                                                          ],
                                                                        );
                                                                      },
                                                                    );

                                                                    context.goNamed(
                                                                        CaseworkerDashboardWidget
                                                                            .routeName);

                                                                    FFAppState()
                                                                            .sendDd =
                                                                        false;
                                                                    safeSetState(
                                                                        () {});
                                                                  }
                                                                } else {
                                                                  await showDialog(
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (alertDialogContext) {
                                                                      return AlertDialog(
                                                                        title: Text(
                                                                            'Alert !! '),
                                                                        content:
                                                                            Text('Please select at least 1 vendor'),
                                                                        actions: [
                                                                          TextButton(
                                                                            onPressed: () =>
                                                                                Navigator.pop(alertDialogContext),
                                                                            child:
                                                                                Text('Ok'),
                                                                          ),
                                                                        ],
                                                                      );
                                                                    },
                                                                  );
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                    text:
                                                        'Send to Deputy Director',
                                                    options: FFButtonOptions(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.2,
                                                      height: MediaQuery.sizeOf(
                                                                  context)
                                                              .height *
                                                          0.07,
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
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .override(
                                                                font: GoogleFonts
                                                                    .spectral(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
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
                                                      borderSide: BorderSide(
                                                        color:
                                                            Colors.transparent,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                      disabledColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .tertiary,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          );
                                        },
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
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
