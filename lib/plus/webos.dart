import 'dart:ffi';
import 'dart:io';

import 'package:isar_community/isar.dart';
import 'package:path/path.dart' as p;

/// AnymeX+: the app running on an LG TV (webOS), built with LG's
/// flutter-webOS SDK (TV app phase 2, Flutter check).
///
/// On the TV the app looks like Linux to Dart, but desktop parts (window
/// manager, protocol handlers) aren't there, and the native libraries the
/// app needs (Isar's database core, rhttp) are built for the TV by CI and
/// sit in the app's lib folder.
class PlusWebos {
  PlusWebos._();

  static const _built = bool.fromEnvironment('ANYMEX_WEBOS');

  /// Built for Samsung TVs (Tizen) with flutter-tizen.
  static const isTizen = bool.fromEnvironment('ANYMEX_TIZEN');

  static final bool isTv = _built ||
      isTizen ||
      (Platform.isLinux && (Directory('/usr/palm').existsSync() || Directory('/media/developer').existsSync()));

  /// LG (webOS) only: the runner channel, Homebrew, LG pairing.
  static final bool isWebos = isTv && !isTizen;

  /// A library that ships in the app's lib folder.
  static String lib(String name) =>
      isTizen ? p.join(_tizenLibDir ?? '', name) : p.join(p.dirname(Platform.resolvedExecutable), 'lib', name);

  /// On Samsung the app is a .NET app (the executable is the TV's dotnet
  /// launcher), so the lib folder is found where the Flutter engine was
  /// loaded from.
  static final String? _tizenLibDir = () {
    try {
      for (final line in File('/proc/self/maps').readAsLinesSync()) {
        final i = line.indexOf('/');
        if (i < 0) continue;
        final path = line.substring(i).trim();
        if (path.endsWith('/libflutter_engine.so') || path.endsWith('/libapp.so')) return p.dirname(path);
      }
    } catch (_) {}
    return null;
  }();

  /// Points Isar at its core library (before the database opens).
  static Future<void> initNative() async {
    if (!isTv) return;
    await Isar.initializeIsarCore(libraries: {Abi.current(): lib('libisar.so')});
  }
}
