part of 'sifaris_type_bloc.dart';

@immutable
abstract class SifarisTypeEvent {}

class SifarisTypeLoadingEvent extends SifarisTypeEvent {}

class FetchSifarishTypeEvent extends SifarisTypeEvent {}
