import 'package:memory_game/core/constants/values.dart';
import 'package:memory_game/shared/utils/functions.dart';
import '../constants/enums.dart';


class CardModel {
  final String front;
  bool isFaceUp;
  bool isMatched;
  double zDeltaRotation;

  CardModel({
    required this.front,
    this.isFaceUp = false,
    this.isMatched = false,
  }) : zDeltaRotation = randomRotation(kMaxDeltaAngle);

  @override
  bool operator ==(Object other) =>
    identical(this, other)
    || other is CardModel && runtimeType == other.runtimeType && front == other.front;

  @override
  int get hashCode => front.hashCode;

  static Set<CardModel> generate(MatchMode mode) {
    final deck = <CardModel>{};
    while (deck.length < mode.count) {
      deck.add(CardModel(front: kCardEmojis[randint(kCardEmojis.length)]));
    }
    return deck;
  }
}
