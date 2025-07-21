import 'package:get_it/get_it.dart';

import '../../features/signup/data/repos/auth_repo_impl.dart';
import '../../features/signup/domain/repos/auth_repo.dart';
import 'database_service.dart';
import 'firebase_auth_services.dart';
import 'firestore_service.dart';

final getIt = GetIt.instance;

void setupGetIt() {
  getIt.registerSingleton<FirebaseAuthServices>(FirebaseAuthServices());

  getIt.registerSingleton<DatabaseService>(FirestoreService());

  getIt.registerSingleton<AuthRepo>(
    AuthRepoImpl(
      firebaseAuthServices: getIt<FirebaseAuthServices>(),
      databaseService: getIt<DatabaseService>(),
    ),
  );
}
