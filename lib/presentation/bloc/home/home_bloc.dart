import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/fetch_home_usecase.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final FetchHomeUseCase _fetchHomeUseCase;

  HomeBloc({required FetchHomeUseCase fetchHomeUseCase})
      : _fetchHomeUseCase = fetchHomeUseCase,
        super(const HomeInitial()) {
    on<FetchHomeDataEvent>(_onFetchHomeData);
    on<RefreshHomeDataEvent>(_onRefreshHomeData);
  }

  Future<void> _onFetchHomeData(
    FetchHomeDataEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      final data = await _fetchHomeUseCase.call();
      emit(HomeLoaded(data: data));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }

  Future<void> _onRefreshHomeData(
    RefreshHomeDataEvent event,
    Emitter<HomeState> emit,
  ) async {
    try {
      final data = await _fetchHomeUseCase.call();
      emit(HomeLoaded(data: data));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }
}
