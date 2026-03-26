import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../routes/app_routes.dart';

class ListaProdutos extends StatefulWidget {
  const ListaProdutos({super.key});

  @override
  State<ListaProdutos> createState() => _ListaProdutosState();
}

class _ListaProdutosState extends State<ListaProdutos> {
  List<Produto> produtos = [];

  // Vai para cadastro (novo produto) e aguarda retorno
  void _irParaCadastro() async {
    final resultado = await Navigator.pushNamed(context, AppRoutes.cadastro);

    if (resultado != null && resultado is Produto) {
      setState(() => produtos.add(resultado));
    }
  }

  // Vai para detalhes e aguarda possível deleção ou edição
  void _irParaDetalhe(int index) async {
    final resultado = await Navigator.pushNamed(
      context,
      AppRoutes.detalhe,
      arguments: produtos[index],
    );

    if (resultado == 'deletar') {
      setState(() => produtos.removeAt(index));
    } else if (resultado is Produto) {
      // Produto foi editado — atualiza na lista
      setState(() => produtos[index] = resultado);
    }
  }

  String _formatarPreco(double preco) {
    return 'R\$ ${preco.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Produtos'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: produtos.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Nenhum produto cadastrado.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Toque no + para adicionar.',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: produtos.length,
              itemBuilder: (context, index) {
                final produto = produtos[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: produto.imagemUrl.isNotEmpty
                          ? NetworkImage(produto.imagemUrl)
                          : null,
                      child: produto.imagemUrl.isEmpty
                          ? const Icon(Icons.shopping_bag)
                          : null,
                    ),
                    title: Text(produto.nome),
                    subtitle: Text(
                      _formatarPreco(produto.preco),
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _irParaDetalhe(index),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _irParaCadastro,
        tooltip: 'Adicionar Produto',
        child: const Icon(Icons.add),
      ),
    );
  }
}

