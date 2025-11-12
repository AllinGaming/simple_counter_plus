import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool dark = false;
  @override
  Widget build(BuildContext context) {
    final seed = dark ? Colors.teal : Colors.deepPurple;
    return MaterialApp(
      title: 'Simple Counter Plus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light)),
      darkTheme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark)),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: MyHomePage(
        onToggleTheme: () => setState(() => dark = !dark),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  final List<DateTime> _taps = [];

  void _incrementCounter() => setState(() {
        _counter++;
        _taps.add(DateTime.now());
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Counter Plus'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: widget.onToggleTheme,
            icon: const Icon(Icons.brightness_6_outlined),
          ),
          IconButton(
            tooltip: 'View stats',
            icon: const Icon(Icons.analytics_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => StatsScreen(total: _counter, taps: _taps)),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            const Text('You have pushed the button this many times:'),
            const SizedBox(height: 8),
            Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                child: Text('$_counter', key: ValueKey(_counter), style: Theme.of(context).textTheme.displaySmall),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.tonalIcon(
              onPressed: _counter == 0 ? null : () => setState(() => _counter = 0),
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
            ),
            const SizedBox(height: 24),
            Text('Recent taps', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Expanded(
              child: _taps.isEmpty
                  ? const Center(child: Text('No taps yet. Start tapping!'))
                  : ListView.separated(
                      itemCount: _taps.length.clamp(0, 20),
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, i) {
                        final dt = _taps.reversed.toList()[i];
                        return ListTile(
                          leading: const Icon(Icons.touch_app_outlined),
                          title: Text('Tap #${_taps.indexOf(dt) + 1}'),
                          subtitle: Text(dt.toLocal().toIso8601String()),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _incrementCounter,
        label: const Text('Add'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key, required this.total, required this.taps});
  final int total;
  final List<DateTime> taps;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Stats')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.countertops_outlined, size: 32),
                    const SizedBox(width: 12),
                    Text('Total taps', style: theme.textTheme.titleMedium),
                    const Spacer(),
                    Text('$total', style: theme.textTheme.headlineSmall),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tap timeline', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Text(taps.isEmpty ? 'No taps yet.' : '${taps.length} recorded events'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
