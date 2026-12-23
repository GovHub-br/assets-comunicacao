# Protecao da Branch Padrao

Repositorios criados a partir de template no GitHub herdam arquivos, mas nao
herdam configuracoes como rulesets, protecao de branch, permissoes ou secrets.
Por isso, aplique a protecao logo depois de criar o repositorio.

## Regra Recomendada

Crie uma ruleset chamada `protect default branch` apontando para
`~DEFAULT_BRANCH`.

A ruleset deve exigir:

- Pull Request antes de merge;
- pelo menos 1 aprovacao;
- bloqueio de force push;
- bloqueio de delecao da branch.

Nao habilite revisao obrigatoria de Code Owners por padrao. Use Code Owners
apenas quando o repositorio ja tiver times e caminhos bem definidos.

## Aplicar pelo Terminal

Autentique o GitHub CLI com uma conta que tenha permissao administrativa no
repositorio:

```bash
gh auth login -h github.com
```

Depois rode:

```bash
scripts/proteger-branch-padrao.sh GovHub-br nome-do-repositorio
```

## Conferir no GitHub

Depois de executar o script, abra:

```text
Settings > Rules > Rulesets
```

Confirme que a ruleset `protect default branch` esta ativa e mirando a branch
padrao do repositorio.
