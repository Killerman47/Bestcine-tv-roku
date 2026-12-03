# BestCine TV para Roku TV

Cliente não oficial do **BestCine TV** desenvolvido em **BrightScript / SceneGraph** para dispositivos **Roku TV** e **Roku Express / Streaming Stick** (interface otimizada em Full HD 1080p, com fontes TrueType embutidas e compatibilidade total com **Roku OS 15.3+**).

---

## Recursos

- **Login por QR Code (Pareamento Rápido):** escaneie o QR Code na tela da TV pelo celular e autorize a conta em segundos, com suporte também a inserção manual do token (`bc_...`) e troca de servidor.
- **Início & Continuar Assistindo:** destaque principal no topo com fileira automática de **Continuar Assistindo** (progresso salvo localmente para retomar filmes e episódios do ponto exato), além de Filmes Populares, Séries Populares, Lançamentos e TV ao Vivo.
- **Guia TV ao Vivo & Provedores Extras:** grade completa de canais da conta com prioridade para as categorias oficiais **`Canais | ...`** do BestCine, barra de filtro limpa sem abas genéricas, diagnóstico técnico claro em caso de erro (com proteção automática do token) e suporte a **Provedores Extras de TV** via `manifest.json` e lista **M3U** complementar (posicionados ao final da régua de categorias).
- **Jogos de Hoje (Multi-Esporte):** agenda esportiva no horário de Brasília (UTC-3) com filtros e contagem em tempo real para **Futebol, NBA, UFC / MMA, Fórmula 1** (com sessões traduzidas para o português), **Tênis** e **Futebol Am. (NFL)**, ordenação inteligente (**Ao Vivo → Próximos → Encerrados**) e detecção dos canais reais de transmissão via **FutebolnaTV** e **ESPN** com abertura direta no player.
- **Ficha Técnica Completa:** ao selecionar filmes ou séries, abre uma tela de detalhes com nota (IMDb/TMDB), duração ou temporadas, gêneros, elenco, direção/criação, botões rápidos (*Continuar / Assistir / Recomeçar / Ver Episódios / Minha Lista*) e carrossel de **Títulos Similares & Recomendados**.
- **Filmes e Séries:** catálogos em PT-BR com filtro por gêneros (*Populares, Lançamentos, Melhores, Ação, Comédia, Terror, Ficção, Animação, Drama, Crime, Em Alta e Sci-Fi*) e seletor de episódios com indicação de progresso salvo.
- **Busca Unificada & Buscas Recentes:** pesquise filmes, séries, canais ao vivo e jogos/esportes em um só lugar, com barra de **Buscas Recentes** para seleção rápida em 1 clique e botão para limpar o histórico.
- **Biblioteca (Favoritos):** salve seus canais e títulos preferidos diretamente na TV.
- **Player Nativo Aprimorado:**
  - Selos de qualidade no OSD (**4K, 1080p, 720p, HDR10, Dolby Vision, Atmos e WEB-DL**).
  - Barra de progresso, pausa e avanço/retrocesso rápido de **15 segundos** (`Rewind` / `FastForward`).
  - **Pular Abertura** e **Próximo Episódio** automáticos (via IntroDB e TheIntroDB) com atalho flutuante na tela.
  - **Legendas externas** via OpenSubtitles v3 (alternância pela tecla `*` durante a reprodução).
  - Troca de fonte/servidor com fallback automático em caso de erro e troca rápida de canais ao vivo (zapping).
- **Configuração Remota, Novidades & Ajustes:** leitura automática do `config.json` via GitHub com modal de **Atualização e Novidades** em cards, diagnóstico de conexão com proteção do token pessoal e gerenciamento completo da conta.

---

## Como instalar na Roku TV (Modo Desenvolvedor)

### 1. Baixe o pacote pronto
Acesse a aba **[Releases](https://github.com/Killerman47/Bestcine-tv-roku/releases)** deste repositório e baixe o arquivo **`bestcine-roku-tv.zip`** da versão mais recente.

> **Importante:** não descompacte o `.zip` antes de enviar para a Roku.

### 2. Ative o Modo Desenvolvedor na Roku
No controle remoto da Roku, pressione a sequência abaixo rapidamente:

1. **Home (Casinha)** — 3x
2. **Cima** — 2x
3. **Direita** — 1x
4. **Esquerda** — 1x
5. **Direita** — 1x
6. **Esquerda** — 1x
7. **Direita** — 1x

Na tela que abrir:
- Anote o **endereço IP** exibido (ex.: `192.168.0.15`).
- Clique em **Enable installer and restart** e aceite os termos.
- Crie uma senha para o usuário `rokudev` (guarde essa senha).

### 3. Envie o aplicativo pelo navegador
1. No computador ou celular conectado ao mesmo Wi-Fi da TV, abra o navegador e acesse `http://<IP-DA-ROKU>`.
2. Faça login com usuário `rokudev` e a senha que você criou.
3. Em **Upload**, selecione o arquivo `bestcine-roku-tv.zip` e clique em **Install** (ou **Replace** se estiver atualizando).
4. O app **BestCine TV** abrirá automaticamente na TV.

---

## Como fazer login no aplicativo

1. Abra o **BestCine TV** na Roku.
2. Aponte a câmera do celular para o **QR Code** na tela e toque em **Autorizar TV** (ou digite o código exibido no navegador).
3. Aguarde a confirmação automática — seus canais, jogos e catálogos serão carregados na hora.

---

## Comandos do Controle Remoto

| Tecla | Ação |
| :--- | :--- |
| **Setas (Cima / Baixo / Esq / Dir)** | Navega pelo menu lateral, barra de categorias, buscas recentes, grades e ficha técnica |
| **OK** | Abre o canal, os canais de transmissão do jogo ou a ficha técnica; no player, exibe/oculta o OSD ou aciona **Pular Abertura** / **Próximo Episódio** |
| **Voltar** | Volta da grade para as categorias, fecha overlays/ficha técnica ou encerra o player salvando o progresso |
| **`*` (Opções)** | Volta ao menu lateral de qualquer tela; **no player**, ativa ou alterna legendas externas (OpenSubtitles) |
| **Play / Pause (no player)** | Pausa ou retoma a reprodução em filmes e séries |
| **Rewind / FastForward (no player)** | Retrocede ou avança **15 segundos** em filmes e séries |
| **Esquerda / Direita (no player)** | Troca a fonte/servidor do vídeo atual |
| **Cima / Baixo (no player)** | Troca de canal ao vivo (zapping) |

---

## Estrutura do Projeto

```text
├── manifest               # Metadados, versão e ícones do canal Roku
├── config.json            # Configuração remota lida pela TV (versão, servidor, gêneros, add-ons e changelog)
├── source/
│   ├── main.brs           # Ponto de entrada do app
│   ├── QrCode.brs         # Gerador nativo de QR Code em BrightScript
│   └── SessionUtils.brs   # Sessão, favoritos, progresso, buscas recentes, add-ons, diagnóstico seguro e HMAC
├── components/
│   ├── MainScene.*        # Interface principal, Jogos de Hoje, ficha técnica, novidades, filtros e player
│   ├── LoginScreen.*      # Tela de pareamento por QR Code
│   ├── ApiTask.*          # Chamadas HTTP assíncronas (BestCine, FutebolnaTV, ESPN, TMDB, IntroDB e OpenSubtitles)
│   └── PosterItem.*       # Card adaptativo para canais ao vivo, jogos esportivos e pôsteres
├── fonts/                 # Fontes TrueType embutidas (Regular.ttf e Bold.ttf) para Roku OS 15.3+
└── images/                # Ícones, splash screen, cards de modalidades esportivas e selos de qualidade (4K, HDR, IMDb, etc.)
