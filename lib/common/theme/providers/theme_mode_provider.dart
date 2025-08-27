// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../../../services/local/local_storage_services.dart';
//
// final themeModeProvider = StateNotifierProvider<_Notifier, ThemeMode>(
//   (ref) => _Notifier(),
// );
//
// class _Notifier extends StateNotifier<ThemeMode> {
//   _Notifier()
//       : super(
//           LocalStorageServices.darkTheme ? ThemeMode.dark : ThemeMode.light,
//         );
//
//   void toggleThemeMode() {
//     if (state == ThemeMode.light) {
//       state = ThemeMode.dark;
//       LocalStorageServices.darkTheme = true;
//     } else {
//       state = ThemeMode.light;
//       LocalStorageServices.darkTheme = false;
//     }
//   }
// }
