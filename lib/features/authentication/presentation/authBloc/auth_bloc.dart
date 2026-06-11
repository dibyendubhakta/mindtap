import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:mindtap/core/services/db/db_service.dart';
import 'package:mindtap/features/authentication/presentation/authBloc/google_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  // SignInWithGoogle signInWithGoogle;
  DbServices _dbService;
  final GoogleDriveService _googleDriveService = GoogleDriveService();

  AuthBloc(this._dbService) : super(AuthInitial()) {
    on<SignInWithGoogleEvent>(_signInWithGoogleEvent);
    on<ListFilesEvent>(_listFilesEvent);
    on<UploadFilesEvent>(_uploadFilesEvent);
    on<RestoreFilesEvent>(_restoreFilesEvent);
  }

  FutureOr<void> _signInWithGoogleEvent(
    SignInWithGoogleEvent event,
    Emitter<AuthState> emit,
  ) async {
    /*
    GoogleSignIn googleSignIn;
    googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize(
      serverClientId:
          "388129551140-v0nongit7h3qvp1fknj6bph2jblrfn2m.apps.googleusercontent.com",
    );

    print("initialize complete");

    final authRes = await googleSignIn.authenticate(
      scopeHint: [drive.DriveApi.driveAppdataScope],
    );

    print("auth res: ${authRes.email}");

    final authClient = await authRes.authorizationClient.authorizeScopes([
      drive.DriveApi.driveAppdataScope,
    ]);

    print(
      "Auth email >> ${authRes.email}, name >> ${authRes.displayName}, token >> ${authClient?.accessToken}",
    );

    final driveClient = createDriveClient(authClient.accessToken);

    final backupFiles = await findBackupFileId(driveClient);

    print("Backup files >> ${backupFiles?.length}");

    final dir = Directory(DbServices.instance.store.directoryPath);

    final isExist = await dir.exists();

    print("isExist >> $isExist, dbpath >> $dir");

    DbServices.instance.store.close();

    await uploadTodoDb(accessToken: authClient.accessToken, dbPath: dir.path);
    */

    await _googleDriveService.signIn();

    // signInWithGoogle.call();
  }

  FutureOr<void> _listFilesEvent(
    ListFilesEvent event,
    Emitter<AuthState> emit,
  ) async {
    final files = await _googleDriveService.listFiles(maxResults: 10);
    // await _googleDriveService.uploadTextFile("test", "test content");
    files?.forEach((file) {
      print("files >> id: ${file.id}, name: ${file.name}");
    });
  }

  FutureOr<void> _uploadFilesEvent(
    UploadFilesEvent event,
    Emitter<AuthState> emit,
  ) async {
    final dbDirpath = _dbService.store.directoryPath;
    print("dbpath >> $dbDirpath");
    final dbFile = File("$dbDirpath/data.mdb");
    final isExist = await dbFile.exists();
    print("isExist >> $isExist");
    if (isExist) {
      await _googleDriveService.uploadFile(dbFile.path);
    }
  }

  FutureOr<void> _restoreFilesEvent(RestoreFilesEvent event, Emitter<AuthState> emit) async {
    final dbDirpath = _dbService.store.directoryPath;
    print("dbpath >> $dbDirpath");
    final dbFile = File("$dbDirpath/data.mdb");

    await _googleDriveService.restoreDatabase("1ESZdol4xLMMqS6hX2sfqWj_5GXP5Gr97zFziRhycMt8sDbbrQw", dbFile.path);
  }
}

Dio createDriveClient(String accessToken) {
  return Dio(
    BaseOptions(
      baseUrl: "https://www.googleapis.com/drive/v3/",
      headers: {"Authorization": "Bearer $accessToken"},
    ),
  );
}

Future<String?> findBackupFileId(Dio dio) async {
  final response = await dio.get(
    "files",
    queryParameters: {
      "spaces": "appDataFolder",
      "q": "name='todo_backup.db'",
      "fields": "files(id, name)",
    },
  );

  final files = response.data["files"];
  if (files != null && files.isNotEmpty) {
    return files[0]["id"];
  }

  return null;
}

Future<void> uploadTodoDb({
  required String accessToken,
  required String dbPath,
}) async {
  final dio = createDriveClient(accessToken);

  final fileId = await findBackupFileId(dio);

  final file = File("${dbPath}/data.mdb");

  final isExist = await file.exists();

  print("is exist >> $isExist");

  if (!isExist) {
    return;
  }

  final uploadDio = Dio(
    BaseOptions(
      baseUrl: "https://www.googleapis.com/upload/drive/v3/",
      headers: {"Authorization": "Bearer $accessToken"},
    ),
  );

  final formData = FormData.fromMap({
    "metadata": MultipartFile.fromString('''
      {
        "name": "todo_backup.db",
        "parents": ["appDataFolder"]
      }
      '''),
    "file": await MultipartFile.fromFile(dbPath),
  });

  if (fileId == null) {
    // CREATE
    await uploadDio.post("files?uploadType=multipart", data: formData);
  } else {
    // UPDATE
    await uploadDio.patch("files/$fileId?uploadType=multipart", data: formData);
  }

  print("Backup uploaded successfully");
}
