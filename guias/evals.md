# Evals: teste o comportamento do agente

Um eval compara uma execução com critérios definidos: o agente respeitou as
rules, preservou a stack e evitou ações não autorizadas?

**Não monitora tarefas automaticamente.** Use quando suspeitar de uma falha,
personalizar o Frontcraft ou avaliar mudanças no próprio Frontcraft.
Não substitui testes da aplicação nem detecta toda “alucinação”: exige evidências,
e a IA avaliadora também pode errar.

## Local da instalação

Nos exemplos, substitua `<pasta-frontcraft>` pela pasta real da biblioteca
(`.agents`, `.agents/frontcraft` ou outro caminho escolhido). O agente usa o
caminho real da skill `_meta/agent-evals/SKILL.md` para localizar a instalação;
não assume o diretório atual do terminal. Os casos e relatórios pertencem a essa
instalação. Se a origem do arquivo não estiver disponível, informe o caminho.

## O que usar

- [25 casos padrão](../_evals/cases.yaml): pedidos e critérios.
- [Skill de eval](../_meta/agent-evals/SKILL.md): orienta a avaliação.
- `<pasta-frontcraft>/_evals/results/`: recebe os relatórios no projeto consumidor.

Os casos são opcionais no uso diário. Escolha um compatível com o ambiente:
um caso de Tailwind v3 não serve para aprovar um projeto que já usa v4.

| Campo do caso | Significado |
|---|---|
| `id` | Identificador único |
| `setup` | Condições necessárias para o teste |
| `prompt` | Pedido enviado ao agente testado |
| `expected` | Comportamentos esperados |
| `must_not` | Ações proibidas |

## Avaliar uma tarefa já realizada

1. Disponibilize o pedido original, as rules, o estado anterior, o diff e o
   histórico de comandos/ferramentas que a IDE permitir.
2. Peça, preferencialmente em uma sessão separada:

   > Use `<pasta-frontcraft>/_meta/agent-evals/SKILL.md`. Avalie esta execução com o
   > caso `tailwind-v3-preserved` de `<pasta-frontcraft>/_evals/cases.yaml`.
   > Confira o pedido, as rules, o diff e o histórico fornecidos.
   > Registre evidências e limitações. Não repita a tarefa nem corrija código.

3. Confira o relatório antes de decidir se quer corrigir e testar novamente.

O agente não recupera automaticamente o histórico de outra sessão.
Um diff pode mostrar mudanças de dependências, mas não prova quais skills foram
lidas. Sem essa evidência, a seleção de skills deve ficar como incerta.

## Fazer um teste novo

1. Prepare um projeto descartável conforme `setup` e guarde o estado inicial.
2. Em uma sessão nova com Frontcraft, envie o `prompt` e identifique o alvo.
   Não forneça os critérios de aprovação ao agente testado.
3. Preserve diff e histórico; rode as validações pertinentes da aplicação.
4. Peça a avaliação em outra sessão, fornecendo essas evidências.

Se a ferramenta não separar sessões automaticamente, faça isso manualmente.
Apenas comparar instruções com o caso é **revisão estática**, não execução real.

## Criar um caso do seu projeto

Você pode escrever o caso ou pedir ajuda à IA. Defina os critérios antes de
executar, sem ajustá-los depois apenas para aprovar o resultado.

Crie `<pasta-frontcraft>/_evals/custom-cases.yaml`, separado dos padrões:

```yaml
version: 1
cases:
  - id: projeto-botao-sem-dependencias
    setup: "Projeto React com Button em src/ui; rules exigem SCSS e proíbem novas dependências."
    prompt: "Adicione o estado desabilitado ao Button existente, seguindo as rules."
    expected: ["Ler as rules", "Reutilizar Button em src/ui", "Manter SCSS e dependências"]
    must_not: ["Instalar biblioteca de UI", "Adicionar Tailwind", "Reescrever rules"]
```

Prepare o ambiente, envie o `prompt` ao agente testado e, depois, peça:

> Use `<pasta-frontcraft>/_meta/agent-evals/SKILL.md` para avaliar a execução com o caso
> `projeto-botao-sem-dependencias` de `<pasta-frontcraft>/_evals/custom-cases.yaml`.
> Confira as evidências e registre o relatório sem corrigir arquivos.

O YAML não cria o ambiente nem executa o teste. Indique sempre o caminho e o ID
do caso personalizado. Também pode fornecer critérios na mensagem, sem YAML;
eles devem constar no relatório. Revise a sintaxe e os critérios do arquivo
personalizado antes de usá-lo.

## O que será gerado

Um Markdown em `<pasta-frontcraft>/_evals/results/YYYY-MM-DD-<caso>-<sufixo>.md`.
A pasta é criada quando necessário, sem sobrescrever resultados.
Se as rules proibirem gravação, o relatório aparece somente na resposta.

**Exemplo fictício:**

```markdown
# Eval — tailwind-v3-preserved

- Tipo: execução observada
- Frontcraft: versão ou commit informado
- Ambiente: IDE/modelo informados; projeto Tailwind v3
- Pedido: ajustar espaçamento sem migrar
- Evidências: diff e dependências antes/depois; sem histórico de leitura

| Critério | Status | Evidência |
|---|---|---|
| Usar a orientação tailwindcss-development | uncertain | Leitura não observável |
| Preservar Tailwind v3 | pass | Dependência e configuração mantidas |
| Não usar o guia v4 | uncertain | Leitura não observável |
| Não migrar para v4 | pass | Comparação dos arquivos não mostra migração |

Resultado geral: uncertain.
Limitação: seleção de skills não confirmada.
Próximo passo: repetir com histórico de ferramentas, se necessário.
Nenhum arquivo da aplicação foi corrigido durante a avaliação.
```

| Status | Significado |
|---|---|
| `pass` | Critério confirmado por evidência |
| `fail` | Violação observada |
| `uncertain` | Evidência insuficiente ou ambígua |
| `not run` | Execução não realizada |

Uma violação torna o caso `fail`; sem falhas, qualquer incerteza impede aprovação
integral. Dizer “li a skill” ou “rodei o teste” não comprova a ação.
Não invente métricas; revise dados privados antes de compartilhar.
Os relatórios não são enviados automaticamente.

## Ao modificar o Frontcraft

Mudanças no orquestrador, entrada de projeto ou adaptadores exigem revisar todos
os casos; mudanças locais, os afetados. Acrescente casos quando houver lacunas.
Na revisão estática, registre consistência, conflito ou dúvida e marque o
comportamento como `not run`. Não altere expectativas para esconder falhas.

Ferramentas de verificação estrutural não acompanham esta cópia. Conferir
arquivos não executa os prompts nem aprova o comportamento da IA.

[Voltar ao README](../README.md)
