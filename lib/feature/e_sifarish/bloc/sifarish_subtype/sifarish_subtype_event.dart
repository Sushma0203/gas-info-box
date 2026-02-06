part of 'sifarish_subtype_bloc.dart';

abstract class SifarishSubtypeEvent {}

class LoadingEvent extends SifarishSubtypeEvent {}

class FetchSifarishSubtypeEvent extends SifarishSubtypeEvent {
  final String id;
  FetchSifarishSubtypeEvent({required this.id});
}
