import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:recados_app/services/mock_api_service.dart';
import 'theme/app_theme.dart';
import 'services/api_repository.dart';
import 'services/http_api_service.dart';
import 'providers/messages_provider.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR', null);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ApiRepository>(create: (_) => HttpApiService()),
        ChangeNotifierProvider(
          create: (context) => MessagesProvider(
            Provider.of<ApiRepository>(context, listen: false),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Recados App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}

