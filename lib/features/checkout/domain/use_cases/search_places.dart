import 'package:dartz/dartz.dart';
import 'package:markiti_store/core/errors/failures.dart';
import 'package:markiti_store/features/checkout/domain/repo/location_repo.dart';

class SearchPlaces {
  SearchPlaces(this.locationRepo);

  final LocationRepo locationRepo;

  Future<Either<Failure, List<Map<String, dynamic>>>> call(
    String input,
    String sessionToken,
  ) async {
    try {
      if (input.isEmpty) {
        return Right([]);
      }

      final result = await locationRepo.searchPlaces(input, sessionToken);
      return result.fold(
        (failure) => Left(failure),
        (places) => places.isEmpty
            ? Left(Failure('No places found for "$input"'))
            : Right(places),
      );
    } on Exception catch (e, st) {
      return Left(
        Failure('Failed to search places', exception: e, stackTrace: st),
      );
    }
  }
}
