# Nome do Projeto

Descreva em poucas linhas o objetivo do repositorio e qual problema ele resolve no contexto do GovHub.

## Visao Geral

- **Responsavel principal:** informe o time ou pessoa responsavel.
- **Dominio:** informe o projeto, orgao, disciplina ou area relacionada.
- **Status:** informe se o projeto esta em proposta, desenvolvimento, homologacao ou producao.

## Como Comecar

Documente aqui o caminho minimo para executar, validar ou contribuir com o projeto.

```bash
# exemplo
git clone https://github.com/GovHub-br/nome-do-repositorio.git
cd nome-do-repositorio
```

## Seguranca

Antes de abrir Pull Requests ou publicar alteracoes, confira:

- nao ha secrets, tokens, senhas ou credenciais no codigo;
- arquivos `.env`, dumps, chaves privadas e dados sensiveis nao foram versionados;
- a branch padrao esta protegida;
- mudancas na branch padrao passam por Pull Request;
- pelo menos uma pessoa revisa o PR antes do merge.

Depois de criar o repositorio a partir deste template, aplique a protecao da branch padrao:

```bash
scripts/proteger-branch-padrao.sh GovHub-br nome-do-repositorio
```

Consulte [SECURITY.md](SECURITY.md) para orientacoes minimas.

Use tambem o [checklist de novo repositorio](docs/checklist-novo-repositorio.md) para validar as configuracoes iniciais.
Para entender a ruleset aplicada, consulte [protecao da branch padrao](docs/protecao-branch-padrao.md).

## Contribuicao

Consulte [CONTRIBUTING.md](CONTRIBUTING.md) antes de abrir issues ou Pull Requests.
