import 'dart:developer' as dev;


class _LogLevel {
  static const debug = 0;
  static const info = 10;
  static const warn = 30;
  static const error = 40;
  static const fatal = 50;
}

class AppLogger {
  static void debug(
    String message, [
    String name = "",
  ]) {
    dev.log(message, name: name, level: _LogLevel.debug);
  }

  static void info(
    String message, [
    String name = "",
  ]) {
    dev.log(message, name: name, level: _LogLevel.info);
  }

  static void warn(
    String message, [
    String name = "",
  ]) {
    dev.log(message, name: name, level: _LogLevel.warn);
  }

  static void error(
    String message, [
    String name = "",
    Object? error,
    StackTrace? stackTrace,
  ]) {
    dev.log(message, name: name, level: _LogLevel.error, error: error, stackTrace: stackTrace);
  }

  static void fatal(
    String message, [
    String name = "",
    Object? error,
    StackTrace? stackTrace,
  ]) {
    dev.log(message, name: name, level: _LogLevel.fatal, error: error, stackTrace: stackTrace);
  }
}