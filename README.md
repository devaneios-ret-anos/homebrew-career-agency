# Career Agency no Homebrew (Mac e Linux)

Instala o comando `career-agency`, que baixa e instala a Career Agency.

```bash
brew install devaneios-ret-anos/career-agency/career-agency
career-agency
```

Na primeira vez, o `career-agency`:

1. entra na sua conta do GitHub pelo navegador (o repositório da agência é
   privado: aceite antes o convite que você recebeu);
2. baixa a agência para `~/career_agency`;
3. abre a janela do instalador no navegador (Python, Docker, IA local,
   bibliotecas, banco, senha do painel e o programa no menu).

Depois disso, o mesmo `career-agency` abre o painel.

| Comando | O que faz |
|---|---|
| `career-agency` | instala na primeira vez; depois abre o painel |
| `career-agency instalar` | roda o instalador de novo |
| `career-agency atualizar` | baixa a versão nova da agência e roda o instalador |
| `career-agency abrir` | abre o painel |
| `career-agency pasta` | mostra onde a agência está |
| `career-agency ajuda` | mostra a ajuda |

- Não use `sudo`. O instalador pede a senha do computador quando precisa.
- `brew upgrade career-agency` atualiza só o comando. Para atualizar a
  agência, use `career-agency atualizar`.
- `brew uninstall career-agency` tira só o comando: a pasta
  `~/career_agency` e os seus dados ficam no computador.

Este repositório tem só a receita do Homebrew e o comando, sem a agência e sem
dados de ninguém.
