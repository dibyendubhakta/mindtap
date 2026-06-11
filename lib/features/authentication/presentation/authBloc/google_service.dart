import 'dart:io';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/aiplatform/v1.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class GoogleDriveService {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  GoogleSignInAccount? _currentUser;
  drive.DriveApi? _driveApi;

  // Get current user
  GoogleSignInAccount? get currentUser => _currentUser;

  // Check if user is signed in
  bool get isSignedIn => _currentUser != null;

  // Initialize and sign in to Google
  Future<bool> signIn() async {
    try {
      // Initialize with required scopes
      await _googleSignIn.initialize(
        serverClientId:
            "388129551140-v0nongit7h3qvp1fknj6bph2jblrfn2m.apps.googleusercontent.com",
      );

      // Authenticate user
      final account = await _googleSignIn.authenticate(
        scopeHint: [drive.DriveApi.driveFileScope],
      );

      _currentUser = account;
      print("Sign in complete");

      await _initializeDriveApi(account);
      return true;
    } catch (error) {
      print('Error signing in: $error');
      return false;
    }
  }

  // Sign out from Google
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    _currentUser = null;
    _driveApi = null;
  }

  // Initialize Drive API using authentication headers
  Future<void> _initializeDriveApi(GoogleSignInAccount account) async {
    // For Android, authorizationClient provides the authenticated client
    /*final dynamic authClient = account.authorizationClient;

    if (authClient is http.Client) {
      print("if part execute");
      _driveApi = drive.DriveApi(authClient);
    } else {
      print("else part execute email >> ${account.email}");
      account.authorizationClient.authorizationForScopes([
        drive.DriveApi.driveScope,
      ]);
      // Fallback: wrap in our custom client
      _driveApi = drive.DriveApi(_AuthenticatedHttpClient(authClient));
      final watch = await _driveApi?.about.get();
      print("drive api >> ${watch}");
    }*/

    final clientAuthorization = await account.authorizationClient
        .authorizeScopes([drive.DriveApi.driveFileScope]);
    print("sign in with scope >> ${clientAuthorization.accessToken}");
    final client = _GoogleAuthClient(clientAuthorization.accessToken);
    _driveApi = drive.DriveApi(client);
    print("drive client >> ${_driveApi?.about}");
  }

  // List files from Google Drive
  Future<List<drive.File>> listFiles({int maxResults = 10}) async {
    if (_driveApi == null) {
      throw Exception('Drive API not initialized. Please sign in first.');
    }

    try {
      final fileList = await _driveApi!.files.list(
        pageSize: maxResults,
        orderBy: 'modifiedTime desc',
        $fields: 'files(id, name, mimeType, modifiedTime, size)',
        spaces: 'appDataFolder'
      );
      print("file list >> ${fileList.files?.length}");

      return fileList.files ?? [];
    } catch (error) {
      print('Error listing files: $error');
      return [];
    }
  }

  // Upload a text file to Google Drive
  Future<drive.File?> uploadTextFile(String fileName, String content) async {
    if (_driveApi == null) {
      throw Exception('Drive API not initialized. Please sign in first.');
    }

    try {
      final file = drive.File();
      file.name = fileName;
      file.mimeType = 'text/plain';

      final response = await _driveApi!.files.create(
        file,
        uploadMedia: drive.Media(
          Stream.value(content.codeUnits),
          content.length,
        ),
      );

      return response;
    } catch (error) {
      print('Error uploading file: $error');
      return null;
    }
  }

  // Upload a text file to Google Drive
  Future<drive.File?> uploadFile(String filePath) async {
    if (_driveApi == null) {
      throw Exception('Drive API not initialized. Please sign in first.');
    }

    try {
      final file = File(filePath);

      if (!file.existsSync()) throw Exception("File not exist");

      // prepare file
      final media = drive.Media(file.openRead(), file.lengthSync());
      final uploadFile = drive.File()
        ..name = "data.mdb"
        ..parents = ["appDataFolder"];

      print("start uploading...............");
      final response = await _driveApi!.files.create(
        uploadFile,
        uploadMedia: media,
        uploadOptions: drive.UploadOptions()
      );
      print("---------- uploading complete ----------------");

      return response;
    } catch (error) {
      print('Error uploading file: $error');
      return null;
    }
  }

  Future<void> restoreDatabase(String remoteFileId, String localFilePath) async {
    try {
      final dbFile = File(localFilePath);

      // 2. Download the remote file
      drive.Media media = await _driveApi!.files.get(
        remoteFileId,
        downloadOptions: drive.DownloadOptions.fullMedia,
      ) as drive.Media;

      // 3. Overwrite the local file
      List<int> dataStore = [];
      await media.stream.forEach((chunk) => dataStore.addAll(chunk));
      await dbFile.writeAsBytes(dataStore, flush: true);

    } finally {
      // 4. Re-initialization
      print("restoration complete --------------");
    }
  }

  // Delete a file from Google Drive
  Future<bool> deleteFile(String fileId) async {
    if (_driveApi == null) {
      throw Exception('Drive API not initialized. Please sign in first.');
    }

    try {
      await _driveApi!.files.delete(fileId);
      return true;
    } catch (error) {
      print('Error deleting file: $error');
      return false;
    }
  }

  // Search files by name
  Future<List<drive.File>> searchFiles(String query) async {
    if (_driveApi == null) {
      throw Exception('Drive API not initialized. Please sign in first.');
    }

    try {
      final fileList = await _driveApi!.files.list(
        q: "name contains '$query'",
        $fields: 'files(id, name, mimeType, modifiedTime, size)',
      );

      return fileList.files ?? [];
    } catch (error) {
      print('Error searching files: $error');
      return [];
    }
  }
}

// HTTP Client that wraps the authorization client
class _AuthenticatedHttpClient extends http.BaseClient {
  final dynamic _authClient;
  final http.Client _fallbackClient = http.Client();

  _AuthenticatedHttpClient(this._authClient);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    // Try to use the auth client's send method if it exists
    if (_authClient != null) {
      try {
        return await _authClient.send(request);
      } catch (e) {
        print('Auth client send failed: $e');
      }
    }
    // Fallback to regular client
    return _fallbackClient.send(request);
  }

  @override
  void close() {
    _fallbackClient.close();
  }
}

class _GoogleAuthClient extends http.BaseClient {
  final String accessToken;
  final http.Client _inner = http.Client();

  _GoogleAuthClient(this.accessToken);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers['Authorization'] = 'Bearer $accessToken';
    return _inner.send(request);
  }
}
