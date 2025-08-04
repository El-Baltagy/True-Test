part of 'get_version_cubit.dart';

@immutable
abstract class GetVersionState {}

class GetVersionInitial extends GetVersionState {}

class GetVersionLoading extends GetVersionState {}

class GetVersionSuccess extends GetVersionState {
  final SharedVM? sharedVM;
  GetVersionSuccess({this.sharedVM});
}

class GetVersionFailure extends GetVersionState {


  GetVersionFailure( );
}

class GetVersionFailureServer extends GetVersionState {
  final String errorMessage;

  List<Object> get props => [errorMessage];

  GetVersionFailureServer(this.errorMessage);
}
