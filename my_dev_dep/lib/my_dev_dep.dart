import 'dart:ffi';

@Native<Int Function()>(assetId: 'package:my_dev_dep/my_dev_dep.dylib')
external int foo();
