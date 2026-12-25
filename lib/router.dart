import 'package:go_router/go_router.dart';
import 'package:split_receipt/pages/appearance/appearance_page.dart';
import 'package:split_receipt/pages/assign/assign_page.dart';
import 'package:split_receipt/pages/details/details_page.dart';
import 'package:split_receipt/pages/history/history_page.dart';
import 'package:split_receipt/pages/home/home_page.dart';
import 'package:split_receipt/pages/items/items_page.dart';
import 'package:split_receipt/pages/people/people_page.dart';
import 'package:split_receipt/pages/result/result_page.dart';

GoRouter createRouter() {
  return GoRouter(
    initialLocation: HomePage.path,
    routes: [
      HomePage.route,
      ItemsPage.route,
      PeoplePage.route,
      AssignPage.route,
      DetailsPage.route,
      ResultPage.route,
      HistoryPage.route,
      AppearancePage.route,
    ],
  );
}
