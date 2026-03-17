# Finance API

Uma API REST construída com Ruby on Rails para gerenciar transações financeiras com autenticação JWT.

## 📋 Sobre o Projeto

Finance API é uma aplicação que permite aos usuários:
- Criar uma conta e fazer login
- Registrar transações financeiras (receitas e despesas)
- Consultar histórico de transações
- Visualizar saldo total
- Gerenciar suas transações

## 🚀 Tecnologias

- **Ruby**: 4.0.1
- **Rails**: 8.1.2
- **Banco de Dados**: SQLite3
- **Autenticação**: JWT (JSON Web Tokens)
- **Password**: bcrypt


## 📦 Pré-requisitos

- Ruby 4.0.1+
- Rails 8.1.2+
- SQLite3

## 🔧 Instalação

1. **Clone o repositório**
```bash
git clone <seu-repositorio>
cd finance_api
```

2. **Instale as dependências**
```bash
bundle install
```

3. **Configure o banco de dados**
```bash
rails db:create
rails db:migrate
```

4. **Inicie o servidor**
```bash
rails s
```

O servidor estará disponível em `http://localhost:3000`

## 📚 Endpoints da API

### Autenticação

- **POST** `/auth/register` - Registrar novo usuário
```json
{
  "user": {
    "name": "João Silva",
    "email": "joao@example.com",
    "password": "senha123"
  }
}
```

- **POST** `/auth/login` - Fazer login
```json
{
  "email": "joao@example.com",
  "password": "senha123"
}
```
Resposta:
```json
{
  "message": "Login successful",
  "token": "seu_token_jwt"
}
```

### Usuário

- **GET** `/me` - Obter dados do usuário autenticado
  - Headers: `Authorization: Bearer {token}`

### Transações

- **POST** `/transactions` - Criar nova transação
```json
{
  "transaction": {
    "amount": 100.50,
    "description": "Venda de produtos",
    "transaction_type": "income"
  }
}
```

- **GET** `/transactions` - Listar todas as transações do usuário
  - Headers: `Authorization: Bearer {token}`

- **GET** `/transactions/:id` - Obter detalhes de uma transação
  - Headers: `Authorization: Bearer {token}`

- **PATCH/PUT** `/transactions/:id` - Atualizar transação
  - Headers: `Authorization: Bearer {token}`

- **DELETE** `/transactions/:id` - Deletar transação
  - Headers: `Authorization: Bearer {token}`

- **GET** `/balance` - Obter saldo total
  - Headers: `Authorization: Bearer {token}`

## 🧪 Testes

Execute o suite de testes:
```bash
rails test
```

Para testes de controllers específicos:
```bash
rails test test/controllers/
```

Para testes de modelos:
```bash
rails test test/models/
```

## 🐳 Docker

### Build da imagem
```bash
docker build -t finance_api .
```

### Executar container
```bash
docker run -p 3000:3000 finance_api
```

## 📋 Estrutura de Modelos

### User
- `name`: string
- `email`: string (único)
- `password_digest`: string
- Relacionamento: has_many transactions

### Transaction
- `user_id`: integer (chave estrangeira)
- `amount`: decimal
- `description`: string
- `transaction_type`: string ("income", "expense")
- `created_at`, `updated_at`: datetime
- Relacionamento: belongs_to user

## 🔐 Autenticação

A API utiliza JWT (JSON Web Tokens) para autenticação. Todas as requisições protegidas devem incluir o token no header:

```
Authorization: Bearer seu_token_jwt
```

O token é gerado durante o login e expira em 24 horas

## 📊 Validações

### User
- Email obrigatório e único
- Senha obrigatória

### Transaction
- Amount obrigatório e maior que 0
- Description obrigatória
- Transaction_type obrigatório ("income" ou "expense")

## 🛠️ Ferramentas de Desenvolvimento

- **Rubocop**: Linter de código Ruby
- **Bundler Audit**: Verificação de vulnerabilidades de gems
- **Brakeman**: Análise de segurança
- **Rails Console**: Acesso interativo ao aplicativo

## 📝 Deployment

### Com Kamal
```bash
kamal setup
kamal deploy
```

Consulte [Kamal Documentation](https://kamal-deploy.org) para mais informações.

## 🐛 Troubleshooting

**Erro: Database locked**
```bash
rm storage/development.sqlite3
rails db:create db:migrate
```

**Erro: Port 3000 already in use**
```bash
rails s -p 3001
```

## 📄 Licença

Este projeto está sob a licença MIT.

## 👤 Autor

Desenvolvido como um projeto de API financeira em Rails.

---

## 👤 Autor

Erik Andrade  
GitHub: https://github.com/seu-user
