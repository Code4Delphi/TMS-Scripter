# TMS Scripter - Chamando funções e procedimentos regulares

Exemplo VCL simples com dois campos, um botão **Executar**, um editor `TIDEMemo` e uma área de resultado. O script chama uma função e um procedimento regulares do Delphi, registrados diretamente no Scripter com `DefineMethod`.

## Executar

1. Abra `ScripterRegularRoutines.dproj` no Delphi com o TMS Scripter instalado.
2. Compile e execute. Mantenha a compra de **$ 400,00** e o desconto de **10%**.
3. Clique em **Executar**. O resultado mostrará **Desconto: $ 40,00** e **Valor final: $ 360,00**.
4. Mude o percentual para **20** e execute novamente: desconto de **$ 80,00** e valor final de **$ 320,00**.
5. Edite o script para mudar as chamadas e as mensagens sem recompilar o aplicativo. A edição fica apenas em memória.

## Rotinas Delphi

As rotinas estão em `Src\Sales.Routines.pas`, fora de qualquer classe e sem depender do TMS Scripter:

```pascal
function CalcularDesconto(AValorCompra, APercentual: Double): Double;
procedure RegistrarMensagem(ADestino: TStrings; const AMensagem: string);
```

`CalcularDesconto` recebe dois números e retorna o valor do desconto. A função valida que a compra não seja negativa e que o percentual esteja entre 0 e 100.

`RegistrarMensagem` acrescenta uma mensagem ao `TStrings` informado e não retorna valor. O adaptador fornece `mmResultado.Lines` como destino; no script, basta passar a mensagem.

## Registro com DefineMethod

Na criação da tela, as rotinas são registradas uma única vez:

```pascal
IDEScripter1.DefineMethod('CalcularDesconto', 2, tkFloat, nil, Self.CalcularDescontoProc);
IDEScripter1.DefineMethod('RegistrarMensagem', 1, tkNone, nil, Self.RegistrarMensagemProc);
```

Os argumentos indicam o nome no script, a quantidade de parâmetros, o tipo de retorno, a classe do retorno e o método adaptador. `tkFloat` indica retorno numérico; `tkNone` indica um procedimento, sem retorno. A classe é `nil` porque não há retorno de objeto.

O adaptador da função lê os parâmetros pelos índices `0` e `1`, chama a função Delphi e devolve o resultado:

```pascal
var LValorCompra := AMachine.GetInputArgAsFloat(0);
var LPercentual := AMachine.GetInputArgAsFloat(1);
var LDesconto := Sales.Routines.CalcularDesconto(LValorCompra, LPercentual);
AMachine.ReturnOutputArg(LDesconto);
```

O adaptador do procedimento lê a mensagem e chama a rotina Delphi. Ele não usa `ReturnOutputArg`:

```pascal
var LMensagem := AMachine.GetInputArgAsString(0);
Sales.Routines.RegistrarMensagem(mmResultado.Lines, LMensagem);
```

## Script inicial

O código inicial fica no `.dfm`, na propriedade `Lines` do editor:

```pascal
procedure ProcessarCompra(AValorCompra, APercentual);
var
  LDesconto: Double;
begin
  LDesconto := CalcularDesconto(AValorCompra, APercentual);

  RegistrarMensagem('Desconto: $ ' + FormatFloat('0.00', LDesconto));
  RegistrarMensagem('Valor final: $ ' +
    FormatFloat('0.00', AValorCompra - LDesconto));
end;
```

O botão compila o editor e chama `ProcessarCompra` com os valores dos campos:

```pascal
IDEScripter1.SourceCode := mmScript.Lines;
IDEScripter1.Compile;
IDEScripter1.ExecuteSubroutine('ProcessarCompra', [LValorCompra, LPercentual]);
```

O fluxo é: **Delphi chama o script → script chama a função Delphi → script chama o procedimento Delphi → mensagens aparecem na tela**. Os métodos `CalcularDescontoProc` e `RegistrarMensagemProc` fazem a adaptação; as rotinas de negócio continuam sendo funções e procedimentos comuns.

## Compilar

O projeto usa `%LOCALAPPDATA%\TMS Setup\Products\tms.biz.scripter`. Ajuste `TMSScripterDir` no `.dproj` se a instalação estiver em outra pasta.

Em um prompt configurado com `rsvars.bat`:

```bat
msbuild ScripterRegularRoutines.dproj /t:Build /p:Config=Debug /p:Platform=Win32
```

Referência: [Calling regular functions and procedures na documentação do TMS Scripter](https://doc.tmssoftware.com/biz/scripter/guide/extending.html#calling-regular-functions-and-procedures).
