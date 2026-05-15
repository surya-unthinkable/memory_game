import 'dart:math' as math;


abstract class CodeGenStrategy {
  String generate();
}

class SequenceCodeGenStrategy implements CodeGenStrategy {
  int _seq;
  final int _step;

  SequenceCodeGenStrategy({
    int start = 0,
    int step = 1
  }): _step = step, _seq = start;

  @override
  String generate() {
    final code = _seq;
    _seq += _step;
    return code.toString();
  }
}

class RandomSeqCodeGenStrategy implements CodeGenStrategy {
  static const defaultCharset = 'QWERTYUIOPASDFGHJKLZXCVBNM1234567890';

  late math.Random _random;
  late List<String> _charset;
  late int length;

  RandomSeqCodeGenStrategy({
    this.length = 5,
    List<String>? charset,
    math.Random? random,
    int? seed,
  }) {
    _charset = charset ?? RandomSeqCodeGenStrategy.defaultCharset.split('');
    _random = random ?? math.Random(seed);
    assert(length <= _charset.length);
  }

  @override
  String generate() {
    return List.generate(length, (_) => _random.nextInt(_charset.length)).join('');
  }
}

class CodeGen implements CodeGenStrategy {
  final CodeGenStrategy strategy;

  const CodeGen(this.strategy);

  factory CodeGen.auto() {
    return CodeGen(RandomSeqCodeGenStrategy());
  }

  @override
  String generate() => strategy.generate();
}