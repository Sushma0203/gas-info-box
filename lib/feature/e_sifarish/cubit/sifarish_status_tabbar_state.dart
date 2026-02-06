part of 'sifarish_status_tabbar_cubit.dart';

sealed class SifarishStatusTabbarState extends Equatable {
  final String slug;
  const SifarishStatusTabbarState({required this.slug});

  @override
  List<Object> get props => [];
}

final class SifarishStatusTabbarInitial extends SifarishStatusTabbarState {
  SifarishStatusTabbarInitial({required super.slug});
}
