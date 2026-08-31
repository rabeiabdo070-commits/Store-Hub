import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:store_hub/home/presentation/home_screen.dart';

// Core
import 'core/network/api_client.dart';
import 'core/database/database_helper.dart';
import 'core/utils/themes.dart';

// Auth
import 'auth/cubit/auth_cubit.dart';
import 'auth/data/repo/auth_repo.dart';
import 'auth/presentation/login_screen.dart';

// Products
import 'home/cubit/products_cubit.dart';
import 'home/data/repo/products_repo.dart';

// Cart
import 'cart/cubit/cart_cubit.dart';
import 'cart/data/repo/cart_repo_db.dart';

// Wishlist
import 'wishlist/cubit/wishlist_cubit.dart';
import 'wishlist/data/repo/wishlist_repo.dart';

// Orders & Profile
import 'orders_profile/cubit/orders_cubit.dart';
import 'orders_profile/cubit/profile_cubit.dart';
import 'orders_profile/data/repo/orders_repo_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();

  // Initialize SQLite database
  await DatabaseHelper.instance.database;

  runApp(const StoreHubApp());
}

class StoreHubApp extends StatelessWidget {
  const StoreHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Create API client
    final apiClient = ApiClient();
    final user = FirebaseAuth.instance.currentUser;
    // Create repositories
    final productsRepo = ProductsRepo(apiClient);

    final cartRepo = CartRepoDb();

    final wishlistRepo = WishlistRepoDb();

    final ordersRepo = OrdersRepoFirestore();

    final authRepo = AuthRepo();

    return MultiBlocProvider(
      providers: [
        // Authentication
        BlocProvider<AuthCubit>(create: (context) => AuthCubit(authRepo)),

        // Products
        BlocProvider<ProductsCubit>(
          create: (context) => ProductsCubit(productsRepo)..getproducts(),
        ),

        // Cart
        BlocProvider<CartCubit>(
          create: (context) => CartCubit(cartRepo)..getCartItems(),
        ),

        // Wishlist
        BlocProvider<WishlistCubit>(
          create: (context) => WishlistCubit(wishlistRepo)..getWishlistItems(),
        ),

        // Orders
        BlocProvider<OrdersCubit>(
          create: (context) =>
              OrdersCubit(ordersRepo: ordersRepo, cartRepo: cartRepo),
        ),

        // Profile
        BlocProvider<ProfileCubit>(
          create: (context) => ProfileCubit()..fetchUserProfile(),
        ),
      ],

      child: MaterialApp(
        title: 'StoreHub E-Commerce',
        debugShowCheckedModeBanner: false,

        theme: AppThemes.lightTheme,
       
        home:user != null? const HomeScreen():LoginScreen(),
      ),
    );
  }
}
