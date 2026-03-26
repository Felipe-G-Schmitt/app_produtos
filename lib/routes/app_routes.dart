import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../screens/lista_produtos.dart';
import '../screens/cadastro_produto.dart';
import '../screens/detalhe_produto.dart';

class AppRoutes {
  static const lista = '/';
  static const cadastro = '/cadastro';
  static const detalhe = '/detalhe';

  // Rota gerada dinamicamente — permite passar argumentos em rotas nomeadas
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case lista:
        return _fadeRoute(const ListaProdutos(), settings);

      case cadastro:
        // Pode receber um Produto existente (para edição) ou null (para cadastro novo)
        final produto = settings.arguments as Produto?;
        return _slideRoute(CadastroProduto(produtoExistente: produto), settings);

      case detalhe:
        final produto = settings.arguments as Produto;
        return _slideRoute(DetalheProduto(produto: produto), settings);

      default:
        return _fadeRoute(const ListaProdutos(), settings);
    }
  }

  // Transição: fade (aparecer suavemente)
  static PageRouteBuilder _fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  // Transição: slide (deslizar da direita)
  static PageRouteBuilder _slideRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        final offset = Tween<Offset>(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut));
        return SlideTransition(position: offset, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
