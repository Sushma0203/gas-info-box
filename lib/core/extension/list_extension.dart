extension FirstWhereOrNull<T> on Iterable<T> {
  firstWhereOrNull(bool Function(T) condition) {
    final data = where((condition)).toList();
    return data.isEmpty ? null : data[0];
  }
}
