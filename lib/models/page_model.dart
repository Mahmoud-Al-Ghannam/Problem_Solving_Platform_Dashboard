class PageModel<T> {
  final List<T> items;
  final int totalItems;
  final int totalPages;
  final int currentPage;
  final bool hasMore;

  PageModel({
    required this.items,
    required this.totalItems,
    required this.totalPages,
    required this.currentPage,
    required this.hasMore,
  });
}
