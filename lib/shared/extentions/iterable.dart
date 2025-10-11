extension IterableExtensions<T> on Iterable<T> {
  Iterable<T> divideWith(T separator) sync* {
    if (isEmpty) return;
    final iterator = this.iterator..moveNext();
    yield iterator.current;
    while (iterator.moveNext()) {
      yield separator;
      yield iterator.current;
    }
  }
}