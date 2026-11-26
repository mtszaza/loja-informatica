import 'package:flutter/material.dart';
import 'cadastro_equipamento_page.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class LojaPage extends StatefulWidget {
  const LojaPage({super.key});

  @override
  State<LojaPage> createState() {
    return _LojaPageState();
  }

}

class _LojaPageState extends State<LojaPage> {

  final List<Map<String,String>> equipamentos = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Loja de Informática"),
      ),
      body: equipamentos.isEmpty
          ? const Center(child: Text('Nenhum registro'))
          : ListView.builder(
              itemCount: equipamentos.length,
              itemBuilder: (context, index) {
                return ListTile(

                  onTap: () async {
                    final equipamentoEditado = await Navigator.push<Map<String,String>>(
                      navigatorKey.currentContext!,
                      MaterialPageRoute(
                        builder: (context) => CadastroEquipamentoPage(equipamento: equipamentos[index]),
                      ),
                    );
                    if(equipamentoEditado != null && mounted){
                      setState(() {
                        equipamentos[index] = equipamentoEditado;
                      });
                    }
                  },

                  leading: const Icon(Icons.computer),
                  title: Text(equipamentos[index]['equipamento']!),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(equipamentos[index]['marca']!),
                      Text(equipamentos[index]['modelo']!),
                    ],
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Excluir Equipamento'),
                          content: Text('Deseja excluir o equipamento ${equipamentos[index]['equipamento']!}?'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text('Cancelar'),
                            ),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  equipamentos.removeAt(index);
                                });
                                Navigator.pop(context);
                              },
                              child: Text('Excluir'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final novoEquipamento = await Navigator.push<Map<String,String>>(
            navigatorKey.currentContext!,
            MaterialPageRoute(
              builder: (context) => CadastroEquipamentoPage(),
            ),
          );
          if(novoEquipamento != null && mounted){
            setState(() {
              equipamentos.add(novoEquipamento);
            });
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

void main(){
  runApp(MaterialApp(
    navigatorKey: navigatorKey,
    debugShowCheckedModeBanner: false,
    home: const LojaPage(),
  ));
}