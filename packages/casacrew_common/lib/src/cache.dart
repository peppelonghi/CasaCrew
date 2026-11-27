mixin Cache<T> {
  T? get data;
  DateTime? get lastUpdated;
  Duration get timeToLive;

  bool isStillAlive() {
    if (data == null || lastUpdated == null) return false;
    return DateTime.now().difference(lastUpdated!) < timeToLive;
  }
}
