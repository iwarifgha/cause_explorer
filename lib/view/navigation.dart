import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:flutter/widgets.dart' show BuildContext;
import 'package:go_router/go_router.dart';

void openCause(BuildContext context, KindredCause cause) => context.pushNamed(
  'cause_detail',
  pathParameters: {'id': cause.title},
  extra: cause,
);
