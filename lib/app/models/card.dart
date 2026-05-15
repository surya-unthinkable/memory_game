import 'package:json_annotation/json_annotation.dart';
import 'package:memory_game/resources/values/constants.dart';
import 'package:memory_game/utils/functions.dart';

part 'card.g.dart';


/// Basic card information interface.
abstract interface class CardView {

  /// Symbol on the face of card.
  String get symbol;

  /// Rotation of the card.
  double get zDeltaRotation;
}


/// Readonly [CardView] model for clients.
@JsonSerializable()
class CardViewModel implements CardView {

  @override
  final String symbol;

  @override
  final double zDeltaRotation;

  CardViewModel({
    required this.symbol,
    required this.zDeltaRotation,
  });

  factory CardViewModel.fromJson(Map<String, dynamic> json) {
    return _$CardViewModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$CardViewModelToJson(this);
  }
}


/// Mutable [CardModel] for server.
class CardModel implements CardView {

  @override
  final String symbol;

  @override
  final double zDeltaRotation;

  CardModel({
    required this.symbol,
    double? zDeltaRotation,
  }) : zDeltaRotation = zDeltaRotation ?? randomRotation(AppConstants.cardMaxRotation);

  @override
  bool operator ==(Object other) {
    return (
      other is CardModel
      && symbol == other.symbol
    );
  }

  @override
  int get hashCode => symbol.hashCode;

  factory CardModel.random() {
    final index = randint(AppConstants.cardSymbols.length);
    return CardModel(
      symbol: AppConstants.cardSymbols[index],
    );
  }

  @override
  String toString() {
    return "Card($symbol)";
  }
}
