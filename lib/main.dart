import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/firebase_options.dart';
import 'features/home/manager/home_cubit/home_cubit.dart';
import 'features/home/presentation/view/home_view.dart';
import 'features/product_sections/data/data_source/best_for_you_product_remote_data_source.dart';
import 'features/product_sections/data/data_source/buy_again_product_remote_data_source.dart';
import 'features/product_sections/data/data_source/popular_product_remote_data_source.dart';
import 'features/product_sections/data/repositories_impl/best_for_you_product_repository_impl.dart';
import 'features/product_sections/data/repositories_impl/buy_again_product_repository_impl.dart';
import 'features/product_sections/data/repositories_impl/dummy_repositories.dart';
import 'features/product_sections/data/repositories_impl/popular_product_repository_impl.dart';
import 'features/product_sections/domain/dummy_usecases/dummy_usecases.dart';
import 'features/product_sections/domain/repositories/product_repository.dart';
import 'features/product_sections/domain/use_cases/get_best_for_you_products_use_case.dart';
import 'features/product_sections/domain/use_cases/get_buy_again_products_use_case.dart';
import 'features/product_sections/domain/use_cases/get_popular_products_use_case.dart';
import 'features/product_sections/manager/cubit/best_for_you_product_cubit.dart';
import 'features/product_sections/manager/cubit/buy_again_product_cubit.dart';
import 'features/product_sections/manager/cubit/popular_product_cubit.dart';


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

