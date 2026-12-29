import 'package:go_router/go_router.dart';
import '../Presentation/get_started/get_started_screen.dart';
import '../Presentation/markets/markets_screen.dart';
import '../utils/token_manager.dart';

class Routes {
  static const getStarted = '/get-started';
  static const markets = '/';
}

final router = GoRouter(
  refreshListenable: TokenManager.token,
  redirect: (context, state) {
    final signedIn = TokenManager.token.value != null;
    final onLogin = state.matchedLocation == Routes.getStarted;
    if (!signedIn) return onLogin ? null : Routes.getStarted;
    return onLogin ? Routes.markets : null;
  },
  routes: [
    GoRoute(path: Routes.getStarted, builder: (_, __) => const GetStartedScreen()),
    GoRoute(path: Routes.markets, builder: (_, __) => const MarketsScreen()),
  ],
);
