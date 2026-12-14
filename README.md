# WorshipRoster — 1.0.1
Aplicação web estática em português para criação de escalas ministeriais. Não requer dependências, conta ou servidor de dados.

## Executar
Abra `index.html` em um navegador moderno, ou execute `python -m http.server 8000` nesta pasta e acesse http://localhost:8000. O servidor local é recomendado para armazenamento consistente.

## Fluxo
1. Defina identificação, mês e ano.
2. Configure dias, períodos e funções; gere as datas.
3. Cadastre participantes e funções.
4. Edite cada culto, adicione exceções ou distribua vagas automaticamente.
5. Personalize a arte e exporte PNG ou use Imprimir / PDF (selecione Salvar como PDF no navegador).

Exportar projeto salva um JSON reutilizável; Importar projeto substitui a escala atual. O armazenamento local é limitado ao navegador e não substitui backups. Alterar mês/ano limpa os cultos, mas preserva participantes, padrões e identidade. A geração preserva ajustes em cultos já existentes; a exclusão de recorrências é respeitada até restaurar datas excluídas. A distribuição automática não altera atribuições existentes e não substitui revisão humana.

## Publicar no Firebase Hosting
Crie um projeto Firebase próprio, instale o Firebase CLI (`npm install -g firebase-tools`), execute `firebase login`, depois `firebase use --add` na pasta, selecionando o projeto desejado, e `firebase deploy --only hosting`. O arquivo firebase.json está incluído. Não há credenciais ou vínculo com o site anterior. Verifique a configuração e o domínio antes de publicar.

## Limites desta versão
MVP local, sem autenticação, sincronização, colaboração, disponibilidade individual ou histórico em nuvem. O PDF é gerado pelo diálogo de impressão. Escalas muito densas podem exigir formato maior ou divisão em mais de uma escala para manter legibilidade. Não foram realizados testes completos em navegadores/dispositivos; revise antes de publicação pública. Nomes e imagens ficam no navegador e no JSON exportado; compartilhe apenas com autorização adequada.

## Correção 1.0.1
Corrige a perda do nome e das funções ao cadastrar participantes, preserva o formulário durante a edição, permite adicionar com Enter e mantém os dados locais da versão anterior (mesma chave de armazenamento). Para atualizar, substitua os arquivos no mesmo local; faça um backup JSON antes.
