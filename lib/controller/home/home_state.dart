part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

///////////////////////////////////////////////////
final class PickLoadingState extends HomeState {}

final class PickSuccessState extends HomeState {}

/////////////////////////////////////////////////////
final class UploadPostLoadingState extends HomeState {}

final class UploadPostSuccessState extends HomeState {}

///////////////////////////////////////////////////
final class UploadStoryLoadingState extends HomeState {}

final class UploadStorySuccessState extends HomeState {}
///////////////////////////////////////////////////

final class PlayVideoLoadingState extends HomeState {}

final class PlayVideoSuccessState extends HomeState {}

///////////////////////////////////////////////////////
final class GetUserPostsLoadingState extends HomeState {}

final class GetUserPostsSuccessState extends HomeState {}

final class GetUserReelsLoadingState extends HomeState {}

final class GetUserReelsSuccessState extends HomeState {}
///////////////////////////////////////////////////////

final class GetAllPostsLoadingState extends HomeState {}

final class GetAllPostsSuccessState extends HomeState {}

//////////////////////////////////////////////////////////
final class GetAllReelsLoadingState extends HomeState {}

final class GetAllReelsSuccessState extends HomeState {}

////////////////////////////////////////////////////////
final class GetAllStorysLoadingState extends HomeState {}

final class GetAllStorysSuccessState extends HomeState {}

////////////////////////////////////////////////////////
final class GetAllUsersLoadingState extends HomeState {}

final class GetAllUsersSuccessState extends HomeState {}

////////////////////////////////////////////////////////
final class LikeDone extends HomeState {}

////////////////////////////////////////////////
final class FollowDon extends HomeState {}

final class ExpiredStorysChecker extends HomeState {}

final class SearchSate extends HomeState {}
