# TMS Scripter - Scripts Pascal, Basic e JavaScript no Delphi

**TMS Scripter é um motor de script** para aplicações Delphi. Ele **executa scripts dentro do seu aplicativo** em tempo de execução e lhes **dá acesso aos objetos, classes e funções** que você escolhe expor. Também **inclui um IDE** que você pode incorporar no seu aplicativo, com um editor de código, um designer de formulários e um depurador, para que seus usuários possam escrever e testar seus scripts onde os usarem.

Ele suporta scripts em sintaxe **Pascal, Básica e Javascript**.

Imagine **mudar o comportamento** da sua aplicação **sem precisar recompilar** o projeto! **É um programa dentro de um programa**.

Automatize tarefas e **personalize regras de negócio** sem recompilar o projeto.

## Vídeos de demonstração
- [TMS Scripter #01 - Execute Scripts Dentro do seu Sistema Delphi e Reprograme sem Recompilar](https://www.youtube.com/watch?v=uRqc9_hjzn4&list=PLJMTALPbC9oA)
- [TMS Scripter #02 - Parâmetros, Retornos e Acesso a Componentes e Funções Delphi](https://www.youtube.com/watch?v=X0P-4joUEx4&list=PLJMTALPbC9oA)
- [TMS Scripter #03 - Persistência de Scripts, Compartilhamento de Constantes, Variáveis e Métodos](https://www.youtube.com/watch?v=pBrxI0pjPnc&list=PLJMTALPbC9oA)
- [TMS Scripter #04 - Pascal, JavaScript e Basic no Mesmo Aplicativo Delphi](https://www.youtube.com/watch?v=kN0ko1ovb94&list=PLJMTALPbC9oA)
- [TMS Scripter #05 - DataSet e Registro de Bibliotecas Prontas e Personalizadas](https://www.youtube.com/watch?v=u7nRuHRdgQ8&list=PLJMTALPbC9oA)
- [TMS Scripter #06 - Crie sua IDE para Delphi, JavaScript e Basic com Editor, Designer e Depurador](https://www.youtube.com/watch?v=tI_9IsoOGyo&list=PLJMTALPbC9oA)
- [Crie Relatórios Personalizados sem Recompilar a Aplicação - TMS Scripter #07](https://www.youtube.com/watch?v=Tl8jXzbIFw0&list=PLJMTALPbC9oA)

## Exemplos

- [Simple](Samples/Simple/): execução de scripts e acesso aos componentes da tela
- [ShippingCalculator](Samples/ShippingCalculator/): cálculo de frete com um parâmetro, um retorno e edição da regra em memória, sem recompilar
- [Functions](Samples/Functions/): função com o tipo de cliente como parâmetro e retorno do percentual de desconto para um TEdit
- [ObjectParameters](Samples/ObjectParameters/): objeto `TClient` como parâmetro, leitura de propriedades no script e retorno do percentual de desconto
- [BusinessRules](Samples/BusinessRules/): regras de desconto com parâmetros, retorno, arquivos externos e depuração na IDE, sem recompilar o aplicativo
- [CustomReports](Samples/CustomReports/): relatório de vendas em texto com título e comissão personalizados por script, sem recompilar o aplicativo
- [ReportsCustom](Samples/ReportsCustom/): relatórios CSV com TMS Scripter, FireDAC e SQLite, com colunas calculadas, agrupamentos e totais
- [ScriptFiles](Samples/ScriptFiles/): dois arquivos `.psc` com políticas de desconto, edição com `TIDEMemo` e botões para carregar e salvar cada script
- [CustomIDE](Samples/CustomIDE/) inclui editor e designer lado a lado, sete áreas configuráveis, gerenciamento de projetos, depuração e os componentes `TfrxReport` e `TfrxDBDataset`. Requer FastReport VCL.
- [Globals](Samples/Globals/): constantes Delphi com `AddConstant` e variáveis globais com `DefineProp`, leitura e escrita pelo script em uma tela simples
- [RegularRoutines](Samples/RegularRoutines/): chamada de funções e procedimentos regulares do Delphi pelo script, com `DefineMethod`, parâmetros e retorno
- [MyLib](Samples/MyLib/): biblioteca própria `TMyLibrary`, disponibilizada ao script por uma única chamada de `AddLibrary`
- [Languages](Samples/Languages/): a mesma função de soma em Pascal, Basic e JavaScript, com dois parâmetros, mensagem e retorno em três abas
- [JavaScript](Samples/JavaScript/): exemplo exclusivo em JavaScript com parâmetro e retorno, acesso a um TEdit, constante e variável global do Delphi, if com operadores, for e try/catch
- [Dataset](Samples/Dataset/): sete vendas em um TFDMemTable, grid à esquerda e script Pascal que mostra o cliente e o total da venda selecionada

### Demos oficiais

Os demos oficiais instalados com o TMS Scripter podem ser consultados como fonte de informação e referência para o desenvolvimento dos exemplos:

```text
C:\Users\NOME-DO-USUARIO\AppData\Local\TMS Setup\Products\tms.biz.scripter\demos
```

## 🏷️ Cupom de desconto
- Use este cupom exclusivo e tenha 30% de desconto em qualquer produto da TMS:
```
2026Code4Delphi30
```

## Links úteis
|[Página do TMS Scripter](https://www.tmssoftware.com/site/scriptstudiopro.asp)|[Documentação](https://doc.tmssoftware.com/biz/scripter/guide/index.html)|
|--|--|

## Cross Language Scripts
Permite criar projetos de script em tempo de execução com múltiplos scripts multilíngues **Pascal**, **Basic** e **JavaScript**

## Cross Platform
Suporte para uso multiplataforma: **Win32**, **Win64**, **macOS**, **iOS** and **Android**

## Screenshots

<img width="857" height="523" alt="image" src="https://github.com/user-attachments/assets/e2552d54-ded5-4a92-b534-d34caff0fa5a" />

<br>

## 📞 Contatos
[![Course](https://img.shields.io/badge/Course-Delphi-F00?logo=delphi)](https://code4delphi.github.io/ia-devs-delphi-lazarus/)
[![Telegram](https://img.shields.io/badge/Telegram-Join-blue?logo=telegram)](https://t.me/Code4Delphi)
[![YouTube](https://img.shields.io/badge/YouTube-Join-red?logo=youtube&logoColor=red)](https://www.youtube.com/@code4delphi)
[![Instagram](https://img.shields.io/badge/Intagram-Follow-red?logo=instagram&logoColor=pink)](https://www.instagram.com/code4delphi/)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue)](https://www.linkedin.com/in/cesar-cardoso-dev)
[![Blog](https://img.shields.io/badge/Blog-Code4Delphi-F00?logo=delphi)](https://code4delphi.com.br/blog/)
[![E-mail](https://img.shields.io/badge/E--mail-Send-yellowgreen?logo=maildotru&logoColor=yellowgreen)](mailto:contato@code4delphi.com.br)


