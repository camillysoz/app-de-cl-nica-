import 'package:flutter/material.dart';
 
void main() {
  runApp(const PsicoEncomendasApp());
}
 
class PsicoEncomendasApp extends StatelessWidget {
  const PsicoEncomendasApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Psico Encomendas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const ProdutoPage(),
    );
  }
}
 
class Produto {
  String nome;
  String sku;
  String validade;
  int quantidade;
  double preco;
  String categoria;
  String fornecedor;
 
  Produto({
    required this.nome,
    required this.sku,
    required this.validade,
    required this.quantidade,
    required this.preco,
    required this.categoria,
    required this.fornecedor,
  });
}
 
class ProdutoPage extends StatefulWidget {
  const ProdutoPage({super.key});
 
  @override
  State<ProdutoPage> createState() => _ProdutoPageState();
}
 
class _ProdutoPageState extends State<ProdutoPage> {
  final nomeController = TextEditingController();
  final skuController = TextEditingController();
  final validadeController = TextEditingController();
  final quantidadeController = TextEditingController();
  final precoController = TextEditingController();
  final categoriaController = TextEditingController();
  final fornecedorController = TextEditingController();

  String resultado = "preencha todos os campos";
 
  List<Produto> produtos = [];
 
  void cadastrarProduto() {
    String nome = nomeController.text;
    String sku = skuController.text;
    String validade = validadeController.text;
    String categoria = categoriaController.text;
    String fornecedor = fornecedorController.text;
 
    int quantidade = int.tryParse(quantidadeController.text) ?? 0;
 
    double preco = double.tryParse(precoController.text) ?? 0;

    if(nome.length < 3 ){
      mostrarMensagem("nome muito curto ");
      return;
    }


     if(nome.isNotEmpty && preco > 0 && validade.isNotEmpty && fornecedor.isNotEmpty && categoria.isNotEmpty){
      mostrarMensagem("produto cadastrado ");

      String validades = validadeController.text;

      try {
  List<String> partes = validade.split("/");

  int dia = int.parse(partes[0]);
  int mes = int.parse(partes[1]);
  int ano = int.parse(partes[2]);

  DateTime data = DateTime(ano, mes, dia);

  if (data.day != dia ||
      data.month != mes ||
      data.year != ano) {
    mostrarMensagem("Data inválida");
    return;
  }
} catch (e) {
  mostrarMensagem("Formato de data inválido");
  return;
}

String sku = skuController.text;

if (sku.isEmpty) {
  mostrarMensagem("Preencha o SKU");
  return;
}

  



 
    Produto produto = Produto(
      nome: nome,
      sku: sku,
      validade: validade,
      quantidade: quantidade,
      preco: preco,
      categoria: categoria,
      fornecedor: fornecedor,
    );
 
    setState(() {
      produtos.add(produto);
    });
 
    nomeController.clear();
    skuController.clear();
    validadeController.clear();
    quantidadeController.clear();
    precoController.clear();
    categoriaController.clear();
    fornecedorController.clear();


   mostrarMensagem("Produto salvo!");
     } else {
      mostrarMensagem("preencha todos os campos");
     }
 
    if (quantidade <= 0) {
      mostrarMensagem("Quantidade válida.");
    }else{
      mostrarMensagem("quantidade inválida");
    }
    if(quantidade > 1000){
      mostrarMensagem("quantidade muito alta");
      return;
    }
    if(quantidade < 0){
      mostrarMensagem("quantidade negativa não será permitido");
      return;
    }
    if(quantidade == 0 ){
      mostrarMensagem("quantidade não pode ser zero");
      return;
    }
    if(quantidadeController.text.isEmpty){
      mostrarMensagem("preencha a quantidade");
      return;
    }
 
    if (preco <= 0) {
      mostrarMensagem("Preço válido.");
    }else {
      mostrarMensagem("preço inválido");
    }

    if(skuExiste(sku)){
      mostrarMensagem("SKU JA CADASTRADO");
      return;
    }

  }
 
  void removerProduto(int index) {
    setState(() {
      produtos.removeAt(index);
    });
 
    mostrarMensagem("Produto removido!");
  }
 
  void limparTudo() {
    setState(() {
      produtos = [];
    });
 
    mostrarMensagem("Todos os dados foram apagados.");
  }
 
  bool skuExiste(String sku ) {
    return produtos.any((produto) => produto.sku == sku);
  }

  bool estoqueBaixo(int quantidade) {
    return quantidade <= 10;
  }
 
  bool produtoVencido(String validade) {
    try {
      List<String> partes = validade.split("/");
      int dia = int.parse(partes[0]);
      int mes = int.parse(partes[1]);
      int ano = int.parse(partes[2]);
 
      DateTime data = DateTime(ano, mes, dia);
      return data.isBefore(DateTime.now());
    } catch (e) {
      return false;
    }
  }
 
  double calcularTotalEstoque() {
    double total = 0;
 
    for (var produto in produtos) {
      total  += produto.preco * produto.quantidade;
    }
 
    return total;
  }
 
  void mostrarMensagem(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(texto)),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    double total = calcularTotalEstoque();
 
    return Scaffold(
      appBar: AppBar(
        title: const Text("Psico Encomendas"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            const Text(
              "Controle de Produtos",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
 
            const SizedBox(height: 10),
 
            campoTexto(nomeController, "Nome do produto", Icons.shopping_bag),
            campoTexto(skuController, "SKU / Código", Icons.qr_code),
            campoTexto(validadeController, "Validade: dd/mm/aaaa",
                Icons.date_range),
            campoTexto(
                quantidadeController, "Quantidade", Icons.inventory),
            campoTexto(precoController, "Preço", Icons.attach_money),
            campoTexto(categoriaController, "Categoria", Icons.category),
            campoTexto(fornecedorController, "Fornecedor", Icons.store),
 
            const SizedBox(height: 10),
 
            ElevatedButton.icon(
              onPressed: cadastrarProduto,
              icon: const Icon(Icons.add),
              label: const Text("Cadastrar Produto"),
            ),
 
            ElevatedButton.icon(
              onPressed: limparTudo,
              icon: const Icon(Icons.delete_forever),
              label: const Text("Limpar Tudo"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
            ),
 
            const SizedBox(height: 15),
 
            Card(
              child: ListTile(
                leading: const Icon(Icons.attach_money),
                title: const Text("Valor total em estoque"),
                subtitle: Text("R\$ ${total.toStringAsFixed(2)}"),
              ),
            ),
 
            const SizedBox(height: 15),
 
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Produtos cadastrados",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
 
            const SizedBox(height: 10),
 
            produtos.isEmpty
                ? const Text("Nenhum produto cadastrado.")
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: produtos.length,
                    itemBuilder: (context, index) {
                      Produto p = produtos[index];
 
                      return Card(
                        child: ListTile(
                          title: Text(
                            p.nome,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("SKU: ${p.sku}"),
                              Text("Validade: ${p.validade}"),
                              Text("Quantidade: ${p.quantidade}"),
                              Text(
                                  "Preço: R\$ ${p.preco.toStringAsFixed(2)}"),
                              Text("Categoria: ${p.categoria}"),
                              Text("Fornecedor: ${p.fornecedor}"),
 
                              if (estoqueBaixo(p.quantidade))
                                const Text(
                                  "⚠️ Estoque baixo",
                                  style: TextStyle(
                                    color: Colors.orange,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
 
                              if (produtoVencido(p.validade))
                                const Text(
                                  "❌ Produto vencido",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                            ],
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete,
                                color: Colors.red),
                            onPressed: () {
                              removerProduto(index);
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
 
  Widget campoTexto(
    TextEditingController controller,
    String label,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
 