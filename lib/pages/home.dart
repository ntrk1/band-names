


import 'package:band_names/models/band.dart';
import 'package:band_names/providers/socket_provider.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:provider/provider.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Band> bands = [
    // Band(id: '1', name: 'Primero', votes: 0),
    // Band(id: '2', name: 'Segundo', votes: 3),
    // Band(id: '3', name: 'Tercero', votes: 1)
  ];

  @override
  void initState() {
    final socketProvider = Provider.of<SocketProvider>(context, listen: false);
    socketProvider.socket.on('bands-sever', _handleActiveBands);
    super.initState();
  }

  _handleActiveBands(dynamic payload) {
      bands = (payload as List).map((obj) => Band.fromMap(obj)).toList();
      setState(() { });
  }

  @override
  void dispose() {
    final socketProvider = Provider.of<SocketProvider>(context);
    socketProvider.socket.off('bands-sever');
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final socketProvider = Provider.of<SocketProvider>(context);
    return Scaffold(
      appBar: AppBar(
        actions: [
          Container(
            margin: EdgeInsets.only(right: 10),
            child: (socketProvider.serverS == ServerStatus.online)
            ? Icon(Icons.check_circle_outline, color: Colors.green,)
            : Icon(Icons.check_circle_outline, color: Colors.red,)
          )
        ],
        title: Text('Band Names'),
        centerTitle: true,
        elevation: 1,
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [

        Expanded(
          child: ListView.builder(
          itemCount: bands.length,
          itemBuilder: (context, index) => _bandTile(bands[index])
          ),
        ),
        ],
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
    final socketProvider = Provider.of<SocketProvider>(context, listen: false);
    return Dismissible(
      key: Key(band.id),
      direction: DismissDirection.startToEnd,
      onDismissed: ( _ ) {
        socketProvider.socket.emit('delete-band', {'id', band.id});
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
              socketProvider.socket.emit('voto', {'id': band.id});
            },
          ),
    );
  }


  addNewBand() {
    final textController = TextEditingController();
    showDialog(
      context: context, 
      builder: ( _ ) {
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
    final socketProvider = Provider.of<SocketProvider>(context, listen: false);
    if (name.length > 1) {
    socketProvider.socket.emit('new-band', {'name': name});
    }
    Navigator.pop(context);
  }

  Widget _showGraphic() {
    Map<String, double> dataMap = {};
    for (var element in bands) {
      dataMap.putIfAbsent(element.name, () => element.votes.toDouble());
    }

    final List<Color> colorList = [
      Colors.blue,
      Colors.amber,
      Colors.pink,
      Colors.red,
      Colors.green

    ];
    return SizedBox(
      width: double.infinity,
      height: 200,
      child: PieChart(
      dataMap: dataMap,
      animationDuration: Duration(milliseconds: 800),
      chartLegendSpacing: 32,
      chartRadius: MediaQuery.of(context).size.width / 3.2,
      colorList: colorList,
      initialAngleInDegree: 0,
      chartType: ChartType.ring,
      ringStrokeWidth: 32,
      centerText: "HYBRID",
      legendOptions: LegendOptions(
        showLegendsInRow: false,
        legendPosition: LegendPosition.right,
        showLegends: true,
        legendTextStyle: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
      chartValuesOptions: ChartValuesOptions(
        showChartValueBackground: true,
        showChartValues: true,
        showChartValuesInPercentage: false,
        showChartValuesOutside: false,
        decimalPlaces: 1,
      ),
      // gradientList: ---To add gradient colors---
      // emptyColorGradient: ---Empty Color gradient---
    ));
    } 

  }
