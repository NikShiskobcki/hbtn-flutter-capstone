import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main(){
  runApp(MyApp());
}


class MyApp extends StatefulWidget{
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>{
  bool isDarkMode = false;

  void toggleTheme(bool val){
    setState(() {
      isDarkMode = val;
    });
  }

  @override
  Widget build(BuildContext context){
    ThemeData theme;
    if (isDarkMode){
      theme = ThemeData.dark();
    }else{
      theme = ThemeData.light();
    }
    return MaterialApp(
      title:'Contact directory',
      theme: theme,
      home: HomeScreen(
        isDarkMode: isDarkMode,
        onThemeChanged: toggleTheme,
      ),
    );
  }
}