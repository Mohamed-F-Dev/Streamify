part of 'categorylive_cubit.dart';

sealed class CategoryliveState extends Equatable {
  const CategoryliveState();

  @override
  List<Object> get props => [];
}

final class CategoryliveInitial extends CategoryliveState {}

final class CategoryliveLodingStat extends CategoryliveState {}

final class CategoryliveLodaedState extends CategoryliveState {
  final Map<String, List<CategoryLiveModel>> categories;

  const CategoryliveLodaedState({required this.categories});
  @override
  List<Object> get props => [categories];
}

final class CategoryliveFailureState extends CategoryliveState {
  final String message;

  const CategoryliveFailureState({required this.message});

  @override
  List<Object> get props => [message];
}
