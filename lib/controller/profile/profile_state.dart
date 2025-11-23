part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}

final class GetUserDataLoadingState extends ProfileState {}

final class GetUserDataSuccessState extends ProfileState {}

final class GetUserDataFiledState extends ProfileState {}

///////////////////////////////////////////////////
final class PickImageLoadingState extends ProfileState {}

final class PickImageSuccessState extends ProfileState {}

///////////////////////////////////////////////////
final class UpdateUserDataLoading extends ProfileState {}

final class UpdateUserDataSuccess extends ProfileState {}

final class UpdateUserDataFailed extends ProfileState {}
/////////////////////////////////////////////////////////////
final class ChangeThemeMode extends ProfileState {}