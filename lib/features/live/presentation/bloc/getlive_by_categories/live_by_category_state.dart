part of 'live_by_category_cubit.dart';

sealed class LiveByCategoryState extends Equatable {
  const LiveByCategoryState();

  @override
  List<Object> get props => [];
}

final class LiveByCategoryInitial extends LiveByCategoryState {}

final class LiveByCategoryLoding extends LiveByCategoryState {}

final class LiveByCategorylodaed extends LiveByCategoryState {
  final Map<String, List<LiveEntitiy>> lives;

  const LiveByCategorylodaed({required this.lives});
  @override
  List<Object> get props => [lives];
}

final class LiveByCategoryFailure extends LiveByCategoryState {
  final String message;

  const LiveByCategoryFailure({required this.message});
  @override
  List<Object> get props => [message];
}
