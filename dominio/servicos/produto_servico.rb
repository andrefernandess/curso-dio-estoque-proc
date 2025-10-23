class ProdutoServico
 
    @arquivo = "db/produtos.json"
    
    def self.todos    
        dados = JsonRepository.ler(@arquivo)
        produtos = []
        dados.each do |dado|
            produtos << Produto.new(dado)
        end

        produtos
    end

    def self.adicionar(produto)
        produto_hash = self.get_product_to_hash(produto)
        JsonRepository.adicionar(@arquivo, produto_hash)
    end

    def self.atualizar(produto)
        dados = JsonRepository.ler(@arquivo)
        produto_hash = dados.find{|dado| dado["id"] == produto.id}

        produto_hash["nome"] = produto.nome
        produto_hash["descricao"] = produto.descricao
        produto_hash["preco"] = produto.preco
        produto_hash["quantidade"] = produto.quantidade

        JsonRepository.gravar(@arquivo, dados)
    end

    private
    def self.get_product_to_hash(produto)
        produto.instance_variables.each_with_object({}) do |var, hash|
            hash[var.to_s.delete("@")] = produto.instance_variable_get(var)
        end
    end
end