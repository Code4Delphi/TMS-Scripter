# TMS Scripter - Pascal, Basic e JavaScript

Exemplo VCL simples para comparar a mesma função nas três linguagens. A função `SumValues` recebe dois valores inteiros, mostra a soma em uma mensagem e retorna o resultado para o Delphi.

1. Abra `ScripterLanguages.dproj` no Delphi com o TMS Scripter 9 ou superior instalado (versão com suporte a JavaScript).
2. Execute o projeto e escolha uma aba: **JavaScript**, **Pascal** ou **Basic**.
3. Mantenha os valores **10** e **20** e clique em **Executar / Run**.
4. O próprio script mostra **Soma / Sum: 30**. Feche a mensagem para ver **30** no campo **Retorno / Return value**.
5. Repita nas outras abas. Você também pode alterar os valores e editar os scripts sem recompilar o aplicativo.

O `TPageControl` contém três `TScrMemo`: `mmJavascript`, `mmPascal` e `mmBasic`, cada um com seu script e seu realce de sintaxe configurados no `.dfm`. Os captions da tela estão em português e inglês.

Um único `TatScripter` executa a linguagem escolhida. O método `ExecuteScript` remove o script anterior, cria o script com `AddScript(ALanguage)`, define `CurrentScript`, compila as linhas do editor e chama:

```pascal
var LResult := atScripter1.ExecuteSubroutineAsVariant('SumValues', [LValue1, LValue2]);
edtResult.Text := VarToStr(LResult);
```

No Pascal, o retorno é atribuído a `Result`. No Basic, ele é atribuído ao nome da função, `SumValues`. No JavaScript, ele é devolvido com `return`. Os três scripts usam `ShowMessage` para mostrar a soma antes de retornar.

Referências oficiais: [execução e chamadas de funções](https://doc.tmssoftware.com/biz/scripter/guide/scripter.html), [sintaxe Basic](https://doc.tmssoftware.com/biz/scripter/guide/basic.html) e [sintaxe JavaScript](https://doc.tmssoftware.com/biz/scripter/guide/javascript.html).

O projeto usa a instalação padrão em `%LOCALAPPDATA%\TMS Setup\Products\tms.biz.scripter`. Para outra instalação, ajuste `TMSScripterDir` no `.dproj`.

Em um prompt configurado com `rsvars.bat`, compile com:

```bat
msbuild ScripterLanguages.dproj /t:Build /p:Config=Debug /p:Platform=Win32
msbuild ScripterLanguages.dproj /t:Build /p:Config=Debug /p:Platform=Win64
```
