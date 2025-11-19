import 'package:ecommerce_app/views/detail/product-detail.dart';
import 'package:ecommerce_app/views/home/homepage.dart';
import 'package:ecommerce_app/views/login-page/login-page.dart';
import 'package:ecommerce_app/views/main-page/main-page.dart';
import 'package:ecommerce_app/views/splash/splash-page.dart';
import 'package:ecommerce_app/views/profile-page/profile-page.dart';

var routes = {
  SplashPage.routeName: (context) => SplashPage(),
  HomePage.routeName: (context) => HomePage(),
  MainPage.routeName: (context) => MainPage(),
  ProfilePage.routeName: (context) => ProfilePage(),
  ProductDetail.routeName: (context) => ProductDetail(),
  LoginPage.routeName: (context) => LoginPage(),
};
