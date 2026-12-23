# Seguranca

Este template define cuidados minimos para novos repositorios da organizacao GovHub-br.

## Nao Versionar

Nunca inclua no Git:

- tokens, senhas, chaves privadas ou credenciais;
- arquivos `.env` reais;
- dumps de banco de dados;
- arquivos com dados pessoais, sensiveis ou restritos;
- credenciais de servicos externos;
- certificados ou chaves de acesso.

Use arquivos de exemplo, como `.env.example`, sempre sem valores reais.

## Branch Padrao

A branch padrao deve ser protegida com, no minimo:

- Pull Request obrigatorio;
- pelo menos 1 aprovacao antes do merge;
- bloqueio de force push;
- bloqueio de delecao da branch.

> Repositorios criados por template no GitHub nao herdam automaticamente rulesets,
> protecoes de branch ou permissoes. Aplique a protecao apos criar o repositorio.

Para aplicar a ruleset padrao:

```bash
scripts/proteger-branch-padrao.sh GovHub-br nome-do-repositorio
```

## Revisao de Pull Requests

Todo PR deve indicar:

- o que foi alterado;
- como validar;
- se ha impacto em dados, seguranca, infraestrutura ou credenciais;
- se alguma variavel, secret ou permissao precisa ser configurada fora do codigo.

## Incidente ou Exposicao de Segredo

Se um segredo for commitado:

1. revogue ou rotacione a credencial imediatamente;
2. avise o time responsavel;
3. remova o segredo do codigo atual;
4. avalie a necessidade de limpar o historico Git;
5. registre a correcao em issue ou PR.
