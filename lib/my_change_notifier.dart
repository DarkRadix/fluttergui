import 'package:flutter/material.dart';
import 'package:primeira_aula/produto.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MyChangeNotifier extends ChangeNotifier {
  List<Produto> produtos = [];
  List<Produto> produtosCarrinho = [];
  double childAspectRatio = 1 / 1;

  void onChanged(double? value) {
    if (value != null) {
      childAspectRatio = value;
      notifyListeners();
    }
  }

  Future<void> fetchProductsFromSupabase() async {
    final supabase = Supabase.instance.client;
    produtos.clear();
    produtos.addAll(
      (await supabase.from('produtos').select() as List).map(
        (element) {
          return Produto(
            id: element['id'],
            descricao: element['descricao'],
            preco: element['preco'],
          );
        },
      ).toList(),
    );
    notifyListeners();
  }

  Future<void> insertProductIntoSupabase({required Produto produto}) async {
    final supabase = Supabase.instance.client;
    await supabase.from('produtos').insert({
      'id': produto.id,
      'descricao': produto.descricao,
      'preco': produto.preco,
    });
  }
}
