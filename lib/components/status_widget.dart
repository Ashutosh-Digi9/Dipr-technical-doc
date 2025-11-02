import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'status_model.dart';
export 'status_model.dart';

class StatusWidget extends StatefulWidget {
  const StatusWidget({
    super.key,
    required this.aprroveref,
  });

  final DocumentReference? aprroveref;

  @override
  State<StatusWidget> createState() => _StatusWidgetState();
}

class _StatusWidgetState extends State<StatusWidget> {
  late StatusModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatusModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ApprovedAddRecord>(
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
          width: MediaQuery.sizeOf(context).width * 1.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(10.0, 25.0, 10.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(40.0, 0.0, 0.0, 30.0),
                      child: Text(
                        'Notesheet Status',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              fontSize: 24.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                    Container(
                      width: MediaQuery.sizeOf(context).width * 0.93,
                      decoration: BoxDecoration(),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: MediaQuery.sizeOf(context).width * 0.08,
                              height: MediaQuery.sizeOf(context).height * 0.3,
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.08,
                                    height:
                                        MediaQuery.sizeOf(context).width * 0.08,
                                    decoration: BoxDecoration(
                                      color:
                                          (containerApprovedAddRecord.assitantStattus == 1) ||
                                                  (containerApprovedAddRecord
                                                          .deputyStatus ==
                                                      1) ||
                                                  (containerApprovedAddRecord
                                                          .directorStatus ==
                                                      1) ||
                                                  (containerApprovedAddRecord
                                                          .faoStatus ==
                                                      1) ||
                                                  (containerApprovedAddRecord
                                                          .statusSecretary ==
                                                      1)
                                              ? Color(0xFFD9D9D9)
                                              : Color(0xFFFFFF00),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 10.0, 0.0, 0.0),
                                    child: Text(
                                      () {
                                        if (containerApprovedAddRecord
                                                .division ==
                                            1) {
                                          return 'UDC - 2';
                                        } else if (containerApprovedAddRecord
                                                .division ==
                                            2) {
                                          return 'LDC - 1';
                                        } else {
                                          return 'UDC - 1';
                                        }
                                      }(),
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
                                            fontSize: 18.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 10.0, 0.0, 0.0),
                              child: Icon(
                                Icons.east,
                                color: Color(0xFFD9D9D9),
                                size: 100.0,
                              ),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 0.08,
                              height: MediaQuery.sizeOf(context).height * 0.3,
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.08,
                                    height:
                                        MediaQuery.sizeOf(context).width * 0.08,
                                    decoration: BoxDecoration(
                                      color: () {
                                        if (containerApprovedAddRecord
                                                .deputyStatus ==
                                            0) {
                                          return Color(0xFF06C32F);
                                        } else if (containerApprovedAddRecord
                                                .deputyStatus ==
                                            2) {
                                          return Color(0xFFFFFF00);
                                        } else if (containerApprovedAddRecord
                                                .deputyStatus ==
                                            1) {
                                          return FlutterFlowTheme.of(context)
                                              .error;
                                        } else {
                                          return Color(0xFFD9D9D9);
                                        }
                                      }(),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 10.0, 0.0, 0.0),
                                    child: Text(
                                      'Deputy Director',
                                      textAlign: TextAlign.center,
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
                                            fontSize: 18.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 10.0, 0.0, 0.0),
                              child: Icon(
                                Icons.east,
                                color: Color(0xFFD9D9D9),
                                size: 100.0,
                              ),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 0.08,
                              height: MediaQuery.sizeOf(context).height * 0.3,
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.08,
                                    height:
                                        MediaQuery.sizeOf(context).width * 0.08,
                                    decoration: BoxDecoration(
                                      color: valueOrDefault<Color>(
                                        () {
                                          if (containerApprovedAddRecord
                                                  .directorStatus ==
                                              0) {
                                            return Color(0xFF06C32F);
                                          } else if (containerApprovedAddRecord
                                                  .directorStatus ==
                                              2) {
                                            return Color(0xFFFFF000);
                                          } else if (containerApprovedAddRecord
                                                  .directorStatus ==
                                              1) {
                                            return FlutterFlowTheme.of(context)
                                                .error;
                                          } else {
                                            return Color(0xFFD9D9D9);
                                          }
                                        }(),
                                        Color(0xFFD9D9D9),
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 10.0, 0.0, 0.0),
                                    child: Text(
                                      'FAO',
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
                                            fontSize: 18.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 10.0, 0.0, 0.0),
                              child: Icon(
                                Icons.east,
                                color: Color(0xFFD9D9D9),
                                size: 100.0,
                              ),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 0.08,
                              height: MediaQuery.sizeOf(context).height * 0.3,
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.08,
                                    height:
                                        MediaQuery.sizeOf(context).width * 0.08,
                                    decoration: BoxDecoration(
                                      color: valueOrDefault<Color>(
                                        () {
                                          if (containerApprovedAddRecord
                                                  .faoStatus ==
                                              0) {
                                            return Color(0xFF06C32F);
                                          } else if (containerApprovedAddRecord
                                                  .faoStatus ==
                                              2) {
                                            return Color(0xFFFFF000);
                                          } else if (containerApprovedAddRecord
                                                  .faoStatus ==
                                              1) {
                                            return FlutterFlowTheme.of(context)
                                                .error;
                                          } else {
                                            return Color(0xFFD9D9D9);
                                          }
                                        }(),
                                        Color(0xFFD9D9D9),
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 10.0, 0.0, 0.0),
                                    child: Text(
                                      'Director',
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
                                            fontSize: 18.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if ((containerApprovedAddRecord.totalAmount >
                                    35000.0) ||
                                (containerApprovedAddRecord
                                        .statusUnderSecretary ==
                                    0) ||
                                (containerApprovedAddRecord
                                        .statusUnderSecretary ==
                                    2) ||
                                (containerApprovedAddRecord
                                        .statusUnderSecretary ==
                                    5))
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 10.0, 0.0, 0.0),
                                child: Icon(
                                  Icons.east,
                                  color: Color(0xFFD9D9D9),
                                  size: 100.0,
                                ),
                              ),
                            if ((containerApprovedAddRecord.totalAmount >
                                    35000.0) ||
                                (containerApprovedAddRecord
                                        .statusUnderSecretary ==
                                    0) ||
                                (containerApprovedAddRecord
                                        .statusUnderSecretary ==
                                    2) ||
                                (containerApprovedAddRecord
                                        .statusUnderSecretary ==
                                    5))
                              Container(
                                width: MediaQuery.sizeOf(context).width * 0.08,
                                height: MediaQuery.sizeOf(context).height * 0.3,
                                decoration: BoxDecoration(),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.08,
                                      height: MediaQuery.sizeOf(context).width *
                                          0.08,
                                      decoration: BoxDecoration(
                                        color: valueOrDefault<Color>(
                                          () {
                                            if (containerApprovedAddRecord
                                                    .statusUnderSecretary ==
                                                0) {
                                              return Color(0xFF06C32F);
                                            } else if (containerApprovedAddRecord
                                                    .statusUnderSecretary ==
                                                2) {
                                              return Color(0xFFFFF000);
                                            } else if (containerApprovedAddRecord
                                                    .statusUnderSecretary ==
                                                1) {
                                              return FlutterFlowTheme.of(
                                                      context)
                                                  .error;
                                            } else {
                                              return Color(0xFFD9D9D9);
                                            }
                                          }(),
                                          Color(0xFFD9D9D9),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 10.0, 0.0, 0.0),
                                      child: Text(
                                        'Under Secretary',
                                        textAlign: TextAlign.center,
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
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            if ((containerApprovedAddRecord.totalAmount >
                                    35000.0) ||
                                (containerApprovedAddRecord
                                        .statusUnderSecretary ==
                                    0) ||
                                (containerApprovedAddRecord.statusSecretary ==
                                    0) ||
                                (containerApprovedAddRecord.statusSecretary ==
                                    2))
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 10.0, 0.0, 0.0),
                                child: Icon(
                                  Icons.east,
                                  color: Color(0xFFD9D9D9),
                                  size: 100.0,
                                ),
                              ),
                            if ((containerApprovedAddRecord.totalAmount >
                                    35000.0) ||
                                (containerApprovedAddRecord
                                        .statusUnderSecretary ==
                                    0) ||
                                (containerApprovedAddRecord.statusSecretary ==
                                    0) ||
                                (containerApprovedAddRecord.statusSecretary ==
                                    2))
                              Container(
                                width: MediaQuery.sizeOf(context).width * 0.08,
                                height: MediaQuery.sizeOf(context).height * 0.3,
                                decoration: BoxDecoration(),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.08,
                                      height: MediaQuery.sizeOf(context).width *
                                          0.08,
                                      decoration: BoxDecoration(
                                        color: valueOrDefault<Color>(
                                          () {
                                            if (containerApprovedAddRecord
                                                    .statusSecretary ==
                                                0) {
                                              return Color(0xFF06C32F);
                                            } else if (containerApprovedAddRecord
                                                    .statusSecretary ==
                                                2) {
                                              return Color(0xFFFFF000);
                                            } else if (containerApprovedAddRecord
                                                    .statusSecretary ==
                                                1) {
                                              return FlutterFlowTheme.of(
                                                      context)
                                                  .error;
                                            } else {
                                              return Color(0xFFD9D9D9);
                                            }
                                          }(),
                                          Color(0xFFD9D9D9),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 10.0, 0.0, 0.0),
                                      child: Text(
                                        'Secretary',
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
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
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
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).primaryBackground,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: 50.0,
                          height: 50.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFFFF000),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              10.0, 0.0, 0.0, 0.0),
                          child: Text(
                            'Approved',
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
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: 50.0,
                          height: 50.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFD9D9D9),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              10.0, 0.0, 0.0, 0.0),
                          child: Text(
                            'Pending',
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
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: 50.0,
                          height: 50.0,
                          decoration: BoxDecoration(
                            color: Color(0xFF06C32F),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              10.0, 0.0, 0.0, 0.0),
                          child: Text(
                            'Active',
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
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
