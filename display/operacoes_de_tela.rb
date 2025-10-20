require 'terminal-table'

def mensagem(msg, timer = 5, is_timer = true)
    puts msg
    sleep timer if is_timer
    limpar_tela if is_timer
end

def limpar_tela()
    if Gem.win_platform?
        system('cls')
    else
        system('clear')
    end
end

def get_table(produtos)
    table = Terminal::Table.new do |t|
        t.headings = ['ID', 'Nome', 'Quantidade']
        produtos.each do |p|
            t.add_row [p[:id], p[:nome], p[:quantidade]]
        end
    end

    puts table
end

def get_full_table(produtos)
    table = Terminal::Table.new do |t|
        t.headings = ['ID', 'Nome', 'Descrição', 'Preço', 'Quantidade']
        produtos.each do |p|
            t.add_row [p[:id], p[:nome], p[:descricao], p[:preco], p[:quantidade]]
        end
    end

    puts table
end