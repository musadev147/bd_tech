import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../common_wigdets/custom_theme.dart';

var providers = <SingleChildWidget>[
  ChangeNotifierProvider(create: (_) => CustomThemeProvider()),
];
