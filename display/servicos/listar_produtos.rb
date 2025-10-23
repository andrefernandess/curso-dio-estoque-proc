require_relative '../operacoes_de_tela'

require 'terminal-table'
def listar_produtos()

    produtos = ProdutoServico.todos

    limpar_tela
    mensagem("Produtos cadastrados: (Total: #{produtos.length})", timer = 0, is_timer = false)
    mensagem("--------------------------------", timer = 0, is_timer = false)

    get_full_table(produtos)

    mensagem("Pressione enter para continuar...", timer = 0, is_timer = false)
    gets.chomp
    limpar_tela
end