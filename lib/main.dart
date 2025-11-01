import 'package:flutter/cupertino.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true, // active la prévisualisation iPhone
      builder: (context) => const MyIOSApp(),
    ),
  );
}

class MyIOSApp extends StatelessWidget {
  const MyIOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'App iPhone Style',
      home: const CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text('Interface iPhone'),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  CupertinoIcons.heart_fill,
                  color: CupertinoColors.systemRed,
                  size: 60,
                ),
                SizedBox(height: 20),
                Text(
                  'Salut depuis un style iOS 👋',
                  style: TextStyle(
                    fontSize: 22,
                    color: CupertinoColors.black,
                  ),
                ),
                SizedBox(height: 20),
                CupertinoButton(
                  color: CupertinoColors.activeBlue,
                  child: Text('Appuie ici'),
                  onPressed: null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
