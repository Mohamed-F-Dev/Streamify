import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nova_flix/features/live/domain/entity/live_entitiy.dart';
import 'package:nova_flix/features/live/domain/usecase/get_all_lives_usecase.dart';

part 'get_all_lives_state.dart';

class GetAllLivesCubit extends Cubit<GetAllLivesState> {
  final GetAllLivesUsecase getAllLivesUsecase;
  GetAllLivesCubit(this.getAllLivesUsecase) : super(GetAllLivesInitial());
  bool hasmore = false;
  List<LiveEntitiy> allLives = [];
  int skip = 0;
  int limit = 50;

  Future<void> fatchAllLives({final bool redmore = false}) async {
    if (redmore && !hasmore) return;
    if (!redmore) {
      hasmore = true;
      allLives.clear();
      skip = 0;
      emit(GetAllLivesLodaing());
    }
    final res = await getAllLivesUsecase.call(skip: skip, limit: limit);
    res.fold((final l) => emit(GetAllLivesFailure(message: l.messige)), (
      final lives,
    ) {
      if (lives.isEmpty) {
        hasmore = false;
      } else {
        allLives.addAll(lives);
        emit(GetAllLivesILodaied(lives: List.from(allLives)));
        skip += limit;
      }
    });
  }
}
