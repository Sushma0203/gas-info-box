// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'relative_information_bloc.dart';

abstract class RelativeInformationEvent {}

class FetchRelativeInfoEvent extends RelativeInformationEvent {
  final bool isRefresh;
  FetchRelativeInfoEvent({this.isRefresh = false});
}

class LoadingEvent extends RelativeInformationEvent {}

// class UpdateRelativeInfoEvent extends RelativeInformationEvent {
//   final SifarishLinkPostModel relativeInfoModel;
//   UpdateRelativeInfoEvent({
//     required this.relativeInfoModel,
//   });
// }

// class AddRelativeInfoEvent extends RelativeInformationEvent {
//   final SifarishLinkPostModel relativeInfoModel;
//   AddRelativeInfoEvent({
//     required this.relativeInfoModel,
//   });
// }
