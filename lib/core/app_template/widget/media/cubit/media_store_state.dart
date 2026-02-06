part of 'media_store_cubit.dart';

sealed class MediaStoreState extends Equatable {
  const MediaStoreState();

  @override
  List<Object> get props => [];
}

final class MediaStoreInitial extends MediaStoreState {}
