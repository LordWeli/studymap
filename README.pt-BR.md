<div align="center">
  <a href="https://claude.com/claude-code">
    <img src="https://img.shields.io/badge/Claude%20Code-Skill-d97757?logo=anthropic&logoColor=white" alt="Claude Code Skill">
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License: MIT">
  </a>
  <a href="docs/index.html">
    <img src="https://img.shields.io/badge/Study-Roadmap-0e7490" alt="Study Roadmap">
  </a>
</div>

</br>

<div align="center">
  🇺🇸 <a href="README.md">Read in English</a>
</div>

</br>

Uma skill para agentes de IA que monta um **roadmap de estudo visual e interativo** para qualquer assunto: linguagem de programação, tecnologia, idioma, instrumento, concurso, qualquer coisa que você queira aprender.

```
/studymap <assunto ou pedido> [--out <pasta>] [--lang <idioma>]
```

![Como o /studymap funciona](assets/flow.svg)

Cada roadmap é **um único arquivo HTML autocontido** com:

- fases com ordem recomendada, semanas estimadas e um marco de entrega;
- checklist com **progresso salvo no navegador** (anéis por fase e geral);
- **explicação em cada item**: o que é, como fazer (comandos / código / frases / exercícios) e o que pode ser usado;
- um projeto prático dividido em etapas;
- uma seção de **Fontes** com a base das informações.

</br>

![Topo de um roadmap gerado: anel de progresso geral, duração e visão geral das fases](assets/preview.png)

<sub>Topo de um roadmap gerado com <code>/studymap English B2 in 8 months, 30 min a day</code>, com alguns itens já marcados.</sub>

## Instalação

```bash
git clone https://github.com/lordweli/studymap && cd studymap
scripts/install.sh
```

O script copia `skills/studymap` para `~/.claude/skills`. Para outro agente, passe a pasta de skills dele: `scripts/install.sh <pasta-destino>`.

## Como usar

```
/studymap Go
/studymap Rust, 8h por semana, vindo de Python
/studymap Inglês B2 em 8 meses, 30 min por dia
/studymap Kubernetes para devs backend --out ~/notas/roadmaps
/studymap aprender violão do zero --lang pt-BR
```

| Argumento | Significado |
|---|---|
| `<assunto ou pedido>` | Linguagem natural: tema, objetivo, nível, tempo disponível, experiência prévia. |
| `--out <pasta>` | Pasta de saída. Padrão: `./studymap/` no diretório atual. |
| `--lang <idioma>` | Idioma do roadmap. Padrão: o idioma em que você escreveu o pedido. |

O HTML é salvo em `./studymap/<assunto>.html`. O agente mostra o caminho completo e como abrir.

## Como funciona

1. O agente pesquisa o assunto (documentação oficial, bons cursos, ementas) e registra as fontes.
2. Escreve os dados do roadmap (fases, itens, projeto, fontes).
3. Copia o `template.html` e troca apenas o bloco de dados, depois verifica e salva o arquivo.

O progresso fica no `localStorage` do navegador, então é por navegador/dispositivo.

## Estrutura do repositório

```
skills/studymap/SKILL.md       as instruções
skills/studymap/template.html  o template da página
scripts/install.sh             copia a skill para a pasta de skills de um agente
assets/flow.svg                diagrama usado nos READMEs
assets/preview.png             print de um roadmap gerado, usado nos READMEs
AGENTS.md                      instruções para qualquer agente de IA
```

## Contribuindo

1. Abra uma **issue** descrevendo a mudança antes de começar.
2. Depois de alinhada, faça um **fork** do repositório.
3. Altere o que for necessário:
   - `skills/studymap/SKILL.md` para as instruções;
   - `skills/studymap/template.html` para a página.
4. **Teste** com um `/studymap` de verdade.
5. Atualize o `CHANGELOG.md`.
6. Abra um **pull request** referenciando a issue (`Closes #123`).
7. Se a mudança tiver efeito visual, anexe **imagens ou um vídeo** no PR mostrando o antes e o depois.

## Licença

[MIT](LICENSE)
