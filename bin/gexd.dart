#!/usr/bin/env dart

import 'dart:io';
import 'package:gexd/gexd.dart';
import 'package:mason_logger/mason_logger.dart';

Future<void> main(List<String> arguments) async {
  final runner = GexdCommandRunner();

  // Handle Ctrl+C gracefully
  ProcessSignal.sigint.watch().listen((_) async {
    try {
      // Use print instead of stdout.writeln to avoid StreamSink issues
      print('\n🛑 Operation cancelled by user.');
      await flushThenExit(ExitCode.software.code);
    } catch (_) {
      // Ignore errors during shutdown
      exit(ExitCode.software.code);
    }
  });

  try {
    final code = await runner.run(arguments);
    await flushThenExit(code);
  } catch (e, st) {
    stderr.writeln('❌ Unhandled exception: $e');
    stderr.writeln(st);
    await flushThenExit(ExitCode.software.code);
  }
}

Future<void> flushThenExit(int status) async {
  await stdout.flush();
  await stderr.flush();
  exit(status);
}
