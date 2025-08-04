part of 'app_layout_cubit.dart';

@immutable
abstract class AppLayoutState {}

class AppLayoutInitial extends AppLayoutState {}

class OnItemTappedState extends AppLayoutState {}
class OpenDrawer extends AppLayoutState {}

class ConnectionSuccess extends AppLayoutState {} // todo delete

class ConnectionFailure extends AppLayoutState {}

class ChangeValueState extends AppLayoutState {}
