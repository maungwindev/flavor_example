
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main(){
  runApp(StagingApp());
}

class StagingApp extends StatefulWidget {
  const StagingApp({super.key});

  @override
  State<StagingApp> createState() => _StagingAppState();
}

class _StagingAppState extends State<StagingApp> {
  String? appName;
  String? packageName;
  String? version;
  String? buildNumber;

  @override
  void initState() {
    super.initState();
    _getAppInfo();
  }

  Future<void> _getAppInfo() async {
    final PackageInfo info = await PackageInfo.fromPlatform();
    setState(() {
      appName = info.appName;
      packageName = info.packageName;
      version = info.version;
      buildNumber = info.buildNumber;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Staging Flavor"),
          centerTitle: true,
          automaticallyImplyLeading: false,
        ),
        body:  Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("${appName ?? ''}"),
              Text("${packageName ?? ''}"),
              Text("${buildNumber ?? ''}"),
              Text("${version ?? ''}"),
            ],
          ),
        ),
      ),
    );
  }
}
