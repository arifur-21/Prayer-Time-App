class PaginationHelper<T> {
  int _page = 1;
  bool _isLoading = false;
  bool _hasMore = true;
  final int limit;
  final Future<List<T>> Function(int page, int limit) fetchFunction;
  final List<T> items = [];

  PaginationHelper({
    required this.fetchFunction,
    this.limit = 10,
  });

  bool get hasMore => _hasMore;

  Future<List<T>> loadNextPage({bool reset = false}) async {


  //  If a request is already in progress (_isLoading == true), then instead of making a new request, it simply returns the currently available items. This helps prevent double requests.
    if (_isLoading) return items;
   // If the server indicates that there is no more data (_hasMore == false) and if are not performing a reset, then there is no need to fetch more data — simply return the existing items and end the function.
    if (!_hasMore && !reset) return items;

    if (reset) {
      _page = 1;
      _hasMore = true;
      items.clear();
    }

    _isLoading = true;
    final newItems = await fetchFunction(_page, limit);

    if (newItems.isEmpty) {
      _hasMore = false;
    } else {
      _page++;
      items.addAll(newItems);
    }

    _isLoading = false;
    return items;
  }

  void reset() {
    _page = 1;
    _hasMore = true;
    items.clear();
  }
}
