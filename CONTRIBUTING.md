# Como contribuir

> **English:** Contributions are welcome! Fork the repo, create a branch, and open a pull request
> against `main`. Every PR needs the CI build to pass and an approval from the maintainer.
> Code is GPL-2.0+, artwork is CC BY-SA 4.0. Issues and PRs in English are fine.

Obrigado pelo interesse no Veredas! Toda ajuda é bem-vinda: correções, arte, ajustes nos
padrões do Trinity, documentação e testes em máquinas reais.

## Fluxo

1. Para mudanças grandes (novo pacote, troca de tema, novos apps no meta-pacote), abra uma
   **issue** antes para conversarmos.
2. Faça um **fork** e crie uma branch a partir da `main` (`git switch -c minha-mudanca`).
3. Faça a mudança, compile e teste (veja abaixo).
4. Abra um **pull request** para a `main` preenchendo o modelo.
5. O CI compila os pacotes. O PR precisa do CI verde e da **aprovação do mantenedor**
   (`@robsonpedroso`) antes do merge. Comentários de revisão precisam ser resolvidos.
6. O merge é feito por **squash** (um commit por PR), então capriche no título do PR.

A `main` é protegida: ninguém faz push direto, tudo entra por pull request.

## Compilar e testar

Em Linux ou WSL2 (Ubuntu 24.04):

```bash
sudo apt install build-essential dpkg-dev debhelper librsvg2-bin fakeroot lintian
bash build-debs.sh            # gera out/*.deb
```

Para testar de verdade, use uma VM ou máquina com Ubuntu 24.04 e o
[repositório do Trinity](https://wiki.trinitydesktop.org/DEB_Archive_Mirrors):

```bash
sudo apt install ./out/*.deb
```

Saia e entre de novo na sessão (ou reinicie, para TDM e Plymouth).

## Boas práticas

- Mantenha o PR focado em um assunto só.
- Ao mudar a versão de um pacote, atualize o `debian/changelog` correspondente.
- Mudanças visuais: inclua screenshots de antes/depois no PR.
- Arquivos de texto com fim de linha LF (o `.gitattributes` já cuida disso).

## Licenças

Ao contribuir, você concorda que sua contribuição seja distribuída sob as licenças do projeto:

- **Código, scripts e configurações:** GPL-2.0 ou posterior ([LICENSE](LICENSE))
- **Arte (imagens, temas, papéis de parede):** CC BY-SA 4.0 ([LICENSE-ARTWORK](LICENSE-ARTWORK))

Só envie arte de sua autoria ou com licença compatível, e informe a fonte no PR.

## Conduta

Este projeto segue o [Código de Conduta](CODE_OF_CONDUCT.md). Problemas de segurança:
veja [SECURITY.md](SECURITY.md).
