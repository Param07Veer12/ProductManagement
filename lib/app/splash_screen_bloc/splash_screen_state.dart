part of 'splash_screen_bloc.dart';

 class SplashScreenState {
  const SplashScreenState({
    this.isError = false,
    this.errorMessage,
    this.success = false,
    this.refreshData ,

  });

  final bool isError;
  final String? errorMessage;
  final bool success;
  final GetRefreshData? refreshData;


  SplashScreenState copyWith({
    bool? isError,
    String? errorMessage,
    bool? success,
    GetRefreshData? refreshData,


  }) {
    return SplashScreenState(
        isError: isError ?? this.isError,
        errorMessage: errorMessage ?? this.errorMessage,
        success: success ?? this.success,
      refreshData: refreshData ?? this.refreshData,

    );
  }
}

class Initial extends SplashScreenState {}

class Loading extends SplashScreenState {}

class Loaded extends SplashScreenState {}