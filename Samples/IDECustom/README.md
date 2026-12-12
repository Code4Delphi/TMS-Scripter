# IDE personalizada da Code4Delphi

Este exemplo VCL usa o `TIDEEngine` e o `TIDEScripter` para editar formulários e código lado a lado. O botão **Open test project** carrega uma cópia em memória do projeto **DemoBoasVindas**.

## Executar a demonstração

1. Abra [ScripterCustomIDE.dproj](ScripterCustomIDE.dproj) no Delphi 12 com o TMS Scripter instalado. O projeto também está no [grupo de exemplos](../ScripterSamplesGroup.groupproj).
2. Compile para **Win32** e execute o aplicativo. A compilação copia os três arquivos de [Scripts](Scripts/) para `Bin\Win32\Scripts`, junto ao executável.
3. Na IDE da Code4Delphi, clique em **Open test project** e pressione **F9**. A unidade [Principal.psc](Scripts/Principal.psc) abre o formulário [BoasVindas.sfm](Scripts/BoasVindas.sfm).
4. Digite **Cesar** no campo **Name** e clique em **Play**. A mensagem esperada é “Hi, Cesar! Welcome”.
5. Feche o formulário da demonstração. Na aba **BoasVindas**, altere a saudação em [BoasVindas.psc](Scripts/BoasVindas.psc) e pressione **F9** novamente para testar a edição.

## Configurar a tela

Desmarque uma opção do rodapé para ocultar e desabilitar a área correspondente. Ao marcar de novo, a área volta com o conteúdo em edição. O rodapé continua disponível mesmo com todas as opções desmarcadas.

| Opção | Componente | Uso |
| --- | --- | --- |
| Código | `TIDEMemo` | Editar a unidade ativa e marcar pontos de parada. |
| Designer | `TIDEFormDesignControl` | Posicionar e redimensionar os controles do formulário. |
| Inspetor | `TIDEInspector` | Editar propriedades e eventos do componente selecionado. |
| Seletor | `TIDEComponentComboBox` | Escolher um componente pelo nome. |
| Paleta | `TIDEPaletteButtons` | Adicionar componentes ao formulário. |
| Observações | `TIDEWatchListView` | Conferir o valor de expressões durante a depuração. |
| Abas de arquivos | `TTabControl` | Alternar entre as unidades do projeto. |

Arraste o `TSplitter` para ajustar a largura do editor e do Designer. Ao selecionar **Principal**, que contém apenas código, o Designer fica oculto e a opção no rodapé mantém seu estado. Volte a **BoasVindas** para recuperar a divisão anterior. O aplicativo usa as configurações iniciais do formulário a cada execução.

## Depurar o clique em Play

1. Em **BoasVindas**, posicione o cursor na linha de `ShowMessage` em `btnPlayClick` e pressione **F5**.
2. Marque **Watch list** no rodapé, pressione **Ctrl+F5** e adicione a expressão `edtName.Text`.
3. Execute com **F9**, digite outro nome e clique em **Play**.
4. Na pausa, confira o nome em **Watch list**. Pressione **F9** para continuar ou **Ctrl+F2** para interromper.

Para avançar uma linha, use **F8**. Para entrar em uma rotina do script, use **F7**. **F5** na mesma linha remove o ponto de parada.

## Gerenciar projetos

**Novo projeto** cria uma unidade principal e um formulário. **Nova unit** e **Novo formulário** adicionam arquivos ao projeto atual. O TMS Scripter permite escolher Pascal, Basic ou JavaScript.

Use **Salvar** (**Ctrl+S**) para gravar o projeto. No primeiro salvamento, escolha uma pasta livre para o conjunto. O arquivo `.ssproj` referencia as unidades (`.psc`, `.bsc` ou `.jsc`) e cada formulário tem um arquivo `.sfm`. Mantenha esses arquivos juntos ao mover o projeto. Para retomar o trabalho, use **Abrir** (**Ctrl+O**) e selecione o `.ssproj`.

O salvamento fica desabilitado durante a execução de código e nas pausas do depurador. Ao abrir ou criar outro projeto ou fechar a IDE com alterações pendentes, escolha entre salvar, descartar ou cancelar a operação.

Os vínculos dos componentes estão no [formulário principal](Src/Main.View.dfm). A [unit principal](Src/Main.View.pas) reúne o controle das áreas, os comandos do projeto e a integração com o depurador.
