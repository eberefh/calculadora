import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/calculator/presentation/cubit/calculator_cubit.dart';
import 'features/calculator/presentation/cubit/history_cubit.dart';
import 'features/calculator/presentation/cubit/memory_cubit.dart';
import 'features/calculator/presentation/pages/calculator_screen.dart';
import 'features/settings/presentation/cubit/theme_cubit.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configurar orientación solo vertical
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Configurar sistema UI
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppTheme.backgroundColor,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  
  // Inicializar dependencias
  await di.initDependencies();
  
  runApp(const CalculatorApp());
}

/// Widget raíz de la aplicación calculadora
class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.sl<ThemeCubit>()..initTheme(),
        ),
        BlocProvider(
          create: (_) => di.sl<CalculatorCubit>(),
        ),
        BlocProvider(
          create: (_) => di.sl<HistoryCubit>()..initHistory(),
        ),
        BlocProvider(
          create: (_) => di.sl<MemoryCubit>()..initMemory(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeCubitState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: 'Calculadora',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeState.themeMode.toThemeMode,
            home: const CalculatorScreenWithDrawer(),
          );
        },
      ),
    );
  }
}
