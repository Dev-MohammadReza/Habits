import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:habits/add_habit/add_habit.dart';
import 'package:habits/home/home.dart';
import 'package:habits/repo/repository.dart';
import 'package:habits/settings/settungs.dart';
import 'package:habits/source/hivetaskdatasource.dart';
import 'package:habits/suggestions/suggestions.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';

import 'Inspiration/Inspiration.dart';
import 'models/habit.model.dart';
import 'welcomePage/welcomepage.dart';

String habitname = '';
String userProfilename = '';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(HabitAdapter());
  await Hive.openBox<Habit>('habitname');
  await Hive.openBox('settings');
  final settingsBox = Hive.box('settings');

  String? lang = settingsBox.get('language');
  bool? isDark = settingsBox.get('isDarkTheme');
  final startLocale = lang == 'fa' ? const Locale('fa') : const Locale('en');
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('fa')],
      path: 'assets/translations',
      startLocale: startLocale,
      saveLocale: false,
      child: ChangeNotifierProvider<Repository<Habit>>(
        create: (context) => Repository(
          localDataSource: HaivTaskDataSource(
            box: Hive.box<Habit>('habitname'),
          ),
        ),
        child: MyApp(isDarkTheme: isDark ?? false),
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  final bool isDarkTheme;

  const MyApp({super.key, required this.isDarkTheme});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool isDarkTheme;

  @override
  void initState() {
    super.initState();
    isDarkTheme = widget.isDarkTheme;
  }

  void changeTheme(bool dark) {
    setState(() {
      isDarkTheme = dark;
      Hive.box('settings').put('isDarkTheme', dark);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Habits App',
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      theme: ThemeData(
        brightness: Brightness.light,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      home: Hive.box('settings').get('language') == null
          ? const WelcomePage()
          : MainScreen(onThemeChanged: changeTheme),
    );
  }
}

class MainScreen extends StatefulWidget {
  final Function(bool) onThemeChanged;

  const MainScreen({super.key,   required this.onThemeChanged});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

int homeindex = 0;
int suggestionindex = 1;
int inspirationindex = 2;
int settingindex = 3;
double bottomNavigationHeight = 65;

class _MainScreenState extends State<MainScreen> {
  int SelectedTabindex = homeindex;
  final List<int> _history = [];

  GlobalKey<NavigatorState> _homekey = GlobalKey();
  GlobalKey<NavigatorState> _suggestionkey = GlobalKey();
  GlobalKey<NavigatorState> _inspirationkey = GlobalKey();
  GlobalKey<NavigatorState> _settingkey = GlobalKey();

  late final Map = {
    homeindex: _homekey,
    suggestionindex: _suggestionkey,
    inspirationindex: _inspirationkey,
    settingindex: _settingkey,
  };

  Future<bool> _onwillpop() async {
    final NavigatorState currentSelectedTabNavigatorState =
        Map[SelectedTabindex]!.currentState!;
    if (currentSelectedTabNavigatorState.canPop()) {
      currentSelectedTabNavigatorState.pop();
      return false;
    } else if (_history.isNotEmpty) {
      setState(() {
        SelectedTabindex = _history.last;
        _history.removeLast();
      });
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onwillpop,
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              bottom: bottomNavigationHeight,
              child: IndexedStack(
                index: SelectedTabindex,
                children: [
                  _Navigation(_homekey, homeindex, HomeScreen()),
                  _Navigation(
                    _suggestionkey,
                    suggestionindex,
                    SuggestionsPage(),
                  ),
                  _Navigation(
                    _inspirationkey,
                    inspirationindex,
                    InspirationScreen(),
                  ),
                  _Navigation(
                    _settingkey,
                    settingindex,
                    SettingsScreen(onThemeChanged: widget.onThemeChanged!),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: BottomNavigation(
                Selectedindex: SelectedTabindex,
                onTab: (int index) {
                  setState(() {
                    _history.remove(SelectedTabindex);
                    _history.add(SelectedTabindex);
                    SelectedTabindex = index;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _Navigation(GlobalKey key, int index, Widget child) {
    return key.currentState == null && SelectedTabindex != index
        ? Container()
        : Navigator(
            key: key,
            onGenerateRoute: (setting) => MaterialPageRoute(
              builder: (context) =>
                  Offstage(offstage: SelectedTabindex != index, child: child),
            ),
          );
  }
}
class BottomNavigation extends StatelessWidget {
  final Function(int index) onTab;
  final int Selectedindex;

  const BottomNavigation({
    super.key,
    required this.onTab,
    required this.Selectedindex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Container(
              height: bottomNavigationHeight,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  BottomNavigationItem(
                    title: "title.settings.bottom".tr(),
                    iconfilename: 'icons8-settings-50.png',
                    onTab: () {
                      onTab(settingindex);
                    },
                    isActive: Selectedindex == settingindex,
                  ),
                  BottomNavigationItem(
                    title: "title.appbar".tr(),
                    iconfilename: 'icons8-quote-50.png',
                    onTab: () {
                      onTab(inspirationindex);
                    },
                    isActive: Selectedindex == inspirationindex,
                  ),
                  Expanded(child: Column()),
                  BottomNavigationItem(
                    title: "title.suggestion.bottom".tr(),
                    iconfilename: 'icons8-light-100.png',
                    onTab: () {
                      onTab(suggestionindex);
                    },
                    isActive: Selectedindex == suggestionindex,
                  ),
                  BottomNavigationItem(
                    title: "title.home.bottom".tr(),
                    iconfilename: 'icons8-clipboard-list-48.png',
                    onTab: () {
                      onTab(homeindex);
                    },
                    isActive: Selectedindex == homeindex,
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: Container(
              height: 85,
              alignment: Alignment.topCenter,
              child: Container(
                height: 65,
                width: 65,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 3),
                  color: Colors.purple.shade900,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => AddHabitsScreen(),
                      ),
                    );
                  },
                  icon: Icon(CupertinoIcons.add, color: Colors.white, size: 35),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BottomNavigationItem extends StatelessWidget {
  final String title;
  final String iconfilename;
  final Function() onTab;
  final bool isActive;

  const BottomNavigationItem({
    super.key,
    required this.title,
    required this.iconfilename,
    required this.onTab,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTab,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icons/$iconfilename',
              width: 25,
              height: 25,
              color: isActive ? Colors.purple.shade900 : Colors.black,
            ),
            SizedBox(height: 2),
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                color: isActive ? Colors.purple.shade900 : Colors.black,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
