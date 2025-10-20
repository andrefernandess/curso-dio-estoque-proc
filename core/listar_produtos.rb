require_relative '../display/operacoes_de_tela'

require 'terminal-table'
def listar_produtos(produtos)
    limpar_tela
    mensagem("Produtos cadastrados: (Total: #{produtos.length})", timer = 0, is_timer = false)
    mensagem("--------------------------------", timer = 0, is_timer = false)
    #forma hard code
    #   produtos.each do |produto|
    #     mensagem("ID : #{produto[:id]}", timer = 0, is_timer = false)
    #     mensagem("Nome: #{produto[:nome]}", timer = 0, is_timer = false)
    #     mensagem("Preço: #{produto[:preco]}", timer = 0, is_timer = false)
    #     mensagem("Quantidade: #{produto[:quantidade]}", timer = 0, is_timer = false)
    #     mensagem("Descrição: #{produto[:descricao]}", timer = 0, is_timer = false)
    #     mensagem("--------------------------------", timer = 0, is_timer = false)
    #   end

    #usando gem terminal-table

    get_full_table(produtos)

    mensagem("Pressione enter para continuar...", timer = 0, is_timer = false)
    gets.chomp
    limpar_tela
end