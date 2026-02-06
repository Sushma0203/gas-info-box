class PaginationFilterParamModel {
  int? currentPage;
  String? search;
  bool? descending;
  bool isToRefresh;
  String? filters;
  int? fromloader;
  String? sortBy;
  int? rowsPerPage;
  int? perPage;
  int? total;
  PaginationFilterParamModel({
    this.descending = true,
    this.isToRefresh = true,
    this.filters,
    this.sortBy = 'created_at',
    this.fromloader = 1,
    this.rowsPerPage = 15,
    this.perPage = 10,
    this.total,
    this.search,
    this.currentPage,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (search != null) data['query'] = search;
    if (currentPage != null) data['page'] = currentPage ?? rowsPerPage;

    if (descending != null) data['descending'] = descending;
    data['isToRefresh'] = isToRefresh;
    if (filters != null) data['filters'] = filters;
    data['fromloader'] = fromloader;
    data['per_page'] = rowsPerPage ?? currentPage;
    data['descending'] = descending ?? true;
    return data;
  }

  PaginationFilterParamModel copyWith({
    int? currentPage,
    String? createdAt,
    bool? descending,
    bool? isToRefresh,
    String? filters,
    int? fromloader,
    String? sortBy,
    int? rowsPerPage,
    int? total,
    String? search,
  }) {
    return PaginationFilterParamModel(
      currentPage: currentPage ?? this.currentPage,
      descending: descending ?? this.descending,
      isToRefresh: isToRefresh ?? this.isToRefresh,
      filters: filters ?? this.filters,
      fromloader: fromloader ?? this.fromloader,
      sortBy: sortBy ?? this.sortBy,
      perPage: perPage ?? this.perPage,
      rowsPerPage: rowsPerPage ?? this.rowsPerPage,
      total: total ?? this.total,
      search: search ?? this.search,
    );
  }
}
