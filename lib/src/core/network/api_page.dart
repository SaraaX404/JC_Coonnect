import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:material_ui/material_ui.dart';

/// One page of a cursor-paginated list. [cursor] continues it; null at the
/// end. [total] is the list's `meta.total` when the endpoint reports it.
class ApiPage<T> {
  const ApiPage(this.items, {this.cursor, this.total});
  final List<T> items;
  final String? cursor;
  final int? total;
}

/// The `cursor` query parameter of `meta.next` (a full URL), null at the end.
String? cursorOf(String? next) =>
    next == null ? null : Uri.parse(next).queryParameters['cursor'];

/// An infinite list: [reload] fetches the first page, [loadMore] the next.
/// Rows already shown are never repeated, and a page that arrives after a
/// [reload] started is dropped.
class PagedItems<T> extends ChangeNotifier {
  PagedItems(this._fetch, {required this.idOf});
  final Future<ApiPage<T>> Function(String? cursor) _fetch;
  final String Function(T item) idOf;

  List<T> items = const [];
  int? total;
  bool loading = false;

  /// False until the first page arrived (show the skeleton).
  bool loaded = false;
  ApiException? error;
  String? _cursor;
  bool _done = false;
  int _generation = 0;
  bool _disposed = false;

  bool get hasMore => !_done;

  Future<void> reload() {
    _generation++;
    _cursor = null;
    _done = false;
    error = null;
    return _load(keep: false);
  }

  Future<void> loadMore() async {
    if (loading || _done || error != null || !loaded) return;
    await _load(keep: true);
  }

  /// Swaps a row in place (an optimistic update or the server's answer).
  void replace(T item) {
    items = [for (final i in items) idOf(i) == idOf(item) ? item : i];
    notifyListeners();
  }

  void remove(T item) {
    items = items.where((i) => idOf(i) != idOf(item)).toList();
    if (total != null) total = total! - 1;
    notifyListeners();
  }

  void insertFirst(T item) {
    items = [item, ...items];
    if (total != null) total = total! + 1;
    notifyListeners();
  }

  Future<void> _load({required bool keep}) async {
    final generation = _generation;
    loading = true;
    notifyListeners();
    try {
      final page = await _fetch(_cursor);
      if (generation != _generation || _disposed) return;
      final seen = keep ? items.map(idOf).toSet() : <String>{};
      items = [
        if (keep) ...items,
        ...page.items.where((item) => seen.add(idOf(item))),
      ];
      _cursor = page.cursor;
      _done = page.cursor == null;
      total = page.total;
      loaded = true;
      error = null;
    } on ApiException catch (e) {
      if (generation != _generation || _disposed) return;
      error = e;
      if (!keep) items = const [];
    } finally {
      if (generation == _generation && !_disposed) {
        loading = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
