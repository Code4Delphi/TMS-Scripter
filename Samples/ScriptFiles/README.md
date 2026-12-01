# TMS Scripter — Scripts em arquivos

Exemplo VCL simples com um editor **TIDEMemo** e dois arquivos Pascal que calculam o desconto de uma compra. Ambos recebem o mesmo parâmetro e retornam o valor do desconto em reais. O Delphi calcula e exibe o valor final.

- `script-01.psc`: 5% de desconto para compras a partir de R$ 500.
- `script-02.psc`: 10% de desconto para compras a partir de R$ 300.

## Executar

1. Abra `ScripterScriptFiles.dproj` no Delphi 12 com o TMS Scripter instalado.
2. Compile para Win32 ou Win64 e execute. O script 1 é carregado inicialmente.
3. Mantenha a compra de R$ 400,00 e clique em **Executar**: desconto de R$ 0,00 e valor final de R$ 400,00.
4. Clique em **Carregar script 2** e depois em **Executar**: desconto de R$ 40,00 e valor final de R$ 360,00.
5. Altere o percentual ou o limite no editor e execute novamente, sem recompilar o Delphi.
6. Clique em **Salvar script 1** ou **Salvar script 2**, conforme o arquivo carregado, para manter a alteração.

| Compra | Desconto do script 1 | Valor final do script 1 | Desconto do script 2 | Valor final do script 2 |
| --- | --- | --- | --- | --- |
| R$ 300,00 | R$ 0,00 | R$ 300,00 | R$ 30,00 | R$ 270,00 |
| R$ 400,00 | R$ 0,00 | R$ 400,00 | R$ 40,00 | R$ 360,00 |
| R$ 500,00 | R$ 25,00 | R$ 475,00 | R$ 50,00 | R$ 450,00 |

## Carregar e salvar

Os botões de carregar e salvar usam `Tag = 1` ou `Tag = 2` para identificar o arquivo. Cada botão de salvar fica habilitado somente para o script carregado. Ao trocar de script ou fechar a tela com alterações, é possível salvar, descartar ou cancelar.

O caminho é relativo à pasta do executável, independentemente do diretório de trabalho:

```text
Bin\Win32\
  ScripterScriptFiles.exe
  Scripts\
    script-01.psc
    script-02.psc
```

Para Win64, a pasta é `Bin\Win64`. A compilação copia os scripts iniciais apenas quando ainda não existem na pasta de saída, preservando as alterações salvas pelo aplicativo. Os arquivos de `Scripts` junto ao projeto servem como exemplos iniciais.

O carregamento e a gravação usam UTF-8:

```pascal
LCodigo.LoadFromFile(Self.NomeArquivo(ANumero), TEncoding.UTF8);
memoScript.Lines.Assign(LCodigo);

memoScript.Lines.SaveToFile(Self.NomeArquivo(ANumero), TEncoding.UTF8);
```

## Executar o código do editor

```pascal
IDEScripter1.SourceCode := memoScript.Lines;
IDEScripter1.Compile;
var LRetorno := IDEScripter1.ExecuteSubroutineAsVariant('CalcularDesconto', [LValorCompra]);
```

O script retorna um desconto entre zero e o valor da compra. Os valores são arredondados para duas casas decimais no Delphi. O campo de entrada usa o formato brasileiro, por exemplo `400,00`.

O projeto usa a instalação padrão do TMS Setup em `%LOCALAPPDATA%\TMS Setup\Products\tms.biz.scripter`. Para outra instalação, ajuste `TMSScripterDir` no `.dproj` ou passe `/p:TMSScripterDir="C:\caminho\tms.biz.scripter"` ao MSBuild.

Referência: [chamada de funções e passagem de parâmetros na documentação do TMS Scripter](https://doc.tmssoftware.com/biz/scripter/guide/scripter.html).
