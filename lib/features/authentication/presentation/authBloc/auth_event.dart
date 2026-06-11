part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class SignInWithGoogleEvent extends AuthEvent {}

final class ListFilesEvent extends AuthEvent {}

final class UploadFilesEvent extends AuthEvent {}

final class RestoreFilesEvent extends AuthEvent {}
