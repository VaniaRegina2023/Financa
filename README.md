# Controle Financeiro Pessoal

Um aplicativo web simples e eficiente para controle financeiro pessoal, desenvolvido com foco na facilidade de uso, armazenamento local e compartilhamento rápido de relatórios.

## 🎯 Objetivo

Fornecer uma interface intuitiva para gerenciar contas a pagar, acompanhar despesas mensais, monitorar rendimentos de poupança e gerar relatórios em PDF otimizados para compartilhamento via WhatsApp.

## ✨ Funcionalidades

- **🔒 Acesso Restrito:** Sistema de login com senha local para proteger as informações financeiras de acessos não autorizados na mesma máquina.
- **📊 Gestão de Contas:** Adição de contas com nome, valor e dia de vencimento. Marcação rápida de contas pagas e pendentes.
- **📈 Visualização Dinâmica:** Gráficos interativos (Pizza e Barras) gerados automaticamente para demonstrar o status das contas (Pagas vs. Pendentes) e as faixas de vencimento.
- **🏦 Gestão de Poupança:** Módulo dedicado para acompanhamento de saldo em poupança, com funcionalidade rápida de depósito para somar valores ao saldo atual.
- **👤 Perfil do Usuário:** Cadastro de informações pessoais (Nome, Idade, Endereço e Telefone) que são integradas automaticamente nos relatórios.
- **📄 Geração de PDF e WhatsApp:** Geração de um relatório em PDF limpo (apenas com as informações essenciais, ocultando formulários e botões) e um sistema inteligente que tenta abrir o WhatsApp Web ou nativo já com uma mensagem pré-formatada.
- **💾 Armazenamento Local (Offline):** Todos os dados são salvos diretamente no navegador usando a API `localStorage`. Não requer servidor ou banco de dados externo.

## 💻 Tecnologias Utilizadas

- **HTML5 & CSS3:** Estrutura e estilização (utilizando variáveis CSS para consistência visual e modo de impressão com `@media print` e classes utilitárias).
- **JavaScript (Vanilla):** Lógica de negócios, manipulação do DOM e persistência de dados.
- **[Chart.js](https://www.chartjs.org/):** Biblioteca para renderização dos gráficos (via CDN).
- **[html2pdf.js](https://ekoopmans.github.io/html2pdf.js/):** Biblioteca para converter o HTML em um arquivo PDF do lado do cliente (via CDN).

## 🚀 Como Usar

Agora o sistema possui um Backend (Servidor Local) para salvar os dados de forma mais segura. Para usar, siga os passos:

1. Baixe os arquivos do projeto para o seu computador.
2. É necessário ter o **Node.js** instalado no seu computador.
3. Abra um terminal na pasta do projeto e instale as bibliotecas usando o comando:
   `npm install`
4. Inicie o servidor rodando o comando:
   `npm start`
5. O terminal mostrará que o servidor está rodando. Abra o seu navegador e acesse:
   **http://localhost:3000**
6. No **primeiro acesso**, o sistema pedirá para você **criar uma senha**. Essa senha será exigida nos próximos acessos.

## 📁 Estrutura de Armazenamento (Backend)

O sistema não usa mais o `localStorage`. Os dados agora são armazenados em um arquivo físico dentro da pasta do projeto chamado `database.json`. Ele guarda de forma organizada:
- Suas contas cadastradas.
- Seu telefone e dados de perfil.
- Seus saldos de poupança.
- A senha principal (criptografia pode ser adicionada no futuro).

O arquivo `database.json` é o seu banco de dados principal. Faça backups periódicos dele para garantir a segurança dos seus lançamentos!

---
*Desenvolvido para gerenciamento financeiro prático e focado no usuário final.*
