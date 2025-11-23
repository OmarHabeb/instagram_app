part of 'chat_cubit.dart';

@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class sendMessageLoading extends ChatState {}
final class sendMessageSuccess extends ChatState {}

final class GetMessageLoading extends ChatState {}
final class GetMessageSuccess extends ChatState {}

final class GetAllUsersLoadingState extends ChatState {}
final class GetAllUsersSuccessState extends ChatState {}
