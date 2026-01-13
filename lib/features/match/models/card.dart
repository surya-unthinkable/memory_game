import 'package:memory_game/shared/utils/functions.dart';
import 'package:memory_game/core/constants/values.dart';
import '../constants/enums.dart';


class CardModel {
  final String front;
  bool isMatched;
  double zDeltaRotation;

  CardModel({
    required this.front,
    this.isMatched = false,
    double? zDeltaRotation,
  }) : zDeltaRotation = zDeltaRotation ?? randomRotation(kMaxDeltaAngle);

  @override
  bool operator ==(Object other) =>
    identical(this, other)
    || other is CardModel && runtimeType == other.runtimeType && front == other.front;

  @override
  int get hashCode => front.hashCode;

  CardModel copyWith({
    bool? isMatched,
  }) {
    return CardModel(
      front: front,
      isMatched: isMatched ?? this.isMatched,
      zDeltaRotation: zDeltaRotation,
    );
  }

  static Set<CardModel> generate(MatchMode mode) {
    final deck = <CardModel>{};
    while (deck.length < mode.count) {
      deck.add(CardModel(front: kCardEmojis[randint(kCardEmojis.length)]));
    }
    return deck;
  }
}
