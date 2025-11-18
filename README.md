To repro the bug:

```shell
cd my_package
dart pub get
dart test  # Passes
dart run test/my_package_test.dart  # Fails
dart run test  # Also fails
```

The error looks like this:

```
Invalid argument(s): Couldn't resolve native function 'foo' in 'package:my_dev_dep/my_dev_dep.dylib' :
No asset with id 'package:my_dev_dep/my_dev_dep.dylib' found. Available native assets: .
Attempted to fallback to process lookup. <path>/flutter/bin/cache/dart-sdk/bin/dart: undefined symbol: foo.
```

The bug goes away if `my_package`'s dependency on `my_dev_dep` is switched from
`dev_dependencies` to `dependencies`.
