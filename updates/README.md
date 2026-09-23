# Atualizar as skills

[Voltar ao Frontcraft](../README.md) · [Guia de uso](../guias/operations.md)

A atualização é opcional. `update-all.ps1` prepara downloads para revisão:
**não substitui skills ativas e não altera nenhum inventário automaticamente.**

## O que fica nesta pasta

| Arquivo ou pasta | Finalidade |
|---|---|
| `update-all.ps1` | Prévia e download de candidatos |
| `skills-lock.json` | Origens, caminhos e adaptações das skills instaladas |
| `_downloads/` | Downloads separados por execução; criada somente ao baixar |

O inventário de licenças fica em
[`LICENSES/licenses-lock.json`](../LICENSES/licenses-lock.json).
Os campos `folder` das skills e `licenseFile` das licenças são relativos à
raiz da biblioteca, não à pasta onde cada inventário está guardado.

## Requisitos

- PowerShell para executar o script. O fluxo foi verificado em Windows.
- Git e acesso ao GitHub somente para baixar candidatos.
- Permissão de escrita na biblioteca para salvar downloads.

Mantenha `updates/` dentro da instalação completa do Frontcraft. O script
localiza a biblioteca pelo próprio caminho, mesmo que o terminal esteja em
outro diretório ou a instalação tenha outro nome.

## Comandos

Execute na raiz da biblioteca:

```powershell
# Prévia: sem rede e sem escrita.
.\updates\update-all.ps1

# Prévia de uma skill.
.\updates\update-all.ps1 -Skill vue-best-practices

# Baixa uma skill para revisão, sem instalar.
.\updates\update-all.ps1 -Download -Skill vue-best-practices

# Baixa candidatos de todas as skills externas elegíveis.
.\updates\update-all.ps1 -Download
```

O parâmetro `-Skill` aceita um ou mais nomes registrados em `skills-lock.json`.
Skills locais ou marcadas como `manual-local-adaptation`, incluindo a adaptação
Impeccable, são preservadas; suas atualizações precisam ser revisadas manualmente.

## Onde ficam os downloads

Cada execução com `-Download` cria
`updates/_downloads/<identificador-unico>/`. A pasta contém clones das origens
e arquivos `<skill>.review.json` com commit, caminhos, hash do candidato e estado
`pending-review`.

Esses arquivos são candidatos, não versões aprovadas ou instaladas. Uma falha
pode deixar downloads parciais; leia os avisos. A execução termina com erro se
algum candidato falhar. Nenhum resultado é aplicado automaticamente.

## Revisar e aplicar

1. Compare a pasta completa da skill, suas referências, assets e adaptações locais.
2. Confira a licença e os créditos da versão recebida. Preserve avisos e textos
   aplicáveis ao redistribuir.
3. Aplique somente as mudanças revisadas e autorizadas na skill ativa. Não copie
   o clone inteiro sobre a biblioteca nem descarte customizações locais.
4. Atualize manualmente `updates/skills-lock.json` com os dados locais pertinentes.
   Se a origem, licença ou atribuições mudarem, revise também
   `LICENSES/licenses-lock.json` e os textos em `LICENSES/`.
5. Confira links e os [casos de eval afetados](../guias/evals.md). Uma revisão
   estática não comprova comportamento executado.

Não substitua hashes de origem por hashes locais: cada campo mantém sua finalidade.

## Limpar os downloads

A pasta `_downloads/` não é apagada automaticamente e está ignorada pelo Git.
Após revisar ou aplicar o que precisa, você pode excluir a subpasta daquela
execução. Isso remove os downloads e metadados de revisão, não as skills ativas.

Não inclua `updates/_downloads/` no pacote de distribuição. O `.gitignore`
não exclui arquivos ao montar um ZIP manualmente.
