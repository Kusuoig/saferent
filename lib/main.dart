import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializando Supabase con tus claves
  // url: https://tojyrkpkdwjmolilxckf.supabase.co
  // key: sb_publishable_HL90wkMaHdL1Fsh_QrZxcw_7RexJUNX
  await Supabase.initialize(
    url: 'https://tojyrkpkdwjmolilxckf.supabase.co',
    anonKey: 'sb_publishable_HL90wkMaHdL1Fsh_QrZxcw_7RexJUNX',
  );

  // keystripe: pk_test_51TUV2pJZQmRViHcvWN2TWsLJVE4E6OyAyXlTimAfqzvN58OxAEPkhqXYzs5GJi8rUEiJvanI805Whwlk3LsnueCS00NtCaVkTg

  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'SafeRent',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}
