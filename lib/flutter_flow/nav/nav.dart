import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? HomePageWidget() : SignInWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? HomePageWidget() : SignInWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => HomePageWidget(),
        ),
        FFRoute(
          name: SignInWidget.routeName,
          path: SignInWidget.routePath,
          builder: (context, params) => SignInWidget(),
        ),
        FFRoute(
          name: RequestLetterWidget.routeName,
          path: RequestLetterWidget.routePath,
          requireAuth: true,
          builder: (context, params) => RequestLetterWidget(
            adNo: params.getParam(
              'adNo',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: RaiseinvoiceWidget.routeName,
          path: RaiseinvoiceWidget.routePath,
          requireAuth: true,
          builder: (context, params) => RaiseinvoiceWidget(
            jobsllocationdoc: params.getParam(
              'jobsllocationdoc',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['NewspaperJobAllocation'],
            ),
          ),
        ),
        FFRoute(
          name: CaseworkerDashboardWidget.routeName,
          path: CaseworkerDashboardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => CaseworkerDashboardWidget(),
        ),
        FFRoute(
          name: DashboardBudgetWidget.routeName,
          path: DashboardBudgetWidget.routePath,
          requireAuth: true,
          builder: (context, params) => DashboardBudgetWidget(),
        ),
        FFRoute(
          name: DeputyDashboardWidget.routeName,
          path: DeputyDashboardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => DeputyDashboardWidget(),
        ),
        FFRoute(
          name: ViewDetailsWidget.routeName,
          path: ViewDetailsWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ViewDetailsWidget(),
        ),
        FFRoute(
          name: AdminCreateAccountWidget.routeName,
          path: AdminCreateAccountWidget.routePath,
          builder: (context, params) => AdminCreateAccountWidget(),
        ),
        FFRoute(
          name: AdminDashboardWidget.routeName,
          path: AdminDashboardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AdminDashboardWidget(),
        ),
        FFRoute(
          name: AdminLoginDataWidget.routeName,
          path: AdminLoginDataWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AdminLoginDataWidget(),
        ),
        FFRoute(
          name: RequestLetterSummaryWidget.routeName,
          path: RequestLetterSummaryWidget.routePath,
          requireAuth: true,
          builder: (context, params) => RequestLetterSummaryWidget(
            docRef: params.getParam(
              'docRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: EditRequestLetterWidget.routeName,
          path: EditRequestLetterWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EditRequestLetterWidget(
            addref: params.getParam(
              'addref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: CaseworkerRequestLetterWidget.routeName,
          path: CaseworkerRequestLetterWidget.routePath,
          requireAuth: true,
          builder: (context, params) => CaseworkerRequestLetterWidget(
            adNo: params.getParam(
              'adNo',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: CaseworkerRequestLetterSummaryWidget.routeName,
          path: CaseworkerRequestLetterSummaryWidget.routePath,
          requireAuth: true,
          builder: (context, params) => CaseworkerRequestLetterSummaryWidget(
            docRef: params.getParam(
              'docRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: InvoiceAcknowlegeWidget.routeName,
          path: InvoiceAcknowlegeWidget.routePath,
          requireAuth: true,
          builder: (context, params) => InvoiceAcknowlegeWidget(
            approvedref: params.getParam(
              'approvedref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['approved_add'],
            ),
          ),
        ),
        FFRoute(
          name: CaseworkerRequestLetterEditWidget.routeName,
          path: CaseworkerRequestLetterEditWidget.routePath,
          requireAuth: true,
          builder: (context, params) => CaseworkerRequestLetterEditWidget(
            docRef: params.getParam(
              'docRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: DirectorDashBoardWidget.routeName,
          path: DirectorDashBoardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => DirectorDashBoardWidget(),
        ),
        FFRoute(
          name: FaoDashBoardWidget.routeName,
          path: FaoDashBoardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => FaoDashBoardWidget(),
        ),
        FFRoute(
          name: DeputyRequestLetterSummaryWidget.routeName,
          path: DeputyRequestLetterSummaryWidget.routePath,
          requireAuth: true,
          builder: (context, params) => DeputyRequestLetterSummaryWidget(
            docRef: params.getParam(
              'docRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: AdminCaseworkerDashboardWidget.routeName,
          path: AdminCaseworkerDashboardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AdminCaseworkerDashboardWidget(),
        ),
        FFRoute(
          name: AdminCaseworkerRequestLetterSummaryWidget.routeName,
          path: AdminCaseworkerRequestLetterSummaryWidget.routePath,
          requireAuth: true,
          builder: (context, params) =>
              AdminCaseworkerRequestLetterSummaryWidget(
            docRef: params.getParam(
              'docRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: AdminDeputyDashboardWidget.routeName,
          path: AdminDeputyDashboardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AdminDeputyDashboardWidget(),
        ),
        FFRoute(
          name: AdminDeputyRequestLetterSummaryWidget.routeName,
          path: AdminDeputyRequestLetterSummaryWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AdminDeputyRequestLetterSummaryWidget(
            docRef: params.getParam(
              'docRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: ProfilePageWidget.routeName,
          path: ProfilePageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ProfilePageWidget(),
        ),
        FFRoute(
          name: DeputySearchWidget.routeName,
          path: DeputySearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) => DeputySearchWidget(
            notesheetTab: params.getParam(
              'notesheetTab',
              ParamType.int,
            ),
            roTabIndex: params.getParam(
              'roTabIndex',
              ParamType.int,
            ),
            billtab: params.getParam(
              'billtab',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: FaoDetailsWidget.routeName,
          path: FaoDetailsWidget.routePath,
          requireAuth: true,
          builder: (context, params) => FaoDetailsWidget(
            listofapproved: params.getParam(
              'listofapproved',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['approved_add'],
            ),
            assitantFb: params.getParam(
              'assitantFb',
              ParamType.String,
            ),
            ddFb: params.getParam(
              'ddFb',
              ParamType.String,
            ),
            faoFb: params.getParam(
              'faoFb',
              ParamType.String,
            ),
            dyFb: params.getParam(
              'dyFb',
              ParamType.String,
            ),
            secrefb: params.getParam(
              'secrefb',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ApproveInvoiceWidget.routeName,
          path: ApproveInvoiceWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ApproveInvoiceWidget(
            invoiceRef: params.getParam(
              'invoiceRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Invoice_Request'],
            ),
            advertiseref: params.getParam(
              'advertiseref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: AdminSearchWidget.routeName,
          path: AdminSearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AdminSearchWidget(),
        ),
        FFRoute(
          name: AssistantDashboardWidget.routeName,
          path: AssistantDashboardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AssistantDashboardWidget(
            useref: params.getParam(
              'useref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Users'],
            ),
          ),
        ),
        FFRoute(
          name: CaseworkerRequestTypeWidget.routeName,
          path: CaseworkerRequestTypeWidget.routePath,
          requireAuth: true,
          builder: (context, params) => CaseworkerRequestTypeWidget(
            docRef: params.getParam(
              'docRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: CaseworkerSelectNewspapersManuallyWidget.routeName,
          path: CaseworkerSelectNewspapersManuallyWidget.routePath,
          requireAuth: true,
          builder: (context, params) =>
              CaseworkerSelectNewspapersManuallyWidget(
            docRef: params.getParam(
              'docRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: AllotingcasewokerWidget.routeName,
          path: AllotingcasewokerWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AllotingcasewokerWidget(
            advertisementref: params.getParam(
              'advertisementref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
            allwaitinglist: params.getParam<DocumentReference>(
              'allwaitinglist',
              ParamType.DocumentReference,
              isList: true,
              collectionNamePath: ['Users'],
            ),
            joblogic: params.getParam(
              'joblogic',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['joblogic'],
            ),
            numberOfvendros: params.getParam(
              'numberOfvendros',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: VendorDashboardrealWidget.routeName,
          path: VendorDashboardrealWidget.routePath,
          requireAuth: true,
          builder: (context, params) => VendorDashboardrealWidget(),
        ),
        FFRoute(
          name: AccountantDashBoardWidget.routeName,
          path: AccountantDashBoardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AccountantDashBoardWidget(),
        ),
        FFRoute(
          name: AccountantAllInvoiceDetailsWidget.routeName,
          path: AccountantAllInvoiceDetailsWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AccountantAllInvoiceDetailsWidget(
            listofapproved: params.getParam(
              'listofapproved',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['approved_add'],
            ),
            assitantFb: params.getParam(
              'assitantFb',
              ParamType.String,
            ),
            ddFb: params.getParam(
              'ddFb',
              ParamType.String,
            ),
            faoFb: params.getParam(
              'faoFb',
              ParamType.String,
            ),
            dyFb: params.getParam(
              'dyFb',
              ParamType.String,
            ),
            secreFb: params.getParam(
              'secreFb',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: AccountantViewInvoiceWidget.routeName,
          path: AccountantViewInvoiceWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AccountantViewInvoiceWidget(
            invoiceRef: params.getParam(
              'invoiceRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Invoice_Request'],
            ),
            advertiseref: params.getParam(
              'advertiseref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: VendorDetailsWidget.routeName,
          path: VendorDetailsWidget.routePath,
          builder: (context, params) => VendorDetailsWidget(),
        ),
        FFRoute(
          name: AdminVendorInvoiceListWidget.routeName,
          path: AdminVendorInvoiceListWidget.routePath,
          builder: (context, params) => AdminVendorInvoiceListWidget(
            usererf: params.getParam(
              'usererf',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Users'],
            ),
          ),
        ),
        FFRoute(
          name: UploadSacntionletterWidget.routeName,
          path: UploadSacntionletterWidget.routePath,
          requireAuth: true,
          builder: (context, params) => UploadSacntionletterWidget(
            listofapproved: params.getParam(
              'listofapproved',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['approved_add'],
            ),
            assitantFb: params.getParam(
              'assitantFb',
              ParamType.String,
            ),
            ddFb: params.getParam(
              'ddFb',
              ParamType.String,
            ),
            faoFb: params.getParam(
              'faoFb',
              ParamType.String,
            ),
            dyFb: params.getParam(
              'dyFb',
              ParamType.String,
            ),
            screfb: params.getParam(
              'screfb',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: SecretaryDashboardWidget.routeName,
          path: SecretaryDashboardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => SecretaryDashboardWidget(),
        ),
        FFRoute(
          name: VendorsearchpageInvoiceindividualWidget.routeName,
          path: VendorsearchpageInvoiceindividualWidget.routePath,
          requireAuth: true,
          builder: (context, params) =>
              VendorsearchpageInvoiceindividualWidget(),
        ),
        FFRoute(
          name: InvoiceseedeatislsearchWidget.routeName,
          path: InvoiceseedeatislsearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) => InvoiceseedeatislsearchWidget(
            joballocationdoc: params.getParam(
              'joballocationdoc',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['NewspaperJobAllocation'],
            ),
          ),
        ),
        FFRoute(
          name: NotesheetIndividualdepartmentsearchWidget.routeName,
          path: NotesheetIndividualdepartmentsearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) =>
              NotesheetIndividualdepartmentsearchWidget(),
        ),
        FFRoute(
          name: NotesheetIndividualDetailsWidget.routeName,
          path: NotesheetIndividualDetailsWidget.routePath,
          requireAuth: true,
          builder: (context, params) => NotesheetIndividualDetailsWidget(
            joballocationdoc: params.getParam(
              'joballocationdoc',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['approved_add'],
            ),
          ),
        ),
        FFRoute(
          name: ClerkDashboardWidget.routeName,
          path: ClerkDashboardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ClerkDashboardWidget(),
        ),
        FFRoute(
          name: PdfviewerWidget.routeName,
          path: PdfviewerWidget.routePath,
          builder: (context, params) => PdfviewerWidget(
            pdfUrl: params.getParam(
              'pdfUrl',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: FaoSearchWidget.routeName,
          path: FaoSearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) => FaoSearchWidget(
            faoStaus: params.getParam(
              'faoStaus',
              ParamType.int,
            ),
            isapproved: params.getParam(
              'isapproved',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: DirectorSearchWidget.routeName,
          path: DirectorSearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) => DirectorSearchWidget(
            dirStatus: params.getParam(
              'dirStatus',
              ParamType.int,
            ),
            isapproved: params.getParam(
              'isapproved',
              ParamType.bool,
            ),
            notesheettab: params.getParam(
              'notesheettab',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: DeleteAccountWidget.routeName,
          path: DeleteAccountWidget.routePath,
          requireAuth: true,
          builder: (context, params) => DeleteAccountWidget(),
        ),
        FFRoute(
          name: CaseworkerSearchPageWidget.routeName,
          path: CaseworkerSearchPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => CaseworkerSearchPageWidget(
            tabbarIndex: params.getParam(
              'tabbarIndex',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: VendorDashSearchWidget.routeName,
          path: VendorDashSearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) => VendorDashSearchWidget(
            tabBarIndex: params.getParam(
              'tabBarIndex',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: DeputySearchReleaseWidget.routeName,
          path: DeputySearchReleaseWidget.routePath,
          requireAuth: true,
          builder: (context, params) => DeputySearchReleaseWidget(
            notesheetTab: params.getParam(
              'notesheetTab',
              ParamType.int,
            ),
            roTabindex: params.getParam(
              'roTabindex',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: SecretarySearchWidget.routeName,
          path: SecretarySearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) => SecretarySearchWidget(
            notesheettab: params.getParam(
              'notesheettab',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: AccountantSearchWidget.routeName,
          path: AccountantSearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AccountantSearchWidget(
            notesheettab: params.getParam(
              'notesheettab',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: AssistantSearchWidget.routeName,
          path: AssistantSearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AssistantSearchWidget(
            dirStatus: params.getParam(
              'dirStatus',
              ParamType.int,
            ),
            isapproved: params.getParam(
              'isapproved',
              ParamType.bool,
            ),
            notesheettab: params.getParam(
              'notesheettab',
              ParamType.int,
            ),
            useref: params.getParam(
              'useref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Users'],
            ),
          ),
        ),
        FFRoute(
          name: AssistantsearchsanctionWidget.routeName,
          path: AssistantsearchsanctionWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AssistantsearchsanctionWidget(
            dirStatus: params.getParam(
              'dirStatus',
              ParamType.int,
            ),
            isapproved: params.getParam(
              'isapproved',
              ParamType.bool,
            ),
            notesheettab: params.getParam(
              'notesheettab',
              ParamType.int,
            ),
            useref: params.getParam(
              'useref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Users'],
            ),
          ),
        ),
        FFRoute(
          name: AdminLoginDataCopyWidget.routeName,
          path: AdminLoginDataCopyWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AdminLoginDataCopyWidget(),
        ),
        FFRoute(
          name: ChangeSecurityCodeWidget.routeName,
          path: ChangeSecurityCodeWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ChangeSecurityCodeWidget(),
        ),
        FFRoute(
          name: UnderSecretaryDashboardWidget.routeName,
          path: UnderSecretaryDashboardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => UnderSecretaryDashboardWidget(),
        ),
        FFRoute(
          name: UnderSecretaryDashboardSearchWidget.routeName,
          path: UnderSecretaryDashboardSearchWidget.routePath,
          requireAuth: true,
          builder: (context, params) => UnderSecretaryDashboardSearchWidget(
            notesheettab: params.getParam(
              'notesheettab',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: DeputyapproveInvoiceWidget.routeName,
          path: DeputyapproveInvoiceWidget.routePath,
          requireAuth: true,
          builder: (context, params) => DeputyapproveInvoiceWidget(
            invoiceRef: params.getParam(
              'invoiceRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Invoice_Request'],
            ),
            advertiseref: params.getParam(
              'advertiseref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: ForwardedBillsWidget.routeName,
          path: ForwardedBillsWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ForwardedBillsWidget(
            useref: params.getParam(
              'useref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Users'],
            ),
          ),
        ),
        FFRoute(
          name: AssistantSearchforwardedWidget.routeName,
          path: AssistantSearchforwardedWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AssistantSearchforwardedWidget(
            useref: params.getParam(
              'useref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Users'],
            ),
            tabindex: params.getParam(
              'tabindex',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: EditInvoiceWidget.routeName,
          path: EditInvoiceWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EditInvoiceWidget(
            invoiceref: params.getParam(
              'invoiceref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Invoice_Request'],
            ),
            jobRef: params.getParam(
              'jobRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['NewspaperJobAllocation'],
            ),
          ),
        ),
        FFRoute(
          name: DeputyRequestLetterEditCopyWidget.routeName,
          path: DeputyRequestLetterEditCopyWidget.routePath,
          requireAuth: true,
          builder: (context, params) => DeputyRequestLetterEditCopyWidget(
            docRef: params.getParam(
              'docRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Advertisement'],
            ),
          ),
        ),
        FFRoute(
          name: VendorsforwardedBillsWidget.routeName,
          path: VendorsforwardedBillsWidget.routePath,
          requireAuth: true,
          builder: (context, params) => VendorsforwardedBillsWidget(
            useref: params.getParam(
              'useref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Users'],
            ),
          ),
        ),
        FFRoute(
          name: VendorSearchForwardWidget.routeName,
          path: VendorSearchForwardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => VendorSearchForwardWidget(
            tabBarIndex: params.getParam(
              'tabBarIndex',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: UpdatesignWidget.routeName,
          path: UpdatesignWidget.routePath,
          builder: (context, params) => UpdatesignWidget(),
        ),
        FFRoute(
          name: GeneratesignWidget.routeName,
          path: GeneratesignWidget.routePath,
          builder: (context, params) => GeneratesignWidget(
            docref: params.getParam(
              'docref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['approved_add'],
            ),
          ),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/signIn';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: SpinKitFadingGrid(
                      color: FlutterFlowTheme.of(context).primary,
                      size: 50.0,
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
