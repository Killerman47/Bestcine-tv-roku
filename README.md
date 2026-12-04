# BestCine TV para Roku TV

Cliente não oficial em **BrightScript / SceneGraph** para **Roku TV**, **Roku Express** e **Roku Streaming Stick**, com interface Full HD (1080p), login rápido via **QR Code**, **Guia TV ao Vivo**, **Jogos de Hoje**, **Filmes**, **Séries** e player nativo otimizado para o Roku OS.

---

## Novidades da v1.1.29

* **Reprodutor de vídeo muito mais estável:**
  * Card central de carregamento com barra de progresso real (`bufferingStatus`) — filmes pesados em alta qualidade (1080p/4K) não são mais interrompidos enquanto o buffer estiver avançando.
  * **Sondagem automática de formato (`MP4` → `HLS` → `MKV`)** no mesmo servidor antes de pular para a fonte seguinte, evitando erros de contêiner em links sem extensão.
  * Priorização inteligente para decodificação nativa da Roku (**HLS / MP4 / 1080p / WEB-DL** antes de arquivos **REMUX / MKV / DTS / TrueHD**).
* **Estrutura de Séries totalmente refeita (baseada no app oficial `1.1.20`):**
  * Catálogos oficiais do BestCine no topo da aba **Séries** (**BestCine**, **Doramas**, **Animes**, **Crunchyroll** e **Discovery**) além dos gêneros do TMDB em PT-BR.
  * Nova tela de **Temporadas e Episódios** com barra horizontal para temporadas ilimitadas, carregamento sob demanda com cache local e painel de prévia com miniatura, duração e sinopse do episódio.
  * Resolução multi-ID (`IMDb`, `TMDB`, `TVDB`, `ARM`) e suporte a links indiretos (`clientResolve`).
* **Filtros rápidos persistentes de fontes:**
  * Escolha e salve entre sessões o seu perfil preferido (**Automático Roku**, **Dublado / PT-BR**, **Legendado**, **Preferir 1080p** ou **Preferir 4K**) direto em **Ajustes** ou na **Ficha Técnica**.
* **Calibração automática de relógio e cliente `BestCine-TV/1.1.20`:**
  * Leitura automática do cabeçalho HTTP `Date:` para compensar relógios desajustados na assinatura HMAC (evitando erros `403`).
* **Jogos de Hoje ampliado:**
  * Suporte ampliado para até **260 eventos** diários (Futebol, NBA, UFC/MMA, Fórmula 1 com sessões em português, Tênis e NFL) e leitor ESPN/F1 reforçado.

---

## Aviso importante sobre Séries na Roku TV (Torrents / P2P)

> **Limitação da plataforma Roku OS:** Diferente de Android TV e Desktop, as TVs Roku **não suportam reprodução via Torrent / P2P** nem execução de clientes BitTorrent em segundo plano.
>
> Por esse motivo, **algumas séries (ou episódios específicos) que utilizam exclusivamente fontes via Torrent (`infoHash`) não podem ser reproduzidas na Roku TV**. Quando isso ocorrer, o aplicativo exibirá o aviso diretamente no player (`Apenas X fontes P2P/Torrent (incompatível com Roku)`). Dê preferência às séries dos catálogos **BestCine**, **Doramas** e **Animes** com servidores HTTP/HLS/MP4 diretos.

---

## Principais Recursos

* **Pareamento rápido via QR Code** (ou inserção manual do token `bc_...`) com sessão persistente entre atualizações.
* **Guia de TV ao Vivo** priorizando categorias `Canais | ` do BestCine, suporte a listas **M3U** complementares e **Add-ons extras (`manifest.json`)**.
* **Jogos de Hoje** no horário de Brasília (UTC-3) com placares ao vivo, canais reais via FutebolnaTV/ESPN e atalho direto para assistir.
* **Ficha Técnica completa** (notas IMDb/TMDB, elenco, direção, títulos similares), **Continuar Assistindo**, **Pular Abertura**, **Próximo Episódio**, selos de qualidade (`4K`, `1080p`, `HDR10`, `Dolby Vision`, `Atmos`, `WEB-DL`) e **legendas OpenSubtitles (`*`)**.
* **Sincronização remota via `config.json`** e modal de **Novidades da Versão** direto no app.

---

## Como instalar ou atualizar (Modo Desenvolvedor)

1. Baixe o arquivo **`bestcine-roku-tv.zip`** na aba [**Releases**](https://github.com/Killerman47/Bestcine-tv-roku/releases).
2. Ative o **Modo Desenvolvedor** na sua Roku TV (no controle remoto: `Home 3x`, `Cima 2x`, `Direita`, `Esquerda`, `Direita`, `Esquerda`, `Direita`) e anote o **IP da TV** e a senha criada.
3. No navegador do computador ou celular (na mesma rede Wi-Fi), acesse `http://IP-DA-SUA-TV` e faça login com usuário `rokudev` e sua senha.
4. Clique em **Upload**, selecione o arquivo **`bestcine-roku-tv.zip`** e clique em **Install** (primeira instalação) ou **Replace** (atualização — sua conta, favoritos e histórico continuam salvos).

---

## Controles no Player

| Botão no controle Roku | Ação |
| :--- | :--- |
| **OK** | Exibir/ocultar barra (OSD), **Pular Abertura** ou **Próximo Episódio** quando o aviso aparecer |
| **Esquerda / Direita** | Trocar manualmente de servidor/fonte alternativa |
| **Cima / Baixo** | Zapping rápido de canal (TV ao Vivo) |
| **Play / Pause** | Pausar ou retomar (Filmes e Séries) |
| **Rewind / Fast Forward** | Voltar ou avançar **15 segundos** |
| **Asterisco (`*`)** | Ativar/alternar legendas externas (OpenSubtitles) |
| **Voltar (`Back`)** | Sair do player e salvar progresso em **Continuar Assistindo** |
