# Checklist para Novo Repositorio

Use este checklist ao criar um novo repositorio a partir do template.

## Configuracao Inicial

- [ ] Ajustar o nome e a descricao do projeto no `README.md`.
- [ ] Definir o time ou pessoa responsavel.
- [ ] Confirmar se o repositorio deve ser publico ou privado.
- [ ] Remover secoes que nao se aplicam ao projeto.

## Seguranca e Governanca

- [ ] Proteger a branch padrao.
- [ ] Exigir Pull Request antes de merge na branch padrao.
- [ ] Exigir pelo menos 1 aprovacao antes do merge.
- [ ] Bloquear force push na branch padrao.
- [ ] Bloquear delecao da branch padrao.
- [ ] Confirmar que arquivos com secrets ou dados sensiveis estao ignorados.
- [ ] Criar `.env.example`, se o projeto usar variaveis de ambiente.

Para aplicar a ruleset padrao via terminal:

```bash
scripts/proteger-branch-padrao.sh GovHub-br nome-do-repositorio
```

Depois de rodar o script, confira em `Settings > Rules > Rulesets` se a ruleset
`protect default branch` esta ativa.

Detalhes da configuracao ficam em [protecao da branch padrao](protecao-branch-padrao.md).

## Colaboracao

- [ ] Confirmar que os templates de issue e Pull Request fazem sentido para o projeto.
- [ ] Definir labels iniciais, se necessario.
- [ ] Documentar comandos de setup, teste e execucao.
- [ ] Registrar dependencias externas e configuracoes necessarias.
