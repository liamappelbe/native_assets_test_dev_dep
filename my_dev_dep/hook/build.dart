import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';
import 'package:logging/logging.dart';
import 'package:native_toolchain_c/native_toolchain_c.dart';

void main(List<String> args) async {
  await build(args, (input, output) async {
    if (input.config.buildCodeAssets) {
      final builder = CBuilder.library(
        name: 'my_dev_dep',
        assetName: 'my_dev_dep.dylib',
        sources: ['src/my_dev_dep.c'],
      );
      await builder.run(input: input, output: output);
    }
  });
}
