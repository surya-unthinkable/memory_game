import 'dart:async';

/// [BiChannelStream] is a duplex stream.
class BiChannelStream<In, Out> {
  final StreamController<In> _incoming;
  final StreamController<Out> _outgoing;

  BiChannelStream({
    StreamController<In>? incoming,
    StreamController<Out>? outgoing,
  })  : _incoming = incoming ?? StreamController<In>(),
        _outgoing = outgoing ?? StreamController<Out>();

  BiChannelStream.broadcast({
    StreamController<In>? incoming,
    StreamController<Out>? outgoing,
  })  : _incoming = incoming ?? StreamController<In>.broadcast(),
        _outgoing = outgoing ?? StreamController<Out>.broadcast();

  BiChannelStream<In2, Out> transformIncoming<In2>(
    StreamTransformer<In, In2> transformer,
  ) {
    final incomingController = StreamController<In2>.broadcast();
    _incoming.stream.transform(transformer).listen(incomingController.add);

    return BiChannelStream<In2, Out>(
      incoming: incomingController,
      outgoing: _outgoing,
    );
  }

  BiChannelStream<In, Out2> transformOutgoing<Out2>(
    StreamTransformer<Out2, Out> transformer,
  ) {
    final outgoingController = StreamController<Out2>.broadcast();
    outgoingController.stream.transform(transformer).listen(_outgoing.add);

    return BiChannelStream<In, Out2>(
      incoming: _incoming,
      outgoing: outgoingController,
    );
  }

  void addIncoming(In event) {
    if (!_incoming.isClosed) {
      _incoming.add(event);
    }
  }

  void addOutgoing(Out event) {
    if (!_outgoing.isClosed) {
      _outgoing.add(event);
    }
  }

  Stream<In> get incoming => _incoming.stream;
  Sink<Out> get outgoing => _outgoing.sink;

  Stream<Out> get outgoingStream => _outgoing.stream;
  Sink<In> get incomingSink => _incoming.sink;

  Future<void> done() async {
    await _incoming.done;
    await _outgoing.done;
  }

  /// Closes the stream objects.
  void close() {
    _incoming.close();
    _outgoing.close();
  }
}
