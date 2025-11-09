

import 'dart:io';

import 'package:band_names/models/band.dart';
import 'package:flutter/material.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Band> bands = [
    Band(id: '1', name: 'Primero', votes: 0),
    Band(id: '2', name: 'Segundo', votes: 3),
    Band(id: '3', name: 'Tercero', votes: 1)
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Band Names'),
        centerTitle: true,
        elevation: 1,
        backgroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: bands.length,
        itemBuilder: (context, index) => _bandTile(bands[index])
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            addNewBand();
          },
          elevation: 1,
          child: Icon(Icons.add),
          ),
   );
  }

  Widget _bandTile(Band band) {
    return Dismissible(
      key: Key(band.id),
      direction: DismissDirection.startToEnd,
      onDismissed: (direction) {
        
      },
      background: Container(
        alignment: Alignment.topLeft,
        color: Colors.red,
          child: TextButton.icon(
            onPressed: null, 
            label: Text('Eliminar', style: TextStyle(fontSize: 20, color: Colors.black),
            textAlign: TextAlign.left,),
            icon: Icon(Icons.delete_forever_outlined, color: Colors.black),
            iconAlignment: IconAlignment.start,

            )
          ),
      child: ListTile(
            leading: CircleAvatar(
              child: Text(band.name.substring(0,2)),
            ),
            title: Text(band.name),
            trailing: Text('${band.votes}', style: TextStyle(fontSize: 20),),
            onTap: () {
              
            },
          ),
    );
  }


  addNewBand() {
    final textController = TextEditingController();
    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          title: Text('New band name:'),
          content: TextField(
            controller: textController,
          ),
          actions: [
            MaterialButton(
              elevation: 5,
              child: Text('añadir'),
              onPressed: () => addBandToList(textController.text)),
              MaterialButton(
              elevation: 5,
              child: Text('Cancelar'),
              onPressed: () => Navigator.pop(context))
          ],
        );
      },
      
      );
  }

  void addBandToList(String name) {
    if (name.length > 1) {
      bands.add(Band(
        id: DateTime.now().toString(), name: name, votes: 0
        ));
        setState(() {
          
        });
    }
    Navigator.pop(context);
  }
}