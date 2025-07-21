import 'package:get_it/get_it.dart';
import 'package:markiti_store/core/services/database_service.dart';
import 'package:markiti_store/core/services/firebase_auth_services.dart';
import 'package:markiti_store/core/services/firestore_service.dart';
import 'package:markiti_store/features/signup/data/repos/auth_repo_impl.dart';
import 'package:markiti_store/features/signup/domain/repos/auth_repo.dart';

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
