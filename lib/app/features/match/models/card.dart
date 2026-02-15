import 'package:memory_game/resources/values/constants.dart';
import 'package:memory_game/utils/functions.dart';


/// [GameCard] stores the state of card
class GameCard {
  final String symbol;
  bool isMatched;
  double zDeltaRotation;

  GameCard({
    required this.symbol,
    this.isMatched = false,
    double? zDeltaRotation,
  }) : zDeltaRotation = zDeltaRotation ?? randomRotation(AppConstants.cardMaxRotation);

  @override
  bool operator ==(Object other) {
    return (
      other is GameCard
      && symbol == other.symbol
    );
  }

  @override
  int get hashCode => symbol.hashCode;

  GameCard copyWith({
    bool? isMatched,
  }) {
    assert(!this.isMatched);
    return GameCard(
      symbol: symbol,
      isMatched: isMatched ?? this.isMatched,
      zDeltaRotation: zDeltaRotation,
    );
  }

  factory GameCard.random() {
    final index = randint(AppConstants.cardSymbols.length);
    return GameCard(
      symbol: AppConstants.cardSymbols[index],
    );
  }

  @override
  String toString() {
    return symbol;
  }
}
