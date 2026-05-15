import 'dart:io';
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/app/models/player.dart';
import 'package:memory_game/app/repository/client/remote_client.dart';
import 'package:memory_game/app/server/events.dart';
import 'package:memory_game/resources/values/constants.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/app/messaging/message.dart';
import 'package:memory_game/app/messaging/types/index.dart';
import 'package:memory_game/services/logging.dart';

part 'state.dart';
part 'events.dart';


/// [LobbyBloc] manages the pvp lobby.
class LobbyBloc extends Bloc<LobbyEvent, LobbyState> {
  final AbstractRemoteClientRepo _client;

  LobbyBloc({
    required AbstractRemoteClientRepo client,
    required LobbyMode lobbyMode,
    MatchMode? matchMode,
  })
    : _client = client,
      super(LobbyLoadingState(
        lobbyMode: lobbyMode,
      ))
  {
    on<OnCreateLobbyEvent>(_createLobby);
    on<OnLeaveLobbyEvent>(_leaveLobby);
    on<OnSearchLobbiesEvent>(_searchLobbies);
    on<OnLobbyFoundEvent>(_lobbyFound);
    on<OnJoinLobbyEvent>(_joinLobby);
    on<OnJoinLobbyReplyEvent>(_joinLobbyReply);
    on<OnReceiveServerEvent>(_receiveServerEvent);
    on<OnReceiveMessageEvent>(_receiveMessage);

    (() async {
      await _client.init();
      _client.addEventCallback((e) => add(OnReceiveMessageEvent(e)));
      switch (lobbyMode) {
        case LobbyMode.create:
          add(OnCreateLobbyEvent(matchMode ?? MatchMode.normal));
          break;
        case LobbyMode.join:
          add(OnSearchLobbiesEvent());
          break;
      }
    })();
  }

  String get _tag => runtimeType.toString();

  FutureOr<void> _createLobby(OnCreateLobbyEvent event, Emitter<LobbyState> emit) async {
    if (!_client.isHost) {
      AppLogger.w('Received OnCreateLobbyEvent for Host Client', _tag);
      return;
    }

    final info = await _client.createLobby(event.mode, event.host);
    if (info == null) {
      emit(LobbyLoadingFailedState(lobbyMode: state.lobbyMode));
      return;
    }

    emit(LobbyJoinedState(
      lobbyMode: state.lobbyMode,
      lobbyView: info,
    ));
  }

  FutureOr<void> _leaveLobby(OnLeaveLobbyEvent event, Emitter<LobbyState> emit) async {
    emit(LobbyExitState(
      lobbyMode: state.lobbyMode,
      reason: event.reason,
    ));
  }

  FutureOr<void> _searchLobbies(OnSearchLobbiesEvent event, Emitter<LobbyState> emit) async {
    _client.discoverLobbies();
    emit(LobbiesSearchState(
      lobbyMode: state.lobbyMode,
      lobbies: const {},
    ));
  }

  FutureOr<void> _lobbyFound(OnLobbyFoundEvent event, Emitter<LobbyState> emit) async {
    if (state is! LobbiesSearchState) return;

    emit(LobbiesSearchState(
      lobbyMode: state.lobbyMode,
      lobbies: {
        ...(state as LobbiesSearchState).lobbies,
        event.info.name: event.info,
      },
    ));
  }

  FutureOr<void> _joinLobby(OnJoinLobbyEvent event, Emitter<LobbyState> emit) async {
    _client.joinLobby(InternetAddress(event.info.address), event.info.port);
    emit(LobbiesSearchState(
      lobbyMode: state.lobbyMode,
      lobbies: {
        if (state is LobbiesSearchState) ...(state as LobbiesSearchState).lobbies,
        event.info.name: event.info,
      },
      joining: true,
    ));
    await Future.delayed(Duration(seconds: AppConstants.maxResponseDelaySecs));
    if (state is LobbiesSearchState) {
      final lobbies = {...(state as LobbiesSearchState).lobbies};
      lobbies.removeWhere((name, _) => name == event.info.name);
      emit(LobbiesSearchState(
        lobbyMode: state.lobbyMode,
        lobbies: lobbies,
      ));
    }
  }

  FutureOr<void> _joinLobbyReply(OnJoinLobbyReplyEvent event, Emitter<LobbyState> emit) async {
    if (event.info.canJoin) {
      // final lobbyView = await _client.introduce(
      //   InternetAddress(event.info.address),
      //   event.info.port,
      // );
      // emit(LobbyJoinedState(
      //   lobbyMode: state.lobbyMode,
      //   lobbyView: lobbyView, // TODO
      // ));
      return;
    }

    if (state is LobbiesSearchState) {
      final lobbies = {...(state as LobbiesSearchState).lobbies};
      lobbies.removeWhere((name, _) => name == event.info.name);
      emit(LobbiesSearchState(
        lobbyMode: state.lobbyMode,
        lobbies: lobbies,
      ));
    } else {
      emit(LobbiesSearchState(
        lobbyMode: state.lobbyMode,
      ));
    }
  }

  FutureOr<void> _receiveMessage(OnReceiveMessageEvent event, Emitter<LobbyState> emit) {
    if (_client.isHost) {
      AppLogger.w('Received NetworkMessgae for Host Client', _tag);
      return null;
    }

    final newEvent = (switch (event.message.message) {
      ExitLobbyMessage e => OnLeaveLobbyEvent(reason: e.reason),
      LobbyInfoMessage e => OnLobbyFoundEvent(info: e as LobbyInfo),
      JoinLobbyAckMessage e => OnJoinLobbyReplyEvent(info: e as LobbyInfo),
      _ => null,
    });
    if (newEvent != null) add(newEvent);
  }

  FutureOr<void> _receiveServerEvent(OnReceiveServerEvent event, Emitter<LobbyState> emit) {
    if (!_client.isHost) {
      AppLogger.w('Received ServerEvent for Peer Client', _tag);
      return null;
    }

    final newEvent = (switch (event.event) {
      // TODO: player joined
      // TODO: player left
      _ => null,
    });
    if (newEvent != null) add(newEvent);
  }
}
