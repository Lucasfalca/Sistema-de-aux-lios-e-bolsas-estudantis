-- LIMPAR TABELAS EXISTENTES
DROP TABLE IF EXISTS solicitacao_bolsa CASCADE;
DROP TABLE IF EXISTS bolsa CASCADE;
DROP TABLE IF EXISTS estudante CASCADE;
DROP TABLE IF EXISTS usuario CASCADE;

-- TABELA DE USUÁRIOS
CREATE TABLE usuario (
    id_usuario SERIAL PRIMARY KEY,
    email VARCHAR(100) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    perfil VARCHAR(20) NOT NULL
        CHECK (perfil IN ('ESTUDANTE', 'ADMINISTRADOR'))
);

-- TABELA DE ESTUDANTES
CREATE TABLE estudante (
    matricula VARCHAR(20) PRIMARY KEY,
    nome_completo VARCHAR(150) NOT NULL,
    data_nascimento DATE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    curso VARCHAR(100) NOT NULL,
    id_usuario INT UNIQUE,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
        ON DELETE CASCADE
);

-- TABELA DE BOLSAS
CREATE TABLE bolsa (
    id_bolsa SERIAL PRIMARY KEY,
    -- AJUSTE: Adicionado UNIQUE para evitar IDs diferentes para o mesmo nome de bolsa
    nome VARCHAR(100) UNIQUE NOT NULL, 
    tipo VARCHAR(50) NOT NULL,
    valor NUMERIC(10,2) NOT NULL
);

-- INSERÇÃO DE DADOS INICIAIS
-- O comando ON CONFLICT garante que se você rodar o script de novo, ele não duplicará as linhas
INSERT INTO bolsa (nome, tipo, valor) VALUES
('AUXILIO MORADIA', 'AUXILIO', 910),
('AUXILIO INGRESSANTE', 'AUXILIO', 500),
('AUXILIO EMERGENCIAL', 'AUXILIO', 530),
('BOLSA DE INICIAÇÃO ACADÊMICA', 'BOLSA', 700),
('BOLSA DE INCENTIVO AO DESPORTO', 'BOLSA', 800)
ON CONFLICT (nome) DO NOTHING;

-- TABELA DE SOLICITAÇÃO DE BOLSA
CREATE TABLE solicitacao_bolsa (
    id_solicitacao SERIAL PRIMARY KEY,
    matricula_estudante VARCHAR(20) NOT NULL,
    id_bolsa INT NOT NULL,
    data_solicitacao DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL
        CHECK (status IN ('PENDENTE', 'APROVADA', 'REPROVADA')),

    FOREIGN KEY (matricula_estudante) REFERENCES estudante(matricula)
        ON DELETE CASCADE,
    FOREIGN KEY (id_bolsa) REFERENCES bolsa(id_bolsa)
        ON DELETE CASCADE
);