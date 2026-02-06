// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'profile_bloc.dart';

abstract class ProfileEvent {}

class LoadingProfileEvent extends ProfileEvent {}

class ProfileInfoFetchEvent extends ProfileEvent {}

// class UpdateprofileInfoEvent extends ProfileEvent {
//   final SifarishLinkPostModel updateModel;
//   UpdateprofileInfoEvent({
//     required this.updateModel,
//   });
// }

class KycProfileSubmitEvent extends ProfileEvent {}
