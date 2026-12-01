# TMS Scripter - Constantes e variáveis globais

Exemplo VCL simples, inspirado no `ScripterScriptFiles`: três campos, um botão **Executar** e um editor `TIDEMemo`. O script acessa constantes e variáveis globais reais do Delphi, sem parâmetros ou retorno de função.

## Executar

1. Abra `ScripterGlobals.dproj` no Delphi com o TMS Scripter instalado.
2. Compile para Win32 ou Win64 e execute.
3. Mantenha a compra de **R$ 400,00** e clique em **Executar**: desconto de **R$ 40,00** e valor final de **R$ 360,00**.
4. Experimente **R$ 200,00**: desconto de **R$ 0,00** e valor final de **R$ 200,00**.
5. Edite o script e execute novamente para alterar o cálculo sem recompilar o aplicativo. A edição fica apenas em memória.

## Constantes com AddConstant

As constantes são declaradas no Delphi e registradas uma única vez na criação da tela:

```pascal
const
  PERCENTUAL_DESCONTO = 10;
  VALOR_MINIMO_COMPRA = 300.00;

// Em RegistrarGlobais:
IDEScripter1.AddConstant('PERCENTUAL_DESCONTO', PERCENTUAL_DESCONTO);
IDEScripter1.AddConstant('VALOR_MINIMO_COMPRA', VALOR_MINIMO_COMPRA);
```

O primeiro argumento é o nome disponível no script; o segundo é o valor da constante Delphi. O script pode ler essas constantes, mas tentar atribuir um novo valor a elas gera erro de compilação.

## Variáveis com DefineProp

`ValorCompra`, `Desconto` e `ValorFinal` são variáveis globais `Double`, declaradas fora da classe do formulário. Cada uma é exposta por `DefineProp`, com um método de leitura e outro de escrita:

```pascal
IDEScripter1.DefineProp('ValorCompra', tkFloat, Self.GetValorCompra, Self.SetValorCompra);

procedure TMainView.GetValorCompra(AMachine: TatVirtualMachine);
begin
  AMachine.ReturnOutputArg(ValorCompra);
end;

procedure TMainView.SetValorCompra(AMachine: TatVirtualMachine);
begin
  ValorCompra := AMachine.GetInputArgAsFloat(0);
end;
```

O getter devolve o valor atual ao script. O setter recebe o valor atribuído pelo script no argumento de índice `0` e o grava na variável Delphi. O mesmo padrão é usado para `Desconto` e `ValorFinal`.

## Script inicial

O código está no `.dfm`, na propriedade `Lines` do editor:

```pascal
begin
  Desconto := 0;

  if ValorCompra >= VALOR_MINIMO_COMPRA then
    Desconto := ValorCompra * PERCENTUAL_DESCONTO / 100;

  ValorFinal := ValorCompra - Desconto;
end;
```

O botão grava o valor do campo em `ValorCompra`, zera os resultados globais e executa o conteúdo do editor com `IDEScripter1.Execute`. Depois, lê `Desconto` e `ValorFinal` diretamente das variáveis Delphi para preencher os campos.

Para observar também a escrita em `ValorCompra`, acrescente esta linha no início do script, logo após `begin`:

```pascal
ValorCompra := ValorCompra + 100;
```

Com a compra inicial de R$ 400,00, os campos passarão a mostrar R$ 500,00, R$ 50,00 de desconto e R$ 450,00 de valor final.

## Compilar

O projeto usa `%LOCALAPPDATA%\TMS Setup\Products\tms.biz.scripter`. Ajuste `TMSScripterDir` no `.dproj` se a instalação estiver em outra pasta.

Em um prompt configurado com `rsvars.bat`:

```bat
msbuild ScripterGlobals.dproj /t:Build /p:Config=Debug /p:Platform=Win32
msbuild ScripterGlobals.dproj /t:Build /p:Config=Debug /p:Platform=Win64
```

Referência: [registro de constantes e acesso a variáveis globais na documentação do TMS Scripter](https://doc.tmssoftware.com/biz/scripter/guide/extending.html#accessing-delphi-functions-variables-and-constants).
