import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/ui/screens/detail.dart' show CauseDetailsScreen;
import 'package:flutter/material.dart' show Navigator;
import 'package:flutter/widgets.dart' show BuildContext;
import 'package:material_ui/material_ui.dart' show MaterialPageRoute;

void openCause(BuildContext context, KindredCause cause) => Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => CauseDetailsScreen(cause: cause)),
);