import "dart:io";

import "package:mason_logger/mason_logger.dart";
import "package:path/path.dart" as p;

import "../utils/add_if_not_exist.dart";

void addCI(
  Logger logger,
  String workflowName,
  String workflowContent, {
  Directory? root,
}) {
  final workflowFile = File(
    p.normalize(
      p.join(root?.path ?? ".", ".github", "workflows", "$workflowName.yaml"),
    ),
  );
  return addIfNotExist(logger, workflowFile, workflowContent);
}
