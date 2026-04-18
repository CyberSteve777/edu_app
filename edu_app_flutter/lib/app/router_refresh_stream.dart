import 'package:flutter/foundation.dart';

/// Notifies [GoRouter] when [listenable] changes (e.g. auth state).
class GoRouterRefreshListenable extends ChangeNotifier {
  GoRouterRefreshListenable(Listenable listenable) : _listenable = listenable {
    _listenable.addListener(_onUpdate);
    notifyListeners();
  }

  final Listenable _listenable;

  void _onUpdate() => notifyListeners();

  @override
  void dispose() {
    _listenable.removeListener(_onUpdate);
    super.dispose();
  }
}
