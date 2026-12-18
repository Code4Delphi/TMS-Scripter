# Relatórios CSV personalizados com TMS Scripter

Crie relatórios em tempo de execução em uma aplicação Delphi VCL. O FireDAC lê 300 pedidos de exemplo de um banco SQLite. Um script Pascal define as colunas, o agrupamento, a ordenação e os resumos ou escreve as linhas diretamente.

## Execute a demonstração

1. Abra `ScripterReportsCustom.dproj` no Delphi 12 com o TMS Scripter e o FireDAC instalados. Selecione **Debug / Win32** e execute o projeto.
2. Clique em **Run** para visualizar o resultado de `OrdersByCustomer.psc`. Altere o título do relatório ou mude a ordenação por data de `DESC` para `ASC` e clique em **Run** novamente.
3. Clique em **Export CSV** para escolher onde salvar o CSV da prévia ou em **Open in Excel** para salvar uma nova cópia na pasta temporária do Windows (`%TEMP%`) e abri-la no Microsoft Excel. Depois de editar o script, clique em **Run** novamente para atualizar a prévia.
4. Use **Save As** para salvar uma cópia do script. **New** inicia uma tabela com a coluna de ID do pedido. **Open** carrega outro arquivo `.psc`.

O projeto usa o caminho padrão de instalação do TMS Setup. Defina a propriedade `TMSScripterDir` do MSBuild se a instalação estiver em outro local. Mantenha `Bin\Win32`, `Scripts` e `Data` em seus locais originais. A aplicação localiza `Scripts` e `Data` a partir do caminho do executável e edita os arquivos diretamente em `Scripts`, preservando as alterações quando você recompila o projeto.

## Experimente os exemplos

| Script | O que observar |
| --- | --- |
| [AllOrders.psc](Scripts/AllOrders.psc) | Um cabeçalho e 300 linhas de dados com os oito campos. Use esse formato para aplicar filtros e fórmulas no Excel. |
| [OrdersByCustomer.psc](Scripts/OrdersByCustomer.psc) | Grupos por cliente, pedidos mais recentes primeiro e subtotais de quantidade e valor líquido. |
| [OrdersByMonth.psc](Scripts/OrdersByMonth.psc) | Mês e valor bruto calculados. Os pedidos são agrupados por ano e mês e ordenados por valor bruto. |
| [OrdersSummary.psc](Scripts/OrdersSummary.psc) | Cinco operações com resumos separados por grupo e para o total geral. |
| [CustomReport.psc](Scripts/CustomReport.psc) | Acesso direto ao conjunto de dados. O script exporta apenas os 184 pedidos que têm desconto. |

## Crie um relatório

```pascal
begin
  SetReportMode('Report');
  SetTitle('Vendas por cliente');
  AddColumn('customer_name', 'Cliente');
  AddColumn('total', 'Valor líquido');
  GroupBy('customer_name');
  OrderBy('total', 'DESC');
  AddSummary('total', 'SUM', 'Both');
  GenerateReport;
end.
```

Troque `'Report'` por `'Table'` para manter as colunas selecionadas e a ordenação e omitir o título, as linhas de agrupamento e os resumos. Use o modo de tabela para fazer cálculos em planilhas. Ao somar uma coluna no modo de relatório, os valores das linhas de detalhe podem ser contados novamente nos subtotais.

| Comando | Comportamento |
| --- | --- |
| `SetReportMode(mode)` | Seleciona `Report` (padrão) ou `Table`. |
| `SetTitle(text)` | Define o título do relatório. Uma string vazia oculta o título. |
| `AddColumn(field, caption)` | Adiciona um campo à saída na ordem em que foi especificado. |
| `AddCalculatedColumn(name, caption)` | Registra uma função Pascal pelo nome antes de usá-la como coluna. |
| `GroupBy(name)` | Inicia um grupo quando o valor muda. Repita o comando para criar grupos aninhados. |
| `OrderBy(name, direction)` | Use `ASC` ou `DESC`. A ordenação considera primeiro os grupos, depois os campos de ordenação solicitados e, por último, o ID do pedido. |
| `AddSummary(name, operation, scope)` | Calcula `SUM`, `AVG`, `COUNT`, `MIN` ou `MAX` de acordo com o escopo informado. |
| `GenerateReport` | Solicita a geração automática da saída após o término do bloco principal do script. |
| `AddCell(value)` e `EndRow` | Permitem escrever uma linha personalizada, uma célula por vez. Use esses comandos para gerar a saída manualmente, sem chamar `GenerateReport`. |

### Escopo dos resumos

O parâmetro `scope` de `AddSummary` aceita os valores abaixo.

| Valor          | Comportamento                             |
| -------------- | ----------------------------------------- |
| `'Group'`      | Calcula apenas o subtotal de cada grupo.  |
| `'GrandTotal'` | Calcula apenas o total geral.             |
| `'Both'`       | Calcula os subtotais e o total geral.      |

### Colunas calculadas

Declare a função antes do bloco principal. Leia o pedido atual sem mover o cursor. Para uma coluna numérica, retorne um número para que o relatório possa ordenar e totalizar os valores antes da formatação.

```pascal
function GrossAmount;
begin
  Result := Orders.FieldByName('unit_price').AsCurrency *
            Orders.FieldByName('quantity').AsInteger;
end;
```

Registre a função com `AddCalculatedColumn('GrossAmount', 'Valor bruto')`. A aplicação executa a função uma vez por pedido. Use o nome da função em `GroupBy`, `OrderBy` e `AddSummary`. Por exemplo, `AddSummary('GrossAmount', 'AVG', 'Both')` calcula separadamente a média do valor bruto dos pedidos de cada grupo e a média de todos os pedidos do relatório.

### Acesso direto aos pedidos

O conjunto de dados `Orders` é somente para leitura e disponibiliza os campos `id`, `id_customer`, `customer_name`, `date`, `unit_price`, `quantity`, `discount` e `total`. O desconto é um valor monetário aplicado uma vez por pedido. O valor líquido é `unit_price * quantity - discount`.

Use `Orders.First`, `Orders.Eof`, `Orders.FieldByName` e `Orders.Next` para escolher quais linhas escrever. A geração automática e a manual tratam as aspas e os separadores do CSV. Execute apenas scripts em que você confia.

## Confira o CSV

Os arquivos usam UTF-8 com BOM, ponto e vírgula como separador de campos, vírgula como separador decimal e datas no formato `dd/MM/yyyy` para o Excel com as configurações regionais do Brasil. Se o Excel usar outro separador, importe o arquivo em **Dados > De Texto/CSV** e selecione o ponto e vírgula como delimitador.

A base de exemplo contém 30 clientes e cobre 24 meses. O relatório mensal mostra vendas brutas de **1.382.130,30**, descontos de **103.551,95** e vendas líquidas de **1.278.578,35**. No CSV, o total líquido aparece como `1278578,35`.

## Guia do código-fonte

- [Main.View](Src/Main.View.pas) gerencia o formulário, os arquivos de script, a conexão com o FireDAC, a prévia e a exportação. `ConfigureScripter` registra os comandos de relatório e o conjunto de dados `Orders`. `RunScript` executa o conteúdo do editor e retorna o CSV.
- [Report.Engine](Src/Report.Engine.pas) ordena os valores em memória conforme seus tipos, agrupa linhas, calcula os resumos e formata as células do CSV.
