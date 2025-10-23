require 'json'

class JsonRepository
    def self.ler(arquivo)
        unless File.exist?(arquivo)
            puts "Arquivo #{arquivo} nao existe"
            return nil
        end

        begin
            json_data = File.read(arquivo)
            data = JSON.parse(json_data)
            return data
        rescue JSON::ParseError => e
            puts "Erro ao analisar o arquivo"
            return nil
        end
    end

    def self.adicionar(arquivo, obj)
        data = ler(arquivo) || []

        data << obj

        self.gravar(arquivo, data)
    end

    def self.gravar(arquivo, data)
        File.open(arquivo, 'w') do |file|
            file.puts JSON.pretty_generate(data)
        end
    end
end