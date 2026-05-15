// ignore_for_file: avoid_print

import 'dart:developer' as dev;

import 'package:flutter/foundation.dart' show kDebugMode, debugPrint, debugPrintStack;


class _LogLevel {
  static const debug = 0;
  static const info = 10;
  static const warn = 30;
  static const error = 40;
  static const fatal = 50;
}

abstract class TermColor {
  static const red = '\x1B[31m';
  static const green = '\x1B[32m';
  static const yellow = '\x1B[33m';
  static const blue = '\x1B[34m';
  static const magenta = '\x1B[35m';
  static const white = '\x1B[0m';
}

class AppLogger {

  AppLogger._();
  static AppLogger instance = AppLogger._();

  static List<String>? showTags;

  static void d(
    String message, [
    dynamic tag,
  ]) => log(message, tag, _LogLevel.debug);

  static void i(
    String message, [
    dynamic tag,
  ]) => log(message, tag, _LogLevel.info);

  static void w(
    String message, [
    dynamic tag,
  ]) => log(message, tag, _LogLevel.warn);

  static void e(
    String message, [
    dynamic tag,
    Object? error,
    StackTrace? stackTrace,
  ]) => log(message, tag, _LogLevel.error, error, stackTrace);

  static void f(
    String message, [
    dynamic tag,
    Object? error,
    StackTrace? stackTrace,
  ]) => log(message, tag, _LogLevel.fatal, error, stackTrace);

  static void log(
    String message, [
    dynamic tag,
    int level = 0,
    Object? error,
    StackTrace? stackTrace,
  ]) {
    if (AppLogger.showTags?.contains(tag) == false) return;

    if (kDebugMode) {
      _print(_format(message, tag, level), error, stackTrace);
    } else {
      _log(message, tag, level, error, stackTrace);
    }
  }

  static void _log(
    String message,
    dynamic tag, [
    int level = 0,
    Object? error,
    StackTrace? stackTrace,
  ]) {
    dev.log(message, name: tag == null ? '' : tag.toString(), level: level, error: error, stackTrace: stackTrace);
  }

  static void _print(
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    print(message);
    if (error != null) debugPrint(error.toString());
    if (stackTrace != null) debugPrintStack(stackTrace: stackTrace);
  }

  static String _format(
    String message,
    dynamic tag, [
    int level = 0,
  ]) {
    final name = _levelName(level);
    return [
      _color(level),
      if (tag != null && name != null) '[$name]',
      if (tag != null) '($tag): ',
      message,
      TermColor.white,
    ].join('');
  }

  static String _color(int level) {
    if (level < 0) return TermColor.white;
    if (level <= 10) return TermColor.magenta;
    if (level <= 20) return TermColor.blue;
    if (level <= 30) return TermColor.yellow;
    return TermColor.red;
  }

  static String? _levelName(int level) => (switch (level) {
    _LogLevel.debug => 'DEBUG',
    _LogLevel.info => 'INFO',
    _LogLevel.warn => 'WARN',
    _LogLevel.error => 'ERROR',
    _LogLevel.fatal => 'FATAL',
    _ => null,
  });
}