part of 'sifarish_detail_bloc.dart';

abstract class SifarishDetailEvent  {}
class LoadingEvent extends SifarishDetailEvent{}
class FetchSifarishDetailEvent extends SifarishDetailEvent{
  final String id;
  FetchSifarishDetailEvent({required this.id});
}
