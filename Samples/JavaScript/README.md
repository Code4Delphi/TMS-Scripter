# JavaScript

Exemplo VCL dedicado ao JavaScript do TMS Scripter. Abra `ScripterJavaScript.dproj`, compile para **Win32** e clique em **Executar JavaScript**. Requer TMS Scripter 9 com suporte a JavaScript, como o exemplo Languages.

O script fica no `TScrMemo` do formulário, com destaque de sintaxe JavaScript, e pode ser alterado antes de cada execução. Todos os componentes estão no `.dfm`.

## O que observar

Uma única função, `ExecutarExemplo(text)`, demonstra cada recurso:

1. **Parâmetro e retorno:** o Delphi passa `edtNumero.Text` para `ExecuteSubroutineAsVariant` e mostra o valor de `return total` em `edtRetorno`.
2. **Try/catch:** `StrToInt(text)` converte o parâmetro dentro do script. Com `abc`, o `catch` mostra `LastExceptionMessage`, usa zero e continua a execução.
3. **Constante do Delphi:** `AddConstant` expõe `MULTIPLICADOR = 2`; o script calcula `value * MULTIPLICADOR`.
4. **If e operadores:** `if (count > 0 && total > 10)` demonstra comparação e E lógico, com `else` para o outro resultado.
5. **Componente:** `AddComponent(edtResultadoScript)` permite que o JavaScript escreva diretamente em `edtResultadoScript.Text`.
6. **For:** `for (var i = 0; i < 10; i++) sum += i;` soma de 0 a 9 e acrescenta `Soma: 45` ao texto do componente.
7. **Variável global do Delphi:** `DefineProp` usa getter e setter para compartilhar `TotalGlobal`. O script lê e escreve com `TotalGlobal += sum`; o Delphi exibe o valor atualizado. Ela começa em zero e persiste entre cliques, até fechar o aplicativo.

## Experimente

| Entrada | Retorno ao Delphi | Texto escrito pelo script |
| --- | --- | --- |
| `10` | `20` | `Condicao atendida \| Soma: 45` |
| `5` | `10` | `Condicao nao atendida \| Soma: 45` |
| `0` | `0` | `Condicao nao atendida \| Soma: 45` |
| `abc` | `0`, após fechar a mensagem do catch | `Condicao nao atendida \| Soma: 45` |

`TotalGlobal` aumenta 45 em cada execução concluída, inclusive quando a conversão é tratada pelo `catch`: 45, 90, 135...

## Particularidades do TMS Scripter

O `catch` não recebe parâmetro: use `LastExceptionMessage`. Para concatenar um número com texto, use conversão explícita, como `IntToStr(sum)`. São características do motor TMS Scripter; a sintaxe e as conversões diferem do JavaScript dos navegadores.

Referência: [JavaScript language reference — TMS Scripter](https://doc.tmssoftware.com/biz/scripter/guide/javascript.html).
