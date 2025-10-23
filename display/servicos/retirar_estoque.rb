require_relative '../operacoes_de_tela'

def retirar_estoque()

    limpar_tela
    mensagem("Remover produtos do estoque", timer = 5, is_timer = false)
    mensagem("--------------------------------", timer = 0, is_timer = false)
    
    produtos = ProdutoServico.todos

    get_table(produtos)

    mensagem("Informe o id do produto que deseja remover estoque:", 0, false)
    id_produto = gets.to_i

    produto = produtos.find { |p| p.id == id_produto }

    if(!produto)
        mensagem("Produto nao encontrado", 0, false)
        mensagem("Deseja tentar novamente: (s/n)")
        opcao = gets.chomp
        if(opcao == "s")
            retirar_estoque
        else
            mensagem("Voltar para o menu", 0, false)
            gets.chomp
            limpar_tela
        end
    else
        mensagem("Agora informe a quantidade que deseja remover:", 0, false)
        quantidade = gets.to_i

        if(produto.quantidade < quantidade)
            mensagem("Quantidade nao e suficiente")
            retirar_estoque
        else
            produto.quantidade = produto.quantidade - quantidade
        end

        ProdutoServico.atualizar(produto)

        mensagem("Estoque removido com sucesso!!!", 0, false)
        mensagem("--------------------------------", 0, false)
        get_full_table(produtos)
    end

    mensagem("Pressione enter para continuar...", 0, false)
    gets.chomp
    limpar_tela
end