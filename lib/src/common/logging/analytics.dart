/// Minimal analytics contract.
///
/// Concrete implementation (Firebase Analytics/other) should be hidden behind DI.
abstract class IAnalytics {
  void onScreenOpened(String screenName);
  void onScreenBack(String screenName);

  void logEvent(
    String eventName, [
    Map<String, String>? parameters,
  ]);

  Future<void> addCollection({
    required String collection,
    String? documentId,
    required Map<String, dynamic> data,
    bool merge = false,
  });
}
