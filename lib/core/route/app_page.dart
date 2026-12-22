
import 'package:code/features/my_order/data/model/order_item_model.dart';
import 'package:code/features/review/presentation/screen/review_screen.dart';
import 'package:code/features/setting/presentation/screen/setting_screen.dart';
import 'package:flutter/material.dart';

import 'package:code/core/route/app_routes.dart';
import 'package:code/features/about_us/about_us_screen.dart';
import 'package:code/features/cart/cart_screen.dart';
import 'package:code/features/checkout/checkout_screen.dart';
import 'package:code/features/detail/detail_screen.dart';
import 'package:code/features/favourite/presentation/favourite_screen.dart';
import 'package:code/features/help_support/help_support_screen.dart';
import 'package:code/features/home/presentation/home_screen.dart';
import 'package:code/features/login/presentation/login_screen.dart';
import 'package:code/features/main/main_screen.dart';
import 'package:code/features/my_order/data/model/order_model.dart';
import 'package:code/features/my_order/presentation/screen/my_order_detail_screen.dart';
import 'package:code/features/my_order/presentation/screen/my_order_screen.dart';
import 'package:code/features/order_success/order_success_screen.dart';
import 'package:code/features/payment_method/payment_method_screen.dart';
import 'package:code/features/product/data/model/product_model.dart';
import 'package:code/features/product/presentation/screen/product_list_screen.dart';
import 'package:code/features/profile/presentation/profile_screen.dart';
import 'package:code/features/register/presentation/register_screen.dart';
import 'package:code/features/splash/splash_screen.dart';

class AppPage {
  Route<dynamic> generateRoute(RouteSettings setting) {
    switch (setting.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (context) => SplashScreen(),
        );

      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (context) => LoginScreen(),
        );

      case AppRoutes.register:
        return MaterialPageRoute(
          builder: (context) => RegisterScreen(),
        );

      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (context) => HomeScreen(),
        );

      case AppRoutes.main:
        return MaterialPageRoute(
          builder: (context) => MainScreen(),
        );

      case AppRoutes.detail:
        final productModel = setting.arguments as ProductModel;
        return MaterialPageRoute(
          builder: (context) => DetailScreen(
            productModel: productModel,
          ),
        );

      case AppRoutes.product:
        final productName = setting.arguments as String;
        return MaterialPageRoute(
          builder: (context) => ProductListScreen(
            productName: productName,
          ),
        );

      case AppRoutes.cart:
        return MaterialPageRoute(
          builder: (context) => CartScreen(),
        );

      case AppRoutes.checkout:
        return MaterialPageRoute(
          builder: (context) => CheckoutScreen(),
        );

      case AppRoutes.order_success:
        final orderId = setting.arguments as String;
        return MaterialPageRoute(
          builder: (context) => OrderSuccessScreen(
            orderId: orderId,
          ),
        );

      case AppRoutes.my_order:
        return MaterialPageRoute(
          builder: (context) => MyOrderScreen(),
        );

      case AppRoutes.help_support:
        return MaterialPageRoute(
          builder: (context) => HelpSupportScreen(),
        );

      case AppRoutes.about_us:
        return MaterialPageRoute(
          builder: (context) => AboutUsScreen(),
        );

      case AppRoutes.profile:
        return MaterialPageRoute(
          builder: (context) => ProfileScreen(),
        );

      case AppRoutes.favourite:
        return MaterialPageRoute(
          builder: (context) => FavouriteScreen(),
        );

      case AppRoutes.payment_method:
        return MaterialPageRoute(
          builder: (context) => PaymentMethodScreen(),
        );

      case AppRoutes.detail_my_order:
        final orderModel = setting.arguments as OrderModel;
        return MaterialPageRoute(
          builder: (context) => MyOrderDetailScreen(
           order: orderModel
          ),
        );
      case AppRoutes.setting:
        return MaterialPageRoute(builder: (context)=>
            SettingScreen());
      case AppRoutes.review:
        final orderItemModel=setting.arguments as OrderItemModel;
        final userId= setting.arguments as String;
        return MaterialPageRoute(builder: (context)=>ReviewScreen(product: orderItemModel,userId:userId));
      default:
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(
              child: Text('Route not found'),
            ),
          ),
        );
    }
  }
}
