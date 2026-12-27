import 'package:flutter/material.dart';
import 'elyra_store.dart';

class ElyraScope extends InheritedNotifier<ElyraStore> {
  const ElyraScope({
    super.key,
    required ElyraStore store,
    required super.child,
  }) : super(notifier: store);

  static ElyraStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ElyraScope>();
    assert(scope != null, 'ElyraScope not found in widget tree');
    return scope!.notifier!;
  }
}

extension ElyraContextX on BuildContext {
  ElyraStore get elyra => ElyraScope.of(this);
}
