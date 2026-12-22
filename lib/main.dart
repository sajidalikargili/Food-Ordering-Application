import 'package:code/core/constant/app_colors.dart';
import 'package:code/features/auth/bloc/signout_bloc.dart';
import 'package:code/features/auth/service/AuthService.dart';
import 'package:code/features/cart/bloc/cart_bloc.dart';
import 'package:code/features/cart/bloc/cart_event.dart';
import 'package:code/features/cart/service/cart_service.dart';
import 'package:code/features/favourite/data/bloc/favorite_bloc.dart';
import 'package:code/features/favourite/data/bloc/favorite_event.dart';
import 'package:code/features/favourite/data/service/favourite_service.dart';
import 'package:code/features/home/data/service/category_service.dart';
import 'package:code/features/home/presentation/bloc/category_bloc.dart';
import 'package:code/features/home/presentation/bloc/category_event.dart';
import 'package:code/features/login/data/login_service.dart';
import 'package:code/features/my_order/data/repository/my_order_repository.dart';
import 'package:code/features/my_order/presentation/bloc/my_order_bloc.dart';
import 'package:code/features/my_order/presentation/bloc/my_order_event.dart';
import 'package:code/features/my_order/presentation/bloc/my_order_state.dart';
import 'package:code/features/product/data/service/product_service.dart';
import 'package:code/features/product/presentation/bloc/product_bloc.dart';
import 'package:code/features/profile/data/bloc/profile_bloc.dart';
import 'package:code/features/profile/data/service/profile_service.dart';
import 'package:code/features/register/data/bloc/register_bloc.dart';
import 'package:code/features/login/presentation/bloc/login_bloc.dart';
import 'package:code/features/register/data/service/register_service.dart';
import 'package:code/features/review/data/service/review_service.dart';
import 'package:code/features/review/presentation/bloc/review_bloc.dart';
import 'package:code/features/splash/splash_screen.dart';
import 'package:code/features/theme/bloc/theme_bloc.dart';
import 'package:code/features/theme/bloc/theme_event.dart';
import 'package:code/features/theme/bloc/theme_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/route/app_page.dart';
import 'core/route/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'features/firebase/firebase_options.dart';
void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final categoryService=CategoryService();
  final productService=ProductService();
  final cartService=CartService();
  final profileService=ProfileService();
  final authservice=Authservice();
  final myOrderRepository=MyOrderRepository();
  final favouritService=FavouriteService();
  final reviewService=ReviewService();
  runApp(
MultiBlocProvider(
    providers: [
  BlocProvider(create: (_)=>ThemeBloc()..add(LoadTheme())),
  BlocProvider(create: (_)=>LoginBloc(loginService: LoginService())),
  BlocProvider(create: (_)=>RegisterBloc(registerService: RegisterService())),
  BlocProvider(create: (_)=>CategoryBloc(categoryService: categoryService)..add(FatchCategoryEvent())),
  BlocProvider(create: (_)=>ProductBloc(productService: productService)),
  BlocProvider(create: (_)=>CartBloc(cartService: cartService)..add(LoadCartEvent())),
  BlocProvider(create: (_)=>ProfileBloc(profileService: profileService)  ),
  BlocProvider(create: (_)=>SignoutBloc(authservice: authservice)),
  BlocProvider(create: (_)=>MyOrderBloc(myOrderRepository: myOrderRepository)..add(LoadMyOrderEvent())),
  BlocProvider(create: (_)=>FavoriteBloc(favouriteService: favouritService)..add(LoadFavoriteEvent())),
  BlocProvider(create: (_)=>ReviewBloc(reviewService: reviewService))
 ], child: MyApp())
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
   return BlocBuilder<ThemeBloc,ThemeState>(builder: (context,state){
     return MaterialApp(
       debugShowCheckedModeBanner: false,
       title: 'Flutter Demo',
       theme: AppTheme.lightTheme,
       themeMode: state.themeMode,
       darkTheme: AppTheme.darkTheme,
       initialRoute: AppRoutes.splash,
       onGenerateRoute: AppPage().generateRoute,
     );
   });
  }
}


