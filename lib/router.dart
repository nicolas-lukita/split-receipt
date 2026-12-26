import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:split_receipt/pages/assignment_page/assignment_page.dart';
import 'package:split_receipt/pages/home/home_page.dart';
import 'package:split_receipt/pages/num_people/num_people_page.dart';
import 'package:split_receipt/pages/result_page/result_page.dart';
import 'package:split_receipt/pages/transactions/transactions_page.dart';

final appNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'navigatorKey');

String? _redirect(BuildContext context, GoRouterState state) {
  return null;
}

final mainRoutes = [
  HomePage.route,
  TransactionsPage.route,
  NumPeoplePage.route,
  ResultPage.route,
  AssignmentPage.route,
];

GoRouter mainRouter() {
  return GoRouter(
      initialLocation: HomePage.path,
      routes: mainRoutes,
      redirect: _redirect,
      navigatorKey: appNavigatorKey);
}
