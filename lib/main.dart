import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/router.dart';
import 'package:cause_explorer/view_model/auth_view_model.dart';
import 'package:go_router/go_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  final authViewModel = locator<AuthViewModel>();
  runApp(
    MyApp(authViewModel: authViewModel, router: createRouter(authViewModel)),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.authViewModel, required this.router});

  final AuthViewModel authViewModel;
  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: authViewModel,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Kindred',
        theme: kindredTheme,
        routerConfig: router,
      ),
    );
  }
}
