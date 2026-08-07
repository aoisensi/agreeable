import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class App extends HookWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final toggle = useState(true);
    final night = useState(false);

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(toggle.value ? 'アグリちゃん' : 'オグリちゃん'),
          actions: [
            PopupMenuButton(
              itemBuilder: (context) => [
                CheckedPopupMenuItem(
                  onTap: () {
                    night.value = !night.value;
                  },
                  checked: night.value,
                  child: const Text('よる'),
                ),
              ],
              child: Icon(Icons.more_vert),
            ),
          ],
          backgroundColor: Theme.of(context).primaryColor,
        ),
        body: ListView(
          children: [
            SwitchListTile(
              value: toggle.value,
              onChanged: (value) {
                toggle.value = value;
              },
              title: Text('これはトグルちゃん'),
            ),
            Image.asset(
              toggle.value ? 'assets/a.webp' : 'assets/o.png',
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
      themeMode: night.value ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
    );
  }
}
