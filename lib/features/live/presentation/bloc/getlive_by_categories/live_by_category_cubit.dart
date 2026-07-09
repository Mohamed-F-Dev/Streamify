import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nova_flix/features/live/domain/entity/live_entitiy.dart';
import 'package:nova_flix/features/live/domain/usecase/get_live_by_cate_usecase.dart';

part 'live_by_category_state.dart';

class LiveByCategoryCubit extends Cubit<LiveByCategoryState> {
  final GetLiveByCateUsecase getLiveByCateUsecase;
  LiveByCategoryCubit(this.getLiveByCateUsecase)
    : super(LiveByCategoryInitial());
  Future<void> fatchLive({required final List<String> catedoriesId}) async {
    emit(LiveByCategoryLoding());
    final res = await getLiveByCateUsecase.call(catedoriesId: catedoriesId);
    res.fold(
      (final failure) => emit(LiveByCategoryFailure(message: failure.messige)),
      (final lives) {
        emit(LiveByCategorylodaed(lives: lives));
      },
    );
  }
}
