part of 'get_all_lives_cubit.dart';

sealed class GetAllLivesState extends Equatable {
  const GetAllLivesState();

  @override
  List<Object> get props => [];
}

final class GetAllLivesInitial extends GetAllLivesState {}

final class GetAllLivesLodaing extends GetAllLivesState {}

final class GetAllLivesILodaied extends GetAllLivesState {
  final List<LiveEntitiy> lives;

  const GetAllLivesILodaied({required this.lives});
  @override
  List<Object> get props => [lives];
}

final class GetAllLivesFailure extends GetAllLivesState {
  final String message;

  const GetAllLivesFailure({required this.message});
  @override
  List<Object> get props => [message];
}
