import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zybo_test/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:zybo_test/features/home/presentation/bloc/home_bloc.dart';
import 'package:zybo_test/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:zybo_test/injection/injection_container.dart' as di;

import '../../features/splash/presentation/bloc/splash_bloc.dart';

class AppBlocProviders {
  static List<BlocProvider> get allProviders => [
    BlocProvider<SplashBloc>(create: (_) => di.sl<SplashBloc>()),
    BlocProvider<AuthBloc>(create: (_) => di.sl<AuthBloc>()),
    BlocProvider<HomeBloc>(create: (_) => di.sl<HomeBloc>()),
    BlocProvider<ProfileBloc>(create: (_) => di.sl<ProfileBloc>()),
  ];
}
