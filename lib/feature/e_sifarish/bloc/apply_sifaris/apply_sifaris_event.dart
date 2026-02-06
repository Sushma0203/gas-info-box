part of 'apply_sifaris_bloc.dart';

abstract class ApplySifarisEvent  {}
class LoadingApplyEvent extends ApplySifarisEvent{}
class SubmitSifarishEvent extends ApplySifarisEvent{
  final Map<String,dynamic> body;
  SubmitSifarishEvent({required this.body});
}
