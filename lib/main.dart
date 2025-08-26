import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'Executive Coach',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        ),
        home: MyHomePage(),
      ),
    );
  }
}

bool creatingNewGoal = false;
class MyAppState extends ChangeNotifier{
  var goals = <String>[];
  void createGoal(){
    creatingNewGoal = true;
    notifyListeners();
  }

  void submitGoal(String value){
    creatingNewGoal = false;
    goals.add(value);
    notifyListeners();
  }

  void deleteGoal(int index){
    goals.removeAt(index);
    notifyListeners();
  }
}

class MyHomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    var appState = context.watch<MyAppState>();
    var button = ElevatedButton(onPressed: () {appState.createGoal();},child: const Text("New Goal"));
    var goalBox = TextField(onSubmitted: (value) {appState.submitGoal(value);});
    var goals = appState.goals;
    dynamic entity;
    if(creatingNewGoal){
      entity = goalBox;
    }else{
      entity = button;
    }
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BigCard(value: "Current Goals"), 
            for(int i = 0; i < goals.length; i ++)
              GoalCard(goals: goals, i: i),
            entity],
        ),
      ),
    );
  }
}

class GoalCard extends StatelessWidget {
  const GoalCard({
    super.key,
    required this.goals,
    required this.i,
  });

  final List<String> goals;
  final int i;

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    final theme = Theme.of(context);
    final style = theme.textTheme.titleMedium!.copyWith(
      color: theme.colorScheme.onSecondary,
    );
    return Padding(
      padding: const EdgeInsets.all(1.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Card(
            color: theme.colorScheme.secondary,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(goals[i], style: style),
            ),
          ),
          ElevatedButton(
            onPressed: () {appState.deleteGoal(i);}, 
            child: Icon(Icons.delete),
          )
        ],
      ),
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({
    super.key,
    required this.value
  });
  final String value;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.displayMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
    );
    return Card(
      color: theme.colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Text(value, style: style),
      ),
    );
  }
}
