require_relative '../operacoes_de_tela'
require_relative '../../dominio/servicos/produto_servico'

def cadastrar_produto
    limpar_tela
    mensagem("Cadastro de produto", timer = 0, is_timer = false)
    mensagem("--------------------------------", timer = 0, is_timer = false)

    mensagem("Digite o nome do produto:", timer = 0, is_timer = false)
    nome = gets.chomp

    limpar_tela

    mensagem("Digite o preço do produto:", timer = 0, is_timer = false)
    preco = gets.to_f

    limpar_tela

    mensagem("Digite a quantidade do produto:", timer = 0, is_timer = false)
    quantidade = gets.to_i

    limpar_tela

    mensagem("Digite a descrição do produto:", timer = 0, is_timer = false)
    descricao = gets.chomp

    limpar_tela

    p = Produto.new ({
        "id" => Time.now.to_i, 
        "nome" => nome, 
        "preco" => preco,
        "quantidade" => quantidade,
        "descricao" => descricao
    })

    ProdutoServico.adicionar(p)

    mensagem("Produto cadastrado com sucesso!", timer = 3, is_timer = true)
end