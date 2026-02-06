part of 'sifarish_form_bloc.dart';

@immutable
abstract class SifarishFormEvent {}

class SifarishFormLoadingEvent extends SifarishFormEvent {}

class FetchDynamicFormEvent extends SifarishFormEvent {
  final String id;
  FetchDynamicFormEvent({required this.id});
}
