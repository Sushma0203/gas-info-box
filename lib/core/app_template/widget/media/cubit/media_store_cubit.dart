import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';

part 'media_store_state.dart';

class MediaModel {
  final String? filePath;
  final AttachmentType attachmentType;

  MediaModel({this.filePath, this.attachmentType = AttachmentType.image});
}

class MediaStoreCubit extends Cubit<MediaModel?> {
  MediaStoreCubit() : super(null);

  void setMedia(MediaModel? media) {
    emit(media);
  }

  void removeMedia() {
    emit(null);
  }
}
