# Utils

Plugin para ChatGPT com três skills em português para criação visual, transcrição de documentos e preparação de pesquisas.

| Skill | O que faz | Exemplo de pedido |
| --- | --- | --- |
| [Artista](skills/artista/SKILL.md) | Desenvolve uma ideia visual e gera a imagem após a aprovação da descrição. | Use Artista para criar uma ilustração de uma biblioteca à noite. |
| [Escriba](skills/escriba/SKILL.md) | Transcreve documentos escaneados e sinaliza trechos ilegíveis. | Use Escriba para transcrever fielmente as páginas que anexei. |
| [Orientador](skills/orientador/SKILL.md) | Estrutura um tema em um prompt para Pesquisa Profunda. | Use Orientador para preparar uma Pesquisa Profunda sobre o acesso a bibliotecas públicas no Brasil. |

## Uso no ChatGPT

Abra o [Utils no ChatGPT](https://chatgpt.com/plugins/plugins_6b1451a6d5fc8191bb0e5f58d6b872c2) com uma conta que tenha acesso ao plugin privado e indique a skill desejada na sua mensagem.

## Arquivos do projeto

- [plugin.json](plugin.json) contém o manifesto e os exemplos de pedidos.
- [skills/](skills/) contém as instruções de cada skill.
- [assets/](assets/) contém o ícone do plugin.
- [Baixar o pacote ZIP da versão 0.1.3](dist/utils-chatgpt-0.1.3.zip).

O manifesto usa o identificador `utils-chatgpt`, o mesmo do plugin privado no ChatGPT.

## Empacotar o plugin

Execute o [script de empacotamento](../empacotar.ps1) no PowerShell a partir da raiz do repositório.

```powershell
.\empacotar.ps1
```

O script lê o identificador e a versão de `utils/plugin.json` e gera `utils/dist/<nome>-<versão>.zip`. Para preparar a próxima atualização do plugin privado, incremente a versão e preserve o identificador `utils-chatgpt`.
