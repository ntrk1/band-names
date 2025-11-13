
import 'package:band_names/providers/socket_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StatusPage extends StatelessWidget {
  const StatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    final socketProvider = Provider.of<SocketProvider>(context);
   // final callBack = socketProvider.socket.emit('emitir-mensaje', 'Visual Studio');
    return  Scaffold(
      body: Center(
        child: Text('StatusPage'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          socketProvider.emit('emitir-mensaje', {'nombre': 'statusPage'});
        },
        ),
    );
  }
}