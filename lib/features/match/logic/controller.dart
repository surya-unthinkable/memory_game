import 'package:flutter/material.dart';

import '../models/models.dart';
import '../constants/enums.dart';


class MatchController extends ChangeNotifier {
  late final List<CardModel> _cards;
  late final PlayerModel p1;
  late final PlayerModel p2;
  final MatchMode mode;

  late bool gameover;
  List<int> visible = [];
  bool isP1 = true;


  MatchController({
    required Set<CardModel> cards,
    required this.mode,
  }) {
    _cards = [
      for (final c in cards) CardModel(front: c.front),
      for (final c in cards) CardModel(front: c.front),
    ];
    _cards.shuffle();
    gameover = cards.isEmpty;
    p1 = PlayerModel(score: 0);
    p2 = PlayerModel(score: 0);
  }

  List<CardModel> get cards => _cards;

  PlayerType? get winner =>
    gameover
      ? p1.score > p2.score
        ? PlayerType.blue
        : p1.score < p2.score
          ? PlayerType.red
          : null
      : null;

  void show(int index) {
    if (
      index >= _cards.length
      || visible.length >= 2
      || visible.firstOrNull == index
      || gameover
    ) {
      return;
    }

    _cards[index].isFaceUp = true;
    visible.add(index);
    notifyListeners();

    if (visible.length == 2) {
      Future.delayed(const Duration(milliseconds: 1500), () {
        _checkMatching();
        _hideAll();
      });
    }
  }

  void _hideAll() {
    for (final card in _cards) {
      card.isFaceUp = false;
    }
    notifyListeners();
  }

  void _checkMatching() {
    if (visible.length == 2 && cards[visible[0]] == cards[visible[1]]) {
      _cards[visible[0]].isMatched = true;
      _cards[visible[1]].isMatched = true;

      (isP1 ? p1 : p2).score++;
    } else {
      isP1 = !isP1;
    }
    visible.clear();
    Future.delayed(const Duration(milliseconds: 500), () {
      _checkFinished();
    });
  }

  void _checkFinished() {
    if (cards.where((c) => !c.isMatched).isEmpty) {
      gameover = true;
      notifyListeners();
    }
  }
}
