# BestCine TV para Roku TV

Cliente não oficial do **BestCine TV** desenvolvido em **BrightScript / SceneGraph** para dispositivos **Roku TV** e **Roku Express / Streaming Stick** (interface otimizada em Full HD 1080p).

---

## Recursos

- **Login por QR Code (Pareamento Rápido):** escaneie o QR Code na tela da TV pelo celular e autorize a conta em segundos, com suporte também a inserção manual do token (`bc_...`) e troca de servidor.
- **Início:** destaque principal no topo com fileiras horizontais de Filmes Populares, Séries Populares, Lançamentos e TV ao Vivo.
- **Guia TV ao Vivo:** grade completa de canais da conta com barra interativa de filtro por categoria (Esportes, Filmes, Notícias, etc.).
- **Filmes e Séries:** catálogos em PT-BR com filtro por gêneros (*Populares, Lançamentos, Melhores, Ação, Comédia, Terror, Ficção, Animação, Drama, Crime, Em Alta e Sci-Fi*) e seletor de episódios para séries.
- **Busca Unificada:** pesquise filmes, séries e canais ao vivo em um só lugar.
- **Biblioteca (Favoritos):** salve seus canais e títulos preferidos diretamente na TV.
- **Player Nativo:** reprodução em tela cheia com troca de fonte/servidor, fallback automático em caso de erro e troca rápida de canais ao vivo.
- **Ajustes & Diagnóstico:** visualização do status da conta, diagnóstico de conexão, suporte a lista M3U complementar e gerenciamento de sessão.

---

## Como instalar na Roku TV (Modo Desenvolvedor)

### 1. Baixe o pacote pronto
Acesse a aba **[Releases](https://github.com/Killerman47/Bestcine-tv-roku/releases)** deste repositório e baixe o arquivo `.zip` mais recente (`bestcine-tv-roku-v1.1.23.zip`).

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
3. Em **Upload**, selecione o arquivo `bestcine-tv-roku-v1.1.23.zip` e clique em **Install** (ou **Replace** se estiver atualizando).
4. O app **BestCine TV** abrirá automaticamente na TV.

---

## Como fazer login no aplicativo

1. Abra o **BestCine TV** na Roku.
2. Aponte a câmera do celular para o **QR Code** na tela e toque em **Autorizar TV** (ou digite o código exibido no navegador).
3. Aguarde a confirmação automática — seus canais e catálogos serão carregados na hora.

---

## Comandos do Controle Remoto

| Tecla | Ação |
| :--- | :--- |
| **Setas (Cima / Baixo / Esq / Dir)** | Navega pelo menu lateral, barra de categorias e grades |
| **OK** | Abre o canal/filme/série ou entra na grade filtrada |
| **Voltar** | Volta da grade para a barra de categorias; 2º toque volta ao menu lateral (no player, fecha o vídeo) |
| **`*` (Opções)** | Atalho rápido para voltar ao menu lateral de qualquer tela |
| **Esquerda / Direita (no player)** | Troca a fonte/servidor do vídeo atual |
| **Cima / Baixo (no player)** | Troca de canal ao vivo (zapping) |

---

## Estrutura do Projeto

```text
├── manifest               # Metadados, versão e ícones do canal Roku
├── source/
│   ├── main.brs           # Ponto de entrada do app
│   ├── QrCode.brs         # Gerador nativo de QR Code em BrightScript
│   └── SessionUtils.brs   # Persistência de sessão, favoritos e assinatura das requisições
├── components/
│   ├── MainScene.*        # Interface principal, navegação, filtros e player
│   ├── LoginScreen.*      # Tela de pareamento por QR Code
│   ├── ApiTask.*          # Chamadas HTTP assíncronas (BestCine + catálogos)
│   └── PosterItem.*       # Card adaptativo para canais ao vivo e pôsteres
└── images/                # Ícones, splash screen e artes de fallback
