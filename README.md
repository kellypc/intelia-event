# Intelia Event Registration

Aplicação Ruby on Rails desenvolvida como parte do teste técnico para desenvolvedor Ruby.  
O sistema permite que usuários realizem inscrição em um evento através de um formulário dividido em três etapas, garantindo persistência dos dados mesmo se o usuário fechar o navegador.

<img width="1451" height="548" alt="Captura de Tela 2026-03-10 às 19 39 22" src="https://github.com/user-attachments/assets/0d214b6c-dbac-4307-9621-47335893f93e" />


## Tecnologias Utilizadas

- Ruby 3.3.x
- Ruby on Rails 7.1
- PostgreSQL
- Hotwire (Turbo)
- Materialize CSS
- Docker
- Docker Compose

---

## Funcionalidades

- Cadastro de participante em **3 etapas**
  - Dados pessoais
  - Endereço
  - Contatos
- Persistência do progresso do formulário
- Máscaras de input para campos como telefone e CEP
- Busca automática de endereço via **ViaCEP**
- Interface responsiva utilizando **Materialize CSS**
- Containerização com **Docker**

---

## Fluxo da Aplicação

1. Usuário acessa a página inicial.
2. Clica em **"Quero me inscrever"**.
3. O sistema cria um registro inicial no banco.
4. O usuário preenche os dados em três etapas:
   - **Etapa 1:** Nome, data de nascimento e email
   - **Etapa 2:** Endereço (com auto-preenchimento via CEP)
   - **Etapa 3:** Telefone e celular
5. Ao finalizar, o cadastro é confirmado.

Caso o navegador seja fechado durante o processo, o registro já criado no banco permite que os dados continuem salvos.

---

## Como Rodar o Projeto

### 1 - Clonar o repositório

```bash
git clone git@github.com:kellypc/intelia-event.git
cd intelia_event
docker compose up --build
```

A aplicação estará disponível em: http://localhost:3000

