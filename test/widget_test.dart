import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:loja_informatica/cadastro_equipamento_page.dart';
import 'package:loja_informatica/main.dart';

Widget app() => MaterialApp(
      navigatorKey: navigatorKey,
      home: const LojaPage(),
    );

Future<void> abrirFormulario(WidgetTester tester) async {
  await tester.tap(find.byIcon(Icons.add));
  await tester.pumpAndSettle();
  expect(find.byType(CadastroEquipamentoPage), findsOneWidget);
  expect(find.text('Cadastrar Equipamento'), findsOneWidget);
}

Future<void> preencher(
  WidgetTester tester,
  String equipamento,
  String marca,
  String modelo,
) async {
  await tester.enterText(find.byType(TextField).at(0), equipamento);
  await tester.enterText(find.byType(TextField).at(1), marca);
  await tester.enterText(find.byType(TextField).at(2), modelo);
}

Future<void> salvar(WidgetTester tester) async {
  await tester.tap(find.widgetWithText(ElevatedButton, 'Salvar'));
  await tester.pumpAndSettle();
}

Future<void> cadastrar(
  WidgetTester tester,
  String equipamento,
  String marca,
  String modelo,
) async {
  await abrirFormulario(tester);
  await preencher(tester, equipamento, marca, modelo);
  await salvar(tester);
}

void main() {
  testWidgets('lista inicia vazia e exibe mensagem', (tester) async {
    await tester.pumpWidget(app());

    expect(find.text('Nenhum registro'), findsOneWidget);
    expect(find.byType(ListTile), findsNothing);
  });

  testWidgets('cadastro adiciona registro e remove a mensagem de vazio',
      (tester) async {
    await tester.pumpWidget(app());
    await cadastrar(tester, '  Monitor  ', ' LG ', ' UltraGear ');

    expect(find.byType(ListTile), findsOneWidget);
    expect(find.text('Monitor'), findsOneWidget);
    expect(find.text('LG'), findsOneWidget);
    expect(find.text('UltraGear'), findsOneWidget);
    expect(find.text('Nenhum registro'), findsNothing);
  });

  testWidgets('validacao impede salvar vazio ou apenas espacos',
      (tester) async {
    await tester.pumpWidget(app());
    await abrirFormulario(tester);
    await preencher(tester, '   ', '', '  ');

    await tester.tap(find.widgetWithText(ElevatedButton, 'Salvar'));
    await tester.pump();

    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.byType(CadastroEquipamentoPage), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Cancelar'));
    await tester.pumpAndSettle();

    expect(find.text('Nenhum registro'), findsOneWidget);
    expect(find.byType(ListTile), findsNothing);
  });

  testWidgets('edicao abre preenchida e substitui sem duplicar',
      (tester) async {
    await tester.pumpWidget(app());
    await cadastrar(tester, 'Monitor', 'LG', 'UltraGear');

    await tester.tap(find.text('Monitor'));
    await tester.pumpAndSettle();

    expect(find.text('Editar Equipamento'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Monitor'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'LG'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'UltraGear'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(2), 'UltraGear 27');
    await salvar(tester);

    expect(find.byType(ListTile), findsOneWidget);
    expect(find.text('Monitor'), findsOneWidget);
    expect(find.text('UltraGear 27'), findsOneWidget);
    expect(find.text('UltraGear'), findsNothing);
  });

  testWidgets('cancelar edicao nao altera os dados', (tester) async {
    await tester.pumpWidget(app());
    await cadastrar(tester, 'Monitor', 'LG', 'UltraGear');

    await tester.tap(find.text('Monitor'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(2), 'Outro modelo');
    await tester.tap(find.widgetWithText(TextButton, 'Cancelar'));
    await tester.pumpAndSettle();

    expect(find.byType(ListTile), findsOneWidget);
    expect(find.text('UltraGear'), findsOneWidget);
    expect(find.text('Outro modelo'), findsNothing);
  });

  testWidgets('exclusao remove o registro e atualiza a lista',
      (tester) async {
    await tester.pumpWidget(app());
    await cadastrar(tester, 'Monitor', 'LG', 'UltraGear');
    await cadastrar(tester, 'Teclado', 'Logitech', 'K120');

    expect(find.byType(ListTile), findsNWidgets(2));

    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pumpAndSettle();
    expect(find.text('Excluir Equipamento'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Excluir'));
    await tester.pumpAndSettle();

    expect(find.byType(ListTile), findsOneWidget);
    expect(find.text('Monitor'), findsNothing);
    expect(find.text('Teclado'), findsOneWidget);
  });

  testWidgets('excluir o ultimo registro exibe mensagem de lista vazia',
      (tester) async {
    await tester.pumpWidget(app());
    await cadastrar(tester, 'Monitor', 'LG', 'UltraGear');

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(TextButton, 'Excluir'));
    await tester.pumpAndSettle();

    expect(find.byType(ListTile), findsNothing);
    expect(find.text('Nenhum registro'), findsOneWidget);
  });

  testWidgets('formulario rola com o teclado aberto em tela pequena',
      (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    tester.view.viewInsets = const FakeViewPadding(bottom: 320);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(app());
    await abrirFormulario(tester);

    await tester.drag(find.byType(ListView), const Offset(0, -160));
    await tester.pumpAndSettle();

    expect(find.text('Cancelar').hitTestable(), findsOneWidget);
  });
}
