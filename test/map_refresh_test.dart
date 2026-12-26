import 'package:every_door/providers/need_update.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test/test.dart';

void main() {
  test('map refresh reaches listeners on consecutive saves', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    var count = 0;
    container.listen(needMapUpdateProvider, (previous, next) => count++);
    final notifier = container.read(needMapUpdateProvider.notifier);
    notifier.trigger();
    notifier.trigger();
    expect(count, 2);
  });
}
