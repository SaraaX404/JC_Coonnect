import 'package:flutter_test/flutter_test.dart';
import 'package:jc_connect_app/src/core/network/api_page.dart';

void main() {
  test('paged items load more skips rows already shown', () async {
    final pages = {
      null: const ApiPage(['a', 'b'], cursor: 'p2'),
      'p2': const ApiPage(['b', 'c']),
    };
    final list = PagedItems<String>(
      (cursor) async => pages[cursor]!,
      idOf: (s) => s,
    );

    await list.reload();
    await list.loadMore();

    expect(list.items, ['a', 'b', 'c']);
    expect(list.hasMore, isFalse);
  });

  test('cursor of meta.next reads its cursor parameter', () {
    expect(
      cursorOf(
        'http://localhost:8000/api/v1/events?cursor=cD0y%3D&page_size=2',
      ),
      'cD0y=',
    );
    expect(cursorOf(null), isNull);
  });
}
