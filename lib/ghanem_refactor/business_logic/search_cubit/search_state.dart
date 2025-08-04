

abstract class SearchState {}

class SearchResultInitial extends SearchState {}


class LoadSearchResultDataState extends SearchState {}
class SuccessSearchResultDataState extends SearchState {}
class ErrorSearchResultDataState extends SearchState {}
class UpdateSearchResultDataState extends SearchState {}



