import 'package:flutter/material.dart';
import '../models/produto.dart';

class CadastroProduto extends StatefulWidget {
  // Se receber um produto existente, entra em modo de edição
  final Produto? produtoExistente;

  const CadastroProduto({super.key, this.produtoExistente});

  @override
  State<CadastroProduto> createState() => _CadastroProdutoState();
}

class _CadastroProdutoState extends State<CadastroProduto> {
  final _nomeController = TextEditingController();
  final _precoController = TextEditingController();
  final _descricaoController = TextEditingController();
  final _imagemController = TextEditingController();

  bool get _modoEdicao => widget.produtoExistente != null;

  @override
  void initState() {
    super.initState();
    // Se for edição, pré-preenche os campos com os dados existentes
    if (_modoEdicao) {
      _nomeController.text = widget.produtoExistente!.nome;
      _precoController.text = widget.produtoExistente!.preco
          .toStringAsFixed(2)
          .replaceAll('.', ',');
      _descricaoController.text = widget.produtoExistente!.descricao;
      _imagemController.text = widget.produtoExistente!.imagemUrl;
    }
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _precoController.dispose();
    _descricaoController.dispose();
    _imagemController.dispose();
    super.dispose();
  }

  void _salvar() {
    final nome = _nomeController.text.trim();
    final precoTexto = _precoController.text.trim();
    final descricao = _descricaoController.text.trim();
    final imagemUrl = _imagemController.text.trim();

    // Validação básica
    if (nome.isEmpty || precoTexto.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha o nome e o preço do produto!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final preco = double.tryParse(precoTexto.replaceAll(',', '.'));

    if (preco == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preço inválido! Use apenas números.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final produto = Produto(
      nome: nome,
      preco: preco,
      descricao: descricao,
      imagemUrl: imagemUrl,
    );

    // Retorna o produto para a tela anterior (nova ou editada)
    Navigator.pop(context, produto);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_modoEdicao ? 'Editar Produto' : 'Cadastrar Produto'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome do Produto',
                hintText: 'Ex: Camiseta Azul',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.label),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _precoController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Preço (R\$)',
                hintText: 'Ex: 49,90',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descricaoController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Descrição (opcional)',
                hintText: 'Ex: Produto de alta qualidade...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _imagemController,
              decoration: const InputDecoration(
                labelText: 'URL da Imagem (opcional)',
                hintText: 'Ex: https://exemplo.com/imagem.jpg',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.image),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: _salvar,
                icon: Icon(_modoEdicao ? Icons.edit : Icons.save),
                label: Text(
                  _modoEdicao ? 'Salvar Edição' : 'Salvar',
                  style: const TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

