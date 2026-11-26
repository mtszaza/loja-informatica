import 'package:flutter/material.dart';

class CadastroEquipamentoPage extends StatefulWidget {
  final Map<String,String>? equipamento;
  const CadastroEquipamentoPage({super.key, this.equipamento});

  @override
  State<CadastroEquipamentoPage> createState() {
    return _CadastroEquipamentoPageState();
  }

}

class _CadastroEquipamentoPageState
    extends State<CadastroEquipamentoPage> {

  final equipamentoController = TextEditingController();
  final marcaController = TextEditingController();
  final modeloController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if(widget.equipamento != null){
      equipamentoController.text = widget.equipamento!['equipamento'] ?? '';
      marcaController.text = widget.equipamento!['marca'] ?? '';
      modeloController.text = widget.equipamento!['modelo'] ?? '';
    }
  }

  @override
  void dispose() {
    equipamentoController.dispose();
    marcaController.dispose();
    modeloController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.equipamento == null
              ? 'Cadastrar Equipamento'
              : 'Editar Equipamento',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [

          TextField(
            controller: equipamentoController,
            decoration: InputDecoration(
              labelText: 'Equipamento',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16.0),
          TextField(
            controller: marcaController,
            decoration: InputDecoration(
              labelText: 'Marca',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16.0),
          TextField(
            controller: modeloController,
            decoration: InputDecoration(
              labelText: 'Modelo',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16.0),
          ElevatedButton(
            onPressed: () {

              String equipamento = equipamentoController.text;
              String marca = marcaController.text;
              String modelo = modeloController.text;

              if(equipamento.trim().isEmpty ||
                  marca.trim().isEmpty ||
                  modelo.trim().isEmpty){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text('Atenção! Todos os campos são obrigatórios!')
                  ),
                );
                return;
              }

              Navigator.pop(context, {
                'equipamento' : equipamento.trim(),
                'marca' : marca.trim(),
                'modelo' : modelo.trim(),
              });

            },
            child: const Text('Salvar'),
          ),

          const SizedBox(height: 8.0),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),

        ],
      ),
    );
  }
}
