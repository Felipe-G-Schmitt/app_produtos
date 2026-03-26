import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../routes/app_routes.dart';

class DetalheProduto extends StatefulWidget {
  final Produto produto;

  const DetalheProduto({super.key, required this.produto});

  @override
  State<DetalheProduto> createState() => _DetalheProdutoState();
}

class _DetalheProdutoState extends State<DetalheProduto> {
  late Produto produto;

  @override
  void initState() {
    super.initState();
    produto = widget.produto;
  }

  String _formatarPreco(double preco) {
    return 'R\$ ${preco.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  // Abre o cadastro em modo edição e atualiza se vier alteração
  void _editar() async {
    final resultado = await Navigator.pushNamed(
      context,
      AppRoutes.cadastro,
      arguments: produto,
    );

    if (resultado is Produto) {
      setState(() => produto = resultado);
      // Retorna o produto editado para a lista quando o usuário voltar
    }
  }

  // Confirma e deleta o produto
  void _deletar() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Deletar produto'),
        content: Text('Tem certeza que deseja deletar "${produto.nome}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);                   // fecha o dialog
              Navigator.pop(context, 'deletar');    // retorna 'deletar' para a lista
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Deletar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(produto.nome),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context, produto),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit),
              tooltip: 'Editar',
              onPressed: _editar,
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              tooltip: 'Deletar',
              onPressed: _deletar,
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagem do produto (URL ou placeholder)
              Card(
                elevation: 4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: produto.imagemUrl.isNotEmpty
                      ? Image.network(
                          produto.imagemUrl,
                          width: double.infinity,
                          height: 220,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _imagemPlaceholder(),
                        )
                      : _imagemPlaceholder(),
                ),
              ),
              const SizedBox(height: 24),

              // Card com informações
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Informações do Produto',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                      const Divider(),
                      const SizedBox(height: 8),

                      _infoRow(Icons.label, 'Nome', produto.nome, Colors.indigo),
                      const SizedBox(height: 12),

                      _infoRow(
                        Icons.attach_money,
                        'Preço',
                        _formatarPreco(produto.preco),
                        Colors.green,
                        destaque: true,
                      ),
                      const SizedBox(height: 12),

                      _infoRow(
                        Icons.description,
                        'Descrição',
                        produto.descricao.isEmpty ? 'Sem descrição.' : produto.descricao,
                        Colors.indigo,
                        cinza: produto.descricao.isEmpty,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Botões de ação
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _editar,
                      icon: const Icon(Icons.edit),
                      label: const Text('Editar'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _deletar,
                      icon: const Icon(Icons.delete),
                      label: const Text('Deletar'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
    );
  }

  Widget _imagemPlaceholder() {
    return Container(
      width: double.infinity,
      height: 220,
      color: Colors.indigo.shade50,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag, size: 80, color: Colors.indigo.shade300),
          const SizedBox(height: 8),
          Text(
            produto.nome,
            style: TextStyle(fontSize: 18, color: Colors.indigo.shade400),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(
    IconData icon,
    String label,
    String valor,
    Color cor, {
    bool destaque = false,
    bool cinza = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: cor),
        const SizedBox(width: 8),
        Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
        Expanded(
          child: Text(
            valor,
            style: TextStyle(
              fontSize: destaque ? 18 : 14,
              color: cinza ? Colors.grey : (destaque ? Colors.green : Colors.black87),
              fontWeight: destaque ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}

