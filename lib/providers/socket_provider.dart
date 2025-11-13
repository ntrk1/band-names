


import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

enum ServerStatus {online, offLine, connecting}
class SocketProvider with ChangeNotifier {
  ServerStatus _serverStatus = ServerStatus.connecting;
  ServerStatus get serverS => _serverStatus;

  
   IO.Socket _socket = IO.io('http://192.168.18.3:3000', {
       'transports': ['websocket'],
       'autoConnect': true
     });

  IO.Socket get socket => _socket;
  Function get emit => _socket.emit;


  SocketProvider() {
    _initConfig();
  }

  void _initConfig() {
      _socket = IO.io('http://192.168.18.3:3000', {
      'transports': ['websocket'],
      'autoConnect': true
    });

    _socket.on('connect', (_) {
      _serverStatus = ServerStatus.online;
      print('conectado en VS');
      notifyListeners();
    });

    _socket.on('disconnect', (_) {
      _serverStatus = ServerStatus.offLine;
      print('desconectado en VS');
      notifyListeners();

    });


    _socket.on('nuevo-mensaje', (payload) {
      print('Escuchando nuevo mensaje: $payload');
    });
    
  }
}