import 'package:flutter/material.dart';
import 'package:flutter_xray_lab/screens/mission_02/mission_02_build_context.dart';
import 'package:flutter_xray_lab/screens/mission_02/mission_02_build_context_1.dart';
import 'package:flutter_xray_lab/screens/mission_02/mission_02_build_context_2.dart';
import 'package:flutter_xray_lab/screens/mission_02/mission_02_element_tree.dart';
import 'package:flutter_xray_lab/screens/mission_03/mission_03_d1_e1.dart';
import 'package:flutter_xray_lab/screens/mission_03/mission_03_d1_e2.dart';
import 'package:flutter_xray_lab/screens/mission_03/mission_03_d1_e3.dart';
import 'package:flutter_xray_lab/screens/mission_03/mission_03_d1_render_object.dart';
import 'package:flutter_xray_lab/screens/mission_03/mission_03_d2_e1.dart';
import 'package:flutter_xray_lab/screens/mission_03/mission_03_d2_e2.dart';
import 'package:flutter_xray_lab/screens/mission_03/mission_03_d2_e3.dart';
import 'package:flutter_xray_lab/screens/mission_03/mission_03_d2_e4.dart';
import 'package:flutter_xray_lab/screens/mission_03/mission_03_d2_e5.dart';
import 'package:flutter_xray_lab/screens/mission_1/missing_01_setstate.dart';


void main() {
  runApp(const FlutterXrayLab());
}

class FlutterXrayLab extends StatelessWidget {
  const FlutterXrayLab({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter X-Ray Lab',
      home: const Mission3Day2Experiment5(),
    );
  }
}
