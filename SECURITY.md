# Política de segurança

> **English:** Please report security issues privately through GitHub's
> [private vulnerability reporting](https://github.com/robsonpedroso/veredas-tde/security/advisories/new),
> not in public issues.

## Versões suportadas

Só a versão mais recente dos pacotes (branch `main`) recebe correções.

## Como reportar

**Não abra issue pública** para falhas de segurança. Use o
[relato privado de vulnerabilidade](https://github.com/robsonpedroso/veredas-tde/security/advisories/new)
do GitHub (aba *Security* → *Report a vulnerability*).

Inclua o pacote afetado, como reproduzir e o impacto. Você receberá uma resposta assim que
possível; depois da correção, o relato pode ser publicado com o devido crédito.

Exemplos relevantes: scripts de manutenção (`postinst`, `prerm`...) que alterem permissões ou
arquivos de forma insegura, configurações padrão que exponham o sistema.
