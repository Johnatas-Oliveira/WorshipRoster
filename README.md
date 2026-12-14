# WorshipRoster

![Versão](https://img.shields.io/badge/Versão-1.0.1-blue)
![Status](https://img.shields.io/badge/Status-MVP-green)
![Idioma](https://img.shields.io/badge/Idioma-PT--BR-brightgreen)
![Plataforma](https://img.shields.io/badge/Plataforma-Web-orange)
![Firebase](https://img.shields.io/badge/Hosting-Firebase-FFCA28)

> Organize. Sirva. Compartilhe.

## 📖 Sobre o projeto

O **WorshipRoster** é uma aplicação web desenvolvida para facilitar a criação, organização e gerenciamento de escalas ministeriais, proporcionando uma experiência prática, intuitiva e acessível para igrejas, ministérios e equipes de voluntários.

O projeto surgiu com a proposta de simplificar o planejamento das atividades ministeriais, reduzir o trabalho manual na elaboração de escalas e oferecer maior autonomia aos responsáveis pela organização das equipes.

A aplicação funciona diretamente no navegador, sem necessidade de instalação, cadastro, autenticação ou servidor de dados.

## 🌐 Acesse a aplicação

A versão online está disponível em:

**[Acessar WorshipRoster](https://worshiproster-27daf.web.app/)**

## 🎯 Objetivos

- Simplificar a elaboração de escalas ministeriais.
- Otimizar o tempo dedicado ao planejamento das equipes.
- Facilitar a organização de participantes e funções.
- Reduzir atividades manuais e repetitivas.
- Permitir a personalização visual das escalas.
- Facilitar o compartilhamento das escalas produzidas.
- Disponibilizar uma ferramenta de fácil acesso.

## 🚀 Funcionalidades

### Gerenciamento de escalas

- Configuração de identificação, mês e ano.
- Definição de dias, períodos e funções ministeriais.
- Geração de datas recorrentes.
- Cadastro e gerenciamento de participantes.
- Associação de participantes às suas respectivas funções.
- Edição individual dos cultos.
- Inclusão de datas e eventos excepcionais.
- Distribuição automática de vagas.
- Preservação das atribuições realizadas manualmente.

### Personalização visual

- Personalização da identidade visual da escala.
- Configuração da apresentação das informações.
- Visualização da arte antes da exportação.
- Adequação do material para impressão e compartilhamento digital.

### Exportação e armazenamento

- Exportação de escalas em PNG.
- Impressão e geração de PDF pelo navegador.
- Exportação de projetos em formato JSON.
- Importação de projetos anteriormente salvos.
- Armazenamento local automático no navegador.
- Possibilidade de realização de backups manuais.

## 💡 Diferenciais

| Característica | Disponibilidade |
| --- | --- |
| Funcionamento sem cadastro | ✅ |
| Instalação dispensável | ✅ |
| Dependências externas obrigatórias para execução | Não |
| Geração de escalas recorrentes | ✅ |
| Distribuição automática de vagas | ✅ |
| Personalização visual | ✅ |
| Exportação em PNG | ✅ |
| Exportação em PDF pelo navegador | ✅ |
| Importação e exportação JSON | ✅ |
| Armazenamento local | ✅ |
| Banco de dados obrigatório | Não |

## 📋 Como utilizar

1. Defina a identificação, o mês e o ano da escala.
2. Configure os dias, períodos e funções ministeriais.
3. Gere as datas correspondentes ao planejamento.
4. Cadastre os participantes e suas respectivas funções.
5. Realize as atribuições manualmente ou utilize a distribuição automática.
6. Revise a escala e realize os ajustes necessários.
7. Personalize a apresentação visual.
8. Exporte ou imprima a escala para compartilhamento.

A distribuição automática atua como ferramenta de apoio ao planejamento, preservando as atribuições existentes e não dispensando a revisão do responsável pela escala.

## ⚙️ Executando localmente

Clone este repositório:

```bash
git clone https://github.com/Johnatas-Oliveira/WorshipRoster.git
```

Acesse o diretório do projeto:

```bash
cd WorshipRoster
```

### Execução direta

Abra o arquivo `index.html` em um navegador moderno.

### Execução por servidor local (recomendado)

Caso possua o Python instalado, execute:

```bash
python -m http.server 8000
```

Em seguida, acesse:

http://localhost:8000

A utilização de um servidor local é recomendada para maior consistência no comportamento do armazenamento do navegador.

## ☁️ Deploy — Firebase Hosting

O projeto está preparado para publicação utilizando o Firebase Hosting.

Instale o Firebase CLI:

```bash
npm install -g firebase-tools
```

Realize a autenticação:

```bash
firebase login
```

Associe o projeto local ao seu próprio projeto Firebase:

```bash
firebase use --add
```

Realize a publicação:

```bash
firebase deploy --only hosting
```

O arquivo `firebase.json` está incluído no projeto.

A configuração disponibilizada não contém credenciais privadas ou vínculo automático com o ambiente original de hospedagem.

Verifique o projeto selecionado e suas configurações antes de realizar a publicação.

## 💾 Persistência e integridade dos dados

O WorshipRoster utiliza o armazenamento local do navegador para preservar os dados da aplicação.

Algumas características importantes:

- A alteração do mês ou ano limpa os cultos existentes, preservando participantes, padrões e identidade visual.
- A geração de novas datas preserva os ajustes realizados nos cultos existentes.
- Datas recorrentes excluídas permanecem desconsideradas até sua restauração.
- A distribuição automática não sobrescreve atribuições existentes.
- A importação de um projeto JSON substitui os dados da escala atual.
- Os dados não são sincronizados automaticamente entre navegadores ou dispositivos.

Recomenda-se a realização periódica de backups utilizando a funcionalidade de exportação de projetos em JSON.

## 🔒 Privacidade e segurança

A arquitetura atual prioriza o processamento e armazenamento local das informações, sem necessidade de cadastro de usuários ou utilização de um banco de dados remoto.

Os nomes, imagens e demais informações inseridas permanecem no navegador e podem integrar os arquivos JSON exportados.

O compartilhamento desses arquivos deve considerar a privacidade e a autorização dos participantes envolvidos.

O armazenamento local não substitui uma política de backup.

## 🗺️ Roadmap

Possibilidades de evolução para futuras versões:

- [x] Criação e gerenciamento de escalas.
- [x] Cadastro de participantes e funções.
- [x] Geração de datas recorrentes.
- [x] Distribuição automática de vagas.
- [x] Personalização visual.
- [x] Exportação em PNG e PDF pelo navegador.
- [x] Importação e exportação de projetos.
- [x] Armazenamento local.
- [x] Disponibilização online.
- [ ] Cadastro e autenticação de usuários.
- [ ] Sincronização de dados em nuvem.
- [ ] Gerenciamento de disponibilidade dos participantes.
- [ ] Histórico de escalas.
- [ ] Colaboração entre múltiplos usuários.
- [ ] Testes abrangentes de compatibilidade entre dispositivos.

As funcionalidades futuras representam possibilidades de evolução e não constituem compromissos de implementação.

## 📌 Limitações da versão atual

O WorshipRoster encontra-se em sua fase de MVP (Minimum Viable Product), com foco na validação da proposta e de suas funcionalidades essenciais.

A versão atual não contempla autenticação, colaboração simultânea, controle de disponibilidade individual ou sincronização em nuvem.

A geração de PDF utiliza o recurso de impressão do navegador. Escalas com grande volume de informações podem exigir ajustes no formato ou divisão do conteúdo para preservar a legibilidade.

Testes abrangentes de compatibilidade entre navegadores e dispositivos ainda não foram concluídos.

## 📦 Histórico de versões

### Versão 1.0.1

**Correções e melhorias:**

- Correção da perda do nome e das funções durante o cadastro de participantes.
- Preservação das informações do formulário durante a edição.
- Inclusão da possibilidade de cadastrar participantes pressionando Enter.
- Manutenção da compatibilidade com os dados locais da versão anterior.

Para atualizar uma instalação local, substitua os arquivos no mesmo diretório, mantendo o ambiente de execução. Recomenda-se exportar um backup JSON antes da atualização.

## 👨‍💻 Desenvolvedor

**Johnatas Oliveira**

Idealização e desenvolvimento do WorshipRoster.

[GitHub](https://github.com/Johnatas-Oliveira)

---

**WorshipRoster — Organize. Sirva. Compartilhe.**

Tecnologia a serviço da organização ministerial.
