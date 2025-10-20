require_relative 'operacoes_de_tela'
require_relative '../core/cadastro_produto'
require_relative '../core/listar_produtos'
require_relative '../core/retirar_estoque'

def iniciar_menu(produtos = [])
    loop do
        puts "Escolha uma das opções abaixo:"
        puts "1 - Cadastrar produto"
        puts "2 - Listar produto"
        puts "3 - Remover produto"
        puts "4 - Sair"
        
        opcao = gets.to_i

        case opcao
        when 1
           cadastrar_produto(produtos)
        when 2
            listar_produtos(produtos)
        when 3
            retirar_estoque(produtos)
        when 4
            mensagem("Saindo...", true, 3)
            exit
        else
            mensagem("Opção inválida", true, 3)
        end
    end
end