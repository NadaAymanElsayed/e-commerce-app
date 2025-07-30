import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/firebase_options.dart';
import 'features/PopularProductPage/data/BestForYouProductRemoteDataSource.dart';
import 'features/PopularProductPage/data/BuyAgainProductRemoteDataSource.dart';
import 'features/PopularProductPage/data/PopularProductRemoteDataSource.dart';
import 'features/PopularProductPage/data/dummy_usecases/dummyUsecases.dart';
import 'features/PopularProductPage/domain/usecases/GetBestForYouProductsUseCase.dart';
import 'features/PopularProductPage/domain/usecases/GetBuyAgainProductsUseCase.dart';
import 'features/PopularProductPage/domain/usecases/getPopulaRProductsUsecase.dart';
import 'features/PopularProductPage/dummy/repositories/BestForYouProductRepositoryImpl.dart';
import 'features/PopularProductPage/dummy/repositories/BuyAgainProductRepositoryImpl.dart';
import 'features/PopularProductPage/dummy/repositories/DummyRepositories.dart';
import 'features/PopularProductPage/dummy/repositories/PopularProductRepositoryImpl.dart';
import 'features/PopularProductPage/presentation/cubit/BestForYouProductCubit.dart';
import 'features/PopularProductPage/presentation/cubit/BuyAgainProductCubit.dart';
import 'features/PopularProductPage/presentation/cubit/PopularProductCubit.dart';
import 'features/PopularProductPage/repositories/productRepository.dart';
import 'features/home/manager/home_cubit/home_cubit.dart';
import 'features/home/presentation/view/home_view.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool useDummy = false;

  late PopularProductRepository popularRepository;
  late BuyAgainProductRepository buyAgainRepository;
  late BestForYouProductRepository bestForYouRepository;

  late GetPopularProductsUseCase getPopularProductsUseCase;
  late GetBuyAgainProductsUseCase getBuyAgainProductsUseCase;
  late GetBestForYouProductsUseCase getBestForYouProductsUseCase;

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    final firestore = FirebaseFirestore.instance;

    final popularRemoteDS = PopularProductRemoteDataSource(firestore);
    final buyAgainRemoteDS = BuyAgainProductRemoteDataSource(firestore);
    final bestForYouRemoteDS = BestForYouProductRemoteDataSource(firestore);

    popularRepository = PopularProductRepositoryImpl(popularRemoteDS);
    buyAgainRepository = BuyAgainProductRepositoryImpl(buyAgainRemoteDS);
    bestForYouRepository = BestForYouProductRepositoryImpl(bestForYouRemoteDS);

  } catch (e) {
    print('Firebase initialization failed: $e');
    useDummy = true;

    popularRepository = DummyPopularRepository();
    buyAgainRepository = DummyBuyAgainRepository();
    bestForYouRepository = DummyBestForYouRepository();
  }

  getPopularProductsUseCase = GetPopularProductsUseCase(popularRepository);
  getBuyAgainProductsUseCase = GetBuyAgainProductsUseCase(buyAgainRepository);
  getBestForYouProductsUseCase = GetBestForYouProductsUseCase(bestForYouRepository);

  runApp(
    buildApp(
      getPopularProductsUseCase,
      getBuyAgainProductsUseCase,
      getBestForYouProductsUseCase,
      popularRepository,
      buyAgainRepository,
      bestForYouRepository,
    ),
  );
}



Widget buildApp(
    GetPopularProductsUseCase popularUseCase,
    GetBuyAgainProductsUseCase buyAgainUseCase,
    GetBestForYouProductsUseCase bestForYouUseCase,
    PopularProductRepository popularRepository,
    BuyAgainProductRepository buyAgainRepository,
    BestForYouProductRepository bestForYouRepository,
    ) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    minTextAdapt: true,
    splitScreenMode: true,
    builder: (context, child) {
      return MultiRepositoryProvider(
        providers: [
          RepositoryProvider<PopularProductRepository>.value(value: popularRepository),
          RepositoryProvider<BuyAgainProductRepository>.value(value: buyAgainRepository),
          RepositoryProvider<BestForYouProductRepository>.value(value: bestForYouRepository),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<PopularProductCubit>(
              create: (_) => PopularProductCubit(
                getPopularProductsUseCase: popularUseCase,
                getDummyPopularProductsUseCase: dummyPopularUseCase,
              )..fetchPopularProducts(),
            ),
            BlocProvider<BuyAgainProductCubit>(
              create: (_) => BuyAgainProductCubit(
                getBuyAgainProductsUseCase: buyAgainUseCase,
                getDummyBuyAgainProductsUseCase: dummyBuyAgainUseCase,
              )..fetchBuyAgainProducts(),
            ),
            BlocProvider<BestForYouProductCubit>(
              create: (_) => BestForYouProductCubit(
                getBestForYouProductsUseCase: bestForYouUseCase,
                getDummyBestForYouProductsUseCase: dummyBestForYouUseCase,
              )..fetchBestForYouProducts(),
            ),

            BlocProvider<HomeCubit>(
              create: (context) => HomeCubit(
                popularRepository: RepositoryProvider.of<PopularProductRepository>(context),
                buyAgainRepository: RepositoryProvider.of<BuyAgainProductRepository>(context),
                bestForYouRepository: RepositoryProvider.of<BestForYouProductRepository>(context),
              )..fetchHomeData(),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            home: HomeView(),
          ),
        ),
      );
    },
  );
}

