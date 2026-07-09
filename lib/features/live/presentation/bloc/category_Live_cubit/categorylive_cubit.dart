import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:nova_flix/features/live/data/model/category_live_model.dart';
import 'package:nova_flix/features/live/domain/usecase/get_category_live_usecase.dart';

part 'categorylive_state.dart';

class CategoryliveCubit extends Cubit<CategoryliveState> {
  final GetCategoryLiveUsecase getCategoryLiveUsecase;
  CategoryliveCubit(this.getCategoryLiveUsecase) : super(CategoryliveInitial());
  Future<void> fatchCategory() async {
    emit(CategoryliveLodingStat());
    final res = await getCategoryLiveUsecase.call();
    res.fold(
      (final failure) =>
          emit(CategoryliveFailureState(message: failure.messige)),
      (final category) {
        emit(CategoryliveLodaedState(categories: category));
      },
    );
  }
}
