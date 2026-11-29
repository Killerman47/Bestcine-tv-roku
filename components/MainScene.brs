sub init()
    m.appShell = m.top.findNode("appShell")
    m.loginScreen = m.top.findNode("loginScreen")
    m.playerGroup = m.top.findNode("playerGroup")
    m.playerFocus = m.top.findNode("playerFocus")
    m.videoPlayer = m.top.findNode("videoPlayer")
    m.playerOsd = m.top.findNode("playerOsd")
    m.osdTitleLbl = m.top.findNode("osdTitleLbl")
    m.osdSourceLbl = m.top.findNode("osdSourceLbl")
    m.osdSubLbl = m.top.findNode("osdSubLbl")
    m.osdTimer = m.top.findNode("osdTimer")
    m.catDebounceTimer = m.top.findNode("catDebounceTimer")

    m.episodeOverlay = m.top.findNode("episodeOverlay")
    m.epHeaderLbl = m.top.findNode("epHeaderLbl")
    m.episodeList = m.top.findNode("episodeList")

    m.sidebarFocus = m.top.findNode("sidebarFocus")
    m.heroFocus = m.top.findNode("heroFocus")
    m.guiaCatFocus = m.top.findNode("guiaCatFocus")
    m.moviesCatFocus = m.top.findNode("moviesCatFocus")
    m.seriesCatFocus = m.top.findNode("seriesCatFocus")
    m.searchBoxFocus = m.top.findNode("searchBoxFocus")
    m.settingsFocus = m.top.findNode("settingsFocus")

    m.sidebarUserLbl = m.top.findNode("sidebarUserLbl")
    m.sidebarPlanLbl = m.top.findNode("sidebarPlanLbl")

    m.homeView = m.top.findNode("homeView")
    m.guiaView = m.top.findNode("guiaView")
    m.moviesView = m.top.findNode("moviesView")
    m.seriesView = m.top.findNode("seriesView")
    m.searchView = m.top.findNode("searchView")
    m.libraryView = m.top.findNode("libraryView")
    m.settingsView = m.top.findNode("settingsView")

    m.heroBackdrop = m.top.findNode("heroBackdrop")
    m.heroThumb = m.top.findNode("heroThumb")
    m.heroTagLbl = m.top.findNode("heroTagLbl")
    m.remoteNoticePill = m.top.findNode("remoteNoticePill")
    m.remoteNoticeLbl = m.top.findNode("remoteNoticeLbl")
    m.appVerLbl = m.top.findNode("appVerLbl")
    if m.appVerLbl <> invalid then m.appVerLbl.text = "BestCine " + BestCine_GetAppVersion()
    m.heroTitleLbl = m.top.findNode("heroTitleLbl")
    m.heroMetaLbl = m.top.findNode("heroMetaLbl")
    m.heroDescLbl = m.top.findNode("heroDescLbl")
    m.heroBtnPlayBg = m.top.findNode("heroBtnPlayBg")
    m.heroBtnFavBg = m.top.findNode("heroBtnFavBg")
    m.heroBtnFavTxt = m.top.findNode("heroBtnFavTxt")

    m.homeRowList = m.top.findNode("homeRowList")
    m.guiaGrid = m.top.findNode("guiaGrid")
    m.guiaCountLbl = m.top.findNode("guiaCountLbl")
    m.moviesGrid = m.top.findNode("moviesGrid")
    m.moviesCountLbl = m.top.findNode("moviesCountLbl")
    m.seriesGrid = m.top.findNode("seriesGrid")
    m.seriesCountLbl = m.top.findNode("seriesCountLbl")

    m.searchBoxBg = m.top.findNode("searchBoxBg")
    m.searchQueryLbl = m.top.findNode("searchQueryLbl")
    m.searchGrid = m.top.findNode("searchGrid")
    m.libraryGrid = m.top.findNode("libraryGrid")
    m.librarySubLbl = m.top.findNode("librarySubLbl")

    m.accUserLbl = m.top.findNode("accUserLbl")
    m.accStatusLbl = m.top.findNode("accStatusLbl")
    m.accServerLbl = m.top.findNode("accServerLbl")
    m.accDiagLbl = m.top.findNode("accDiagLbl")

    m.loginScreen.ObserveField("loginSuccess", "onLoginSuccess")
    m.loginScreen.ObserveField("requestManualToken", "onRequestManualToken")
    m.loginScreen.ObserveField("requestServerEdit", "onRequestServerEdit")

    m.homeRowList.ObserveField("rowItemFocused", "onHomeItemFocused")
    m.homeRowList.ObserveField("rowItemSelected", "onHomeItemSelected")
    m.guiaGrid.ObserveField("itemSelected", "onGuiaItemSelected")
    m.moviesGrid.ObserveField("itemSelected", "onMoviesItemSelected")
    m.seriesGrid.ObserveField("itemSelected", "onSeriesItemSelected")
    m.searchGrid.ObserveField("itemSelected", "onSearchItemSelected")
    m.libraryGrid.ObserveField("itemSelected", "onLibraryItemSelected")
    m.episodeList.ObserveField("itemSelected", "onEpisodeSelected")

    m.videoPlayer.ObserveField("state", "onVideoStateChanged")
    m.osdTimer.ObserveField("fire", "onOsdTimer")
    m.catDebounceTimer.ObserveField("fire", "onCatDebounceFire")

    ' Tab indices: 0=Início, 1=Guia TV, 2=Filmes, 3=Séries, 4=Busca, 5=Biblioteca, 6=Ajustes
    m.navIndex = 0
    m.navCount = 7
    m.focusZone = "sidebar"
    m.heroBtnIdx = 0
    m.settingsBtnIdx = 0

    m.allChannels = []
    m.filteredChannels = []
    m.tvCategories = ["Todos"]
    m.tvCatIdx = 0
    m.tvCatWinStart = 0

    m.movieGenres = [
        { id: "popular", name: "Populares" },
        { id: "now_playing", name: "Lançamentos" },
        { id: "top_rated", name: "Melhores" },
        { id: "28", name: "Ação" },
        { id: "35", name: "Comédia" },
        { id: "27", name: "Terror" },
        { id: "878", name: "Ficção" },
        { id: "16", name: "Animação" },
        { id: "18", name: "Drama" }
    ]
    m.movieGenreIdx = 0
    m.movieLoadedGenreId = "popular"
    m.movieWinStart = 0
    m.allMovies = []

    m.seriesGenres = [
        { id: "popular", name: "Populares" },
        { id: "on_the_air", name: "Lançamentos" },
        { id: "trending", name: "Em Alta" },
        { id: "top_rated", name: "Melhores" },
        { id: "18", name: "Drama" },
        { id: "35", name: "Comédia" },
        { id: "80", name: "Crime" },
        { id: "10759", name: "Ação" },
        { id: "16", name: "Animação" },
        { id: "10765", name: "Sci-Fi" }
    ]
    m.seriesGenreIdx = 0
    m.seriesLoadedGenreId = "popular"
    m.seriesWinStart = 0
    m.allSeries = []

    m.pendingCatTab = -1
    m.allRows = []
    m.filteredSearchItems = []
    m.currentEpisodes = []
    m.currentStreams = []
    m.currentStreamIdx = 0
    m.currentHeroItem = invalid
    m.playingChannelIdx = 0
    m.m3uUrl = ""

    secLib = CreateObject("roRegistrySection", "BestCineLibrary")
    if secLib.Exists("m3u_url") then m.m3uUrl = secLib.Read("m3u_url")

    applyRemoteConfigObject(BestCine_GetRemoteConfig(), "cache")
    updateSidebarVisuals()
    renderAllPillBars()

    savedSess = BestCine_LoadSession()
    if savedSess <> invalid then
        m.session = savedSess
        showAuthenticatedApp(savedSess)
        validateTokenInBackground(savedSess.token)
    else
        showLoginScreen()
    end if
end sub

' ============================================================================
' INTERACTIVE HORIZONTAL CATEGORY PILL BARS (GUIA TV, FILMES, SÉRIES)
' ============================================================================
sub renderAllPillBars()
    renderPillBar("guia", m.tvCategories, m.tvCatIdx, m.tvCatWinStart, (m.focusZone = "catbar" and m.navIndex = 1))
    movieNames = []
    for each g in m.movieGenres : movieNames.Push(g.name) : end for
    renderPillBar("movies", movieNames, m.movieGenreIdx, m.movieWinStart, (m.focusZone = "catbar" and m.navIndex = 2))
    seriesNames = []
    for each g in m.seriesGenres : seriesNames.Push(g.name) : end for
    renderPillBar("series", seriesNames, m.seriesGenreIdx, m.seriesWinStart, (m.focusZone = "catbar" and m.navIndex = 3))
end sub

sub renderPillBar(prefix as String, labels as Object, activeIdx as Integer, winStart as Integer, isFocused as Boolean)
    total = labels.Count()
    leftArr = m.top.findNode(prefix + "LeftArrow")
    rightArr = m.top.findNode(prefix + "RightArrow")
    if leftArr <> invalid then leftArr.visible = (winStart > 0)
    if rightArr <> invalid then rightArr.visible = (winStart + 6 < total)

    for i = 0 to 5
        grp = m.top.findNode(prefix + "Pill" + i.ToStr().Trim())
        brd = m.top.findNode(prefix + "PillBorder" + i.ToStr().Trim())
        bg = m.top.findNode(prefix + "PillBg" + i.ToStr().Trim())
        txt = m.top.findNode(prefix + "PillTxt" + i.ToStr().Trim())
        itemIdx = winStart + i

        if grp <> invalid then
            if itemIdx < total then
                grp.visible = true
                txt.text = labels[itemIdx]
                if itemIdx = activeIdx then
                    if isFocused then
                        brd.color = "#FFFFFF"
                        brd.opacity = 1.0
                        bg.color = "#1D63FF"
                        txt.color = "#FFFFFF"
                    else
                        brd.color = "#1D63FF"
                        brd.opacity = 1.0
                        bg.color = "#16357A"
                        txt.color = "#FFFFFF"
                    end if
                else
                    brd.opacity = 0.0
                    bg.color = "#111D3E"
                    txt.color = "#9CB0D9"
                end if
            else
                grp.visible = false
            end if
        end if
    end for
end sub

function adjustWindowStart(idx as Integer, winStart as Integer, total as Integer) as Integer
    w = winStart
    if idx < w then w = idx
    if idx >= w + 6 then w = idx - 5
    if w < 0 then w = 0
    if total > 6 and w > total - 6 then w = total - 6
    if total <= 6 then w = 0
    return w
end function

sub onCatDebounceFire()
    if m.pendingCatTab = 2 then
        g = m.movieGenres[m.movieGenreIdx]
        if g.id <> m.movieLoadedGenreId then
            loadTmdbCategory("movie", g.id)
        end if
    else if m.pendingCatTab = 3 then
        g = m.seriesGenres[m.seriesGenreIdx]
        if g.id <> m.seriesLoadedGenreId then
            loadTmdbCategory("series", g.id)
        end if
    end if
end sub

' ============================================================================
' ROCK-SOLID FOCUS MANAGEMENT
' ============================================================================
sub clearChildFocuses()
    m.homeRowList.SetFocus(false)
    m.guiaGrid.SetFocus(false)
    m.moviesGrid.SetFocus(false)
    m.seriesGrid.SetFocus(false)
    m.searchGrid.SetFocus(false)
    m.libraryGrid.SetFocus(false)
    m.episodeList.SetFocus(false)
    m.videoPlayer.SetFocus(false)
end sub

sub focusSidebar()
    clearChildFocuses()
    m.focusZone = "sidebar"
    m.searchBoxBg.color = "#111D3E"
    updateHeroButtons()
    updateSettingsButtons()
    updateSidebarVisuals()
    renderAllPillBars()
    m.sidebarFocus.SetFocus(true)
end sub

sub focusHero()
    clearChildFocuses()
    m.focusZone = "hero"
    updateSidebarVisuals()
    updateHeroButtons()
    renderAllPillBars()
    m.heroFocus.SetFocus(true)
end sub

sub focusCatBar(tabIdx as Integer)
    clearChildFocuses()
    m.focusZone = "catbar"
    updateSidebarVisuals()
    renderAllPillBars()
    if tabIdx = 1 then
        m.guiaCatFocus.SetFocus(true)
    else if tabIdx = 2 then
        m.moviesCatFocus.SetFocus(true)
    else if tabIdx = 3 then
        m.seriesCatFocus.SetFocus(true)
    end if
end sub

sub focusSearchBox()
    clearChildFocuses()
    m.focusZone = "searchbox"
    updateSidebarVisuals()
    m.searchBoxBg.color = "#1D63FF"
    m.searchBoxFocus.SetFocus(true)
end sub

sub focusSettings()
    clearChildFocuses()
    m.focusZone = "settings"
    updateSidebarVisuals()
    updateSettingsButtons()
    m.settingsFocus.SetFocus(true)
end sub

function tryFocusGrid(gridNode as Object) as Boolean
    if gridNode = invalid or gridNode.content = invalid or gridNode.content.GetChildCount() = 0 then
        return false
    end if
    clearChildFocuses()
    m.focusZone = "content"
    m.searchBoxBg.color = "#111D3E"
    updateSidebarVisuals()
    updateHeroButtons()
    renderAllPillBars()
    gridNode.SetFocus(true)
    return true
end function

sub restoreCurrentViewFocus()
    if m.focusZone = "sidebar" then
        focusSidebar()
    else if m.navIndex = 0 then
        if m.focusZone = "hero" or not tryFocusGrid(m.homeRowList) then focusHero()
    else if m.navIndex = 1 then
        if m.focusZone = "catbar" or not tryFocusGrid(m.guiaGrid) then focusCatBar(1)
    else if m.navIndex = 2 then
        if m.focusZone = "catbar" or not tryFocusGrid(m.moviesGrid) then focusCatBar(2)
    else if m.navIndex = 3 then
        if m.focusZone = "catbar" or not tryFocusGrid(m.seriesGrid) then focusCatBar(3)
    else if m.navIndex = 4 then
        if m.focusZone = "searchbox" or not tryFocusGrid(m.searchGrid) then focusSearchBox()
    else if m.navIndex = 5 then
        if not tryFocusGrid(m.libraryGrid) then focusSidebar()
    else if m.navIndex = 6 then
        focusSettings()
    else
        focusSidebar()
    end if
end sub

' ============================================================================
' AUTHENTICATION & STARTUP
' ============================================================================
sub showLoginScreen()
    clearChildFocuses()
    m.appShell.visible = false
    m.playerGroup.visible = false
    m.episodeOverlay.visible = false
    m.loginScreen.visible = true
    m.loginScreen.SetFocus(true)
end sub

sub showAuthenticatedApp(sess as Object)
    m.session = sess
    m.loginScreen.visible = false
    m.appShell.visible = true

    m.sidebarUserLbl.text = sess.usuario
    m.sidebarPlanLbl.text = sess.plano
    m.accUserLbl.text = "Usuário: " + sess.usuario
    stInfo = "Plano: " + sess.plano
    if sess.vencimento <> invalid and sess.vencimento <> "" then
        stInfo = stInfo + "  ·  Validade: " + sess.vencimento
    end if
    m.accStatusLbl.text = stInfo
    tokPreview = sess.token
    if Len(tokPreview) > 12 then tokPreview = Left(tokPreview, 12) + "..."
    m.accServerLbl.text = "Servidor: " + BestCine_GetBaseUrl() + "/" + tokPreview

    switchTab(0)
    focusSidebar()
    loadBestCineCatalogs()
end sub

sub validateTokenInBackground(token as String)
    m.valTask = CreateObject("roSGNode", "ApiTask")
    m.valTask.baseUrl = BestCine_GetBaseUrl()
    m.valTask.token = token
    m.valTask.action = "check_token"
    m.valTask.ObserveField("result", "onValidateTokenResult")
    m.valTask.control = "RUN"
end sub

sub onValidateTokenResult()
    res = m.valTask.result
    if res = invalid then return
    if res.valid = false then
        showLoginScreen()
    else if res.session <> invalid then
        m.session = res.session
        m.sidebarUserLbl.text = m.session.usuario
        m.sidebarPlanLbl.text = m.session.plano
        m.accUserLbl.text = "Usuário: " + m.session.usuario
    end if
end sub

sub onLoginSuccess()
    sess = m.loginScreen.loginSuccess
    if sess <> invalid then showAuthenticatedApp(sess)
end sub

sub onRequestManualToken()
    dlg = CreateObject("roSGNode", "KeyboardDialog")
    dlg.title = "Entrar com Token BestCine"
    dlg.message = ["Informe seu token_instalacao (ex: bc_...):"]
    dlg.buttons = ["Conectar", "Cancelar"]
    dlg.ObserveField("buttonSelected", "onManualTokenDialogBtn")
    m.activeDialog = dlg
    m.top.dialog = dlg
end sub

sub onManualTokenDialogBtn()
    btn = m.activeDialog.buttonSelected
    txt = m.activeDialog.text.Trim()
    m.top.dialog = invalid
    if btn = 0 and txt <> "" then
        sess = { token: txt, usuario: "Conta BestCine", email: "", avatar: "", vencimento: "", plano: "BestCine" }
        BestCine_SaveSession(sess)
        showAuthenticatedApp(sess)
        validateTokenInBackground(txt)
    else
        m.loginScreen.SetFocus(true)
    end if
end sub

sub onRequestServerEdit()
    dlg = CreateObject("roSGNode", "KeyboardDialog")
    dlg.title = "Servidor BestCine TV"
    dlg.text = BestCine_GetBaseUrl()
    dlg.message = ["URL base do servidor (padrão: https://bestcine.dpdns.org):"]
    dlg.buttons = ["Salvar", "Cancelar"]
    dlg.ObserveField("buttonSelected", "onServerDialogBtn")
    m.activeDialog = dlg
    m.top.dialog = dlg
end sub

sub onServerDialogBtn()
    btn = m.activeDialog.buttonSelected
    txt = m.activeDialog.text.Trim()
    m.top.dialog = invalid
    if btn = 0 and txt <> "" then
        BestCine_SaveBaseUrl(txt)
        if m.loginScreen.visible then
            m.loginScreen.visible = false
            m.loginScreen.visible = true
        else
            loadBestCineCatalogs()
        end if
    end if
    if m.loginScreen.visible then
        m.loginScreen.SetFocus(true)
    else
        restoreCurrentViewFocus()
    end if
end sub

' ============================================================================
' CATALOG LOADING
' ============================================================================
sub loadBestCineCatalogs()
    m.heroTitleLbl.text = "Carregando catálogos BestCine..."
    m.accDiagLbl.text = "Diagnóstico: carregando TV ao Vivo, Filmes e Séries..."
    m.catTask = CreateObject("roSGNode", "ApiTask")
    m.catTask.baseUrl = BestCine_GetBaseUrl()
    if m.session <> invalid then m.catTask.token = m.session.token
    m.catTask.m3uUrl = m.m3uUrl
    m.catTask.action = "load_catalog"
    m.catTask.ObserveField("result", "onCatalogLoaded")
    m.catTask.control = "RUN"
end sub

sub onCatalogLoaded()
    res = m.catTask.result
    if res = invalid then return

    m.allChannels = res.channels
    m.allMovies = res.movies
    m.allSeries = res.series
    m.allRows = res.rows
    if res.remoteConfig <> invalid then
        srcLbl = "local"
        if res.configSource <> invalid then srcLbl = res.configSource
        applyRemoteConfigObject(res.remoteConfig, srcLbl)
        checkAppUpdateAlert(res.remoteConfig)
    end if
    if res.diag <> invalid then
        m.accDiagLbl.text = "Diagnóstico: " + res.diag
    end if

    ' Build TV Categories list (Todos first, then all categories from BestCine)
    m.tvCategories = ["Todos"]
    if type(res.tvCategories) = "roArray" then
        for each cat in res.tvCategories
            m.tvCategories.Push(cat)
        end for
    end if
    m.tvCatIdx = 0
    m.tvCatWinStart = 0
    applyTvCategoryFilter()

    ' Populate Movies & Series grids
    m.movieGenreIdx = 0
    m.movieLoadedGenreId = "popular"
    m.movieWinStart = 0
    populateGrid(m.moviesGrid, m.allMovies)
    m.moviesCountLbl.text = "Populares: " + m.allMovies.Count().ToStr().Trim() + " filmes · Esq/Dir escolhe categoria · Baixo abre filmes · Voltar abre menu"

    m.seriesGenreIdx = 0
    m.seriesLoadedGenreId = "popular"
    m.seriesWinStart = 0
    populateGrid(m.seriesGrid, m.allSeries)
    m.seriesCountLbl.text = "Populares: " + m.allSeries.Count().ToStr().Trim() + " séries · Esq/Dir escolhe categoria · Baixo abre séries · Voltar abre menu"

    renderAllPillBars()

    ' Populate Search default pool
    m.filteredSearchItems = []
    for each mv in m.allMovies : m.filteredSearchItems.Push(mv) : end for
    for each sr in m.allSeries : m.filteredSearchItems.Push(sr) : end for
    populateGrid(m.searchGrid, m.filteredSearchItems)

    ' Populate Home RowList
    rootNode = CreateObject("roSGNode", "ContentNode")
    rowItemSizes = []
    rowHeights = []
    for each r in m.allRows
        rowNode = rootNode.CreateChild("ContentNode")
        rowNode.title = r.title
        for each it in r.items
            cNode = rowNode.CreateChild("ContentNode")
            fillContentNode(cNode, it)
        end for
        if r.isLiveRow = true then
            rowItemSizes.Push([310, 210])
            rowHeights.Push(265)
        else
            rowItemSizes.Push([200, 294])
            rowHeights.Push(345)
        end if
    end for
    if rowItemSizes.Count() > 0 then
        m.homeRowList.rowItemSize = rowItemSizes
        m.homeRowList.rowHeights = rowHeights
    end if
    m.homeRowList.content = rootNode

    if m.allRows.Count() > 0 and m.allRows[0].items.Count() > 0 then
        setHeroItem(m.allRows[0].items[0])
    else
        m.heroTitleLbl.text = "Nenhum título carregado"
        m.heroDescLbl.text = "Abra Ajustes para verificar o diagnóstico da conexão."
    end if

    refreshLibraryGrid()
end sub

sub applyTvCategoryFilter()
    catName = m.tvCategories[m.tvCatIdx]
    m.filteredChannels = []
    if m.tvCatIdx = 0 then
        m.filteredChannels = m.allChannels
    else
        for each ch in m.allChannels
            if LCase(ch.category) = LCase(catName) then m.filteredChannels.Push(ch)
        end for
    end if
    populateGrid(m.guiaGrid, m.filteredChannels)
    m.guiaCountLbl.text = catName + ": " + m.filteredChannels.Count().ToStr().Trim() + " canais · Esq/Dir troca categoria · Baixo/OK abre canais · Voltar abre menu"
    m.tvCatWinStart = adjustWindowStart(m.tvCatIdx, m.tvCatWinStart, m.tvCategories.Count())
    renderAllPillBars()
end sub

sub loadTmdbCategory(mType as String, genreId as String)
    if mType = "movie" then
        m.movieLoadedGenreId = genreId
        m.moviesCountLbl.text = "Carregando " + m.movieGenres[m.movieGenreIdx].name + "..."
    else
        m.seriesLoadedGenreId = genreId
        m.seriesCountLbl.text = "Carregando " + m.seriesGenres[m.seriesGenreIdx].name + "..."
    end if
    m.genreTask = CreateObject("roSGNode", "ApiTask")
    m.genreTask.baseUrl = BestCine_GetBaseUrl()
    if m.session <> invalid then m.genreTask.token = m.session.token
    m.genreTask.mediaType = mType
    m.genreTask.genreId = genreId
    m.genreTask.action = "load_tmdb_category"
    m.genreTask.ObserveField("result", "onTmdbCategoryLoaded")
    m.genreTask.control = "RUN"
end sub

sub onTmdbCategoryLoaded()
    res = m.genreTask.result
    if res = invalid or type(res.items) <> "roArray" then return
    if res.mediaType = "movie" then
        m.allMovies = res.items
        populateGrid(m.moviesGrid, m.allMovies)
        m.moviesCountLbl.text = m.movieGenres[m.movieGenreIdx].name + ": " + m.allMovies.Count().ToStr().Trim() + " filmes · Baixo abre filmes · Voltar abre menu"
    else
        m.allSeries = res.items
        populateGrid(m.seriesGrid, m.allSeries)
        m.seriesCountLbl.text = m.seriesGenres[m.seriesGenreIdx].name + ": " + m.allSeries.Count().ToStr().Trim() + " séries · Baixo abre séries · Voltar abre menu"
    end if
end sub

sub fillContentNode(node as Object, it as Object)
    node.id = it.id
    node.title = it.title
    node.shortDescriptionLine1 = it.subtitle
    node.description = it.description
    node.hdPosterUrl = it.poster
    node.sdPosterUrl = it.poster
    node.url = it.streamUrl
    node.streamFormat = it.streamFormat
    node.live = it.isLive
    node.AddFields({
        backdrop: it.backdrop,
        category: it.category,
        mediaType: it.mediaType,
        tmdbId: it.tmdbId,
        needsResolve: it.needsResolve
    })
end sub

sub populateGrid(gridNode as Object, items as Object)
    root = CreateObject("roSGNode", "ContentNode")
    for each it in items
        cNode = root.CreateChild("ContentNode")
        fillContentNode(cNode, it)
    end for
    gridNode.content = root
end sub

sub refreshLibraryGrid()
    favs = BestCine_LoadFavorites()
    populateGrid(m.libraryGrid, favs)
    m.librarySubLbl.text = favs.Count().ToStr().Trim() + " título(s) salvos · Pressione Voltar para retornar ao menu"
end sub

sub setHeroItem(it as Object)
    m.currentHeroItem = it
    m.heroTitleLbl.text = it.title
    m.heroMetaLbl.text = it.subtitle
    m.heroDescLbl.text = it.description

    if it.isLive = true then
        m.heroTagLbl.text = "TV AO VIVO"
        m.heroBackdrop.uri = "pkg:/images/login_fundo.jpg"
        m.heroThumb.loadingBitmapUri = "pkg:/images/fallback_channel.png"
        m.heroThumb.failedBitmapUri = "pkg:/images/fallback_channel.png"
        m.heroThumb.uri = it.poster
    else
        if it.mediaType = "series" then
            m.heroTagLbl.text = "SÉRIE · BESTCINE"
        else
            m.heroTagLbl.text = "FILME · BESTCINE"
        end if
        if it.backdrop <> invalid and it.backdrop <> "" then
            m.heroBackdrop.uri = it.backdrop
        else
            m.heroBackdrop.uri = "pkg:/images/login_fundo.jpg"
        end if
        m.heroThumb.loadingBitmapUri = "pkg:/images/fallback_poster.png"
        m.heroThumb.failedBitmapUri = "pkg:/images/fallback_poster.png"
        m.heroThumb.uri = it.poster
    end if

    if BestCine_IsFavorite(it.id) then
        m.heroBtnFavTxt.text = "Na Minha Lista"
    else
        m.heroBtnFavTxt.text = "+  Minha Lista"
    end if
end sub

sub onHomeItemFocused()
    idx = m.homeRowList.rowItemFocused
    if type(idx) = "roArray" and idx.Count() = 2 then
        rIdx = idx[0]
        cIdx = idx[1]
        if rIdx >= 0 and rIdx < m.allRows.Count() then
            rowItems = m.allRows[rIdx].items
            if cIdx >= 0 and cIdx < rowItems.Count() then
                setHeroItem(rowItems[cIdx])
            end if
        end if
    end if
end sub

sub onHomeItemSelected()
    idx = m.homeRowList.rowItemSelected
    if type(idx) = "roArray" and idx.Count() = 2 then
        rIdx = idx[0]
        cIdx = idx[1]
        if rIdx >= 0 and rIdx < m.allRows.Count() then
            rowItems = m.allRows[rIdx].items
            if cIdx >= 0 and cIdx < rowItems.Count() then
                openOrPlayItem(rowItems[cIdx])
            end if
        end if
    end if
end sub

sub onGuiaItemSelected()
    i = m.guiaGrid.itemSelected
    if i >= 0 and i < m.filteredChannels.Count() then
        m.playingChannelIdx = i
        openOrPlayItem(m.filteredChannels[i])
    end if
end sub

sub onMoviesItemSelected()
    i = m.moviesGrid.itemSelected
    if i >= 0 and i < m.allMovies.Count() then
        openOrPlayItem(m.allMovies[i])
    end if
end sub

sub onSeriesItemSelected()
    i = m.seriesGrid.itemSelected
    if i >= 0 and i < m.allSeries.Count() then
        openOrPlayItem(m.allSeries[i])
    end if
end sub

sub onSearchItemSelected()
    i = m.searchGrid.itemSelected
    if i >= 0 and i < m.filteredSearchItems.Count() then
        openOrPlayItem(m.filteredSearchItems[i])
    end if
end sub

sub onLibraryItemSelected()
    favs = BestCine_LoadFavorites()
    i = m.libraryGrid.itemSelected
    if i >= 0 and i < favs.Count() then
        openOrPlayItem(favs[i])
    end if
end sub

' ============================================================================
' EPISODES & STREAM PLAYER
' ============================================================================
sub openOrPlayItem(it as Object)
    if it = invalid then return
    if it.mediaType = "series" then
        parts = it.id.Split(":")
        isEpisode = false
        if Left(it.id, 5) = "tmdb:" and parts.Count() >= 4 then isEpisode = true
        if Left(it.id, 5) <> "tmdb:" and parts.Count() >= 3 then isEpisode = true
        if not isEpisode then
            openSeriesEpisodes(it)
            return
        end if
    end if
    playMediaItem(it)
end sub

sub openSeriesEpisodes(it as Object)
    clearChildFocuses()
    m.epHeaderLbl.text = it.title + " - Carregando episódios..."
    m.episodeOverlay.visible = true
    m.epTask = CreateObject("roSGNode", "ApiTask")
    m.epTask.baseUrl = BestCine_GetBaseUrl()
    if m.session <> invalid then m.epTask.token = m.session.token
    m.epTask.streamId = it.id
    if it.tmdbId <> invalid then m.epTask.tmdbId = it.tmdbId
    m.epTask.action = "load_episodes"
    m.epTask.ObserveField("result", "onEpisodesLoaded")
    m.epTask.control = "RUN"
end sub

sub onEpisodesLoaded()
    res = m.epTask.result
    if res = invalid or type(res.episodes) <> "roArray" then
        m.episodeOverlay.visible = false
        restoreCurrentViewFocus()
        return
    end if
    m.currentEpisodes = res.episodes
    m.epHeaderLbl.text = "Episódios (" + m.currentEpisodes.Count().ToStr().Trim() + ")"
    root = CreateObject("roSGNode", "ContentNode")
    for each ep in m.currentEpisodes
        n = root.CreateChild("ContentNode")
        n.title = ep.title
    end for
    m.episodeList.content = root
    m.episodeList.SetFocus(true)
end sub

sub onEpisodeSelected()
    idx = m.episodeList.itemSelected
    if idx >= 0 and idx < m.currentEpisodes.Count() then
        ep = m.currentEpisodes[idx]
        m.episodeOverlay.visible = false
        playMediaItem(ep)
    end if
end sub

sub playMediaItem(it as Object)
    if it = invalid then return
    clearChildFocuses()
    m.pendingPlayItem = it
    m.currentStreams = []
    m.currentStreamIdx = 0

    m.osdTitleLbl.text = it.title
    m.osdSourceLbl.text = "Buscando fontes assinadas no BestCine..."
    m.playerGroup.visible = true
    m.playerOsd.visible = true
    m.playerFocus.SetFocus(true)

    m.resTask = CreateObject("roSGNode", "ApiTask")
    m.resTask.baseUrl = BestCine_GetBaseUrl()
    if m.session <> invalid then m.resTask.token = m.session.token
    m.resTask.streamId = it.streamUrl
    if it.mediaType <> invalid then m.resTask.mediaType = it.mediaType
    if it.tmdbId <> invalid then m.resTask.tmdbId = it.tmdbId
    m.resTask.action = "resolve_stream"
    m.resTask.ObserveField("result", "onStreamResolved")
    m.resTask.control = "RUN"
end sub

sub onStreamResolved()
    if not m.playerGroup.visible then return
    res = m.resTask.result
    if res <> invalid and res.ok = true and type(res.streams) = "roArray" and res.streams.Count() > 0 then
        m.currentStreams = res.streams
        m.currentStreamIdx = 0
        playCurrentStreamIndex()
    else
        errMsg = "Erro ao carregar transmissão."
        if res <> invalid and res.error <> invalid then errMsg = res.error
        m.osdSourceLbl.text = errMsg + " (Pressione Voltar para sair)"
        m.playerOsd.visible = true
    end if
end sub

sub playCurrentStreamIndex()
    if not m.playerGroup.visible then return
    if m.currentStreamIdx < 0 or m.currentStreamIdx >= m.currentStreams.Count() then return
    st = m.currentStreams[m.currentStreamIdx]

    vidContent = CreateObject("roSGNode", "ContentNode")
    vidContent.title = m.pendingPlayItem.title
    vidContent.url = st.url
    vidContent.streamFormat = st.format
    vidContent.live = (m.pendingPlayItem.isLive = true)
    if type(st.headers) = "roArray" and st.headers.Count() > 0 then
        vidContent.HttpHeaders = st.headers
    end if

    m.videoPlayer.control = "stop"
    m.videoPlayer.content = vidContent
    m.videoPlayer.control = "play"
    m.playerFocus.SetFocus(true)

    m.osdTitleLbl.text = m.pendingPlayItem.title
    m.osdSourceLbl.text = "Fonte " + (m.currentStreamIdx + 1).ToStr().Trim() + "/" + m.currentStreams.Count().ToStr().Trim() + ": " + st.name
    m.playerOsd.visible = true
    m.osdTimer.control = "start"
end sub

sub onVideoStateChanged()
    if not m.playerGroup.visible then return
    st = m.videoPlayer.state
    if st = "error" then
        if m.currentStreamIdx + 1 < m.currentStreams.Count() then
            m.currentStreamIdx = m.currentStreamIdx + 1
            m.osdSourceLbl.text = "Tentando próxima fonte (" + (m.currentStreamIdx + 1).ToStr().Trim() + "/" + m.currentStreams.Count().ToStr().Trim() + ")..."
            m.playerOsd.visible = true
            playCurrentStreamIndex()
        else
            m.osdSourceLbl.text = "Falha na reprodução. Esq/Dir: outra fonte · Voltar: sair do player."
            m.playerOsd.visible = true
        end if
    end if
end sub

sub onOsdTimer()
    m.playerOsd.visible = false
end sub

sub closePlayer()
    m.osdTimer.control = "stop"
    m.videoPlayer.control = "stop"
    m.videoPlayer.content = invalid
    m.playerGroup.visible = false
    restoreCurrentViewFocus()
end sub

' ============================================================================
' TABS & VISUAL UPDATES
' ============================================================================
sub switchTab(idx as Integer)
    m.navIndex = idx
    m.homeView.visible = (idx = 0)
    m.guiaView.visible = (idx = 1)
    m.moviesView.visible = (idx = 2)
    m.seriesView.visible = (idx = 3)
    m.searchView.visible = (idx = 4)
    m.libraryView.visible = (idx = 5)
    m.settingsView.visible = (idx = 6)
    if idx = 5 then refreshLibraryGrid()
    updateSidebarVisuals()
    renderAllPillBars()
end sub

sub updateSidebarVisuals()
    for i = 0 to m.navCount - 1
        bg = m.top.findNode("navBg" + i.ToStr().Trim())
        txt = m.top.findNode("navTxt" + i.ToStr().Trim())
        if bg <> invalid and txt <> invalid then
            if i = m.navIndex then
                if m.focusZone = "sidebar" then
                    bg.color = "#1D63FF"
                else
                    bg.color = "#16357A"
                end if
                txt.color = "#FFFFFF"
            else
                bg.color = "#0B132B"
                txt.color = "#9CB0D9"
            end if
        end if
    end for
end sub

sub updateHeroButtons()
    if m.focusZone = "hero" and m.heroBtnIdx = 0 then
        m.heroBtnPlayBg.color = "#1D63FF"
    else
        m.heroBtnPlayBg.color = "#16357A"
    end if
    if m.focusZone = "hero" and m.heroBtnIdx = 1 then
        m.heroBtnFavBg.color = "#1D63FF"
    else
        m.heroBtnFavBg.color = "#131F42"
    end if
end sub

sub applyRemoteConfigObject(cfg as Object, srcLabel as String)
    if type(cfg) <> "roAssociativeArray" then return

    if type(cfg.movie_genres) = "roArray" and cfg.movie_genres.Count() > 0 then
        cleanM = []
        for each g in cfg.movie_genres
            if type(g) = "roAssociativeArray" and g.id <> invalid and g.name <> invalid then
                cleanM.Push({ id: g.id.ToStr().Trim(), name: g.name.ToStr().Trim() })
            end if
        end for
        if cleanM.Count() > 0 then
            m.movieGenres = cleanM
            if m.movieGenreIdx >= m.movieGenres.Count() then m.movieGenreIdx = 0
        end if
    end if

    if type(cfg.series_genres) = "roArray" and cfg.series_genres.Count() > 0 then
        cleanS = []
        for each g in cfg.series_genres
            if type(g) = "roAssociativeArray" and g.id <> invalid and g.name <> invalid then
                cleanS.Push({ id: g.id.ToStr().Trim(), name: g.name.ToStr().Trim() })
            end if
        end for
        if cleanS.Count() > 0 then
            m.seriesGenres = cleanS
            if m.seriesGenreIdx >= m.seriesGenres.Count() then m.seriesGenreIdx = 0
        end if
    end if

    noticeMsg = ""
    if cfg.notice <> invalid and type(cfg.notice) = "roString" and cfg.notice.Trim() <> "" then
        noticeMsg = cfg.notice.Trim()
    end if

    if cfg.app_version <> invalid and type(cfg.app_version) = "roString" then
        remVer = cfg.app_version.Trim()
        curVer = BestCine_GetAppVersion()
        if remVer <> "" and LCase(remVer) <> LCase(curVer) then
            verMsg = "Nova versão disponível no GitHub: " + remVer + " (atual: " + curVer + ")"
            if noticeMsg <> "" then
                noticeMsg = verMsg + " · " + noticeMsg
            else
                noticeMsg = verMsg
            end if
        end if
    end if

    if m.remoteNoticePill <> invalid and m.remoteNoticeLbl <> invalid then
        if noticeMsg <> "" then
            m.remoteNoticeLbl.text = noticeMsg
            m.remoteNoticePill.visible = true
        else
            m.remoteNoticePill.visible = false
        end if
    end if

    if m.session <> invalid and m.accServerLbl <> invalid then
        tokPreview = m.session.token
        if Len(tokPreview) > 12 then tokPreview = Left(tokPreview, 12) + "..."
        m.accServerLbl.text = "Servidor: " + BestCine_GetBaseUrl() + "/" + tokPreview + "  (Config: " + srcLabel + ")"
    end if
end sub

' Alerta de nova versao ao abrir o app. Aparece uma vez por abertura e
' pode ser ignorado; "Nao mostrar" grava a versao e para de aparecer para ela.
sub checkAppUpdateAlert(cfg as Object)
    if m.updateAlertShown = true then return
    if cfg = invalid or cfg.app_version = invalid or type(cfg.app_version) <> "roString" then return
    remVer = cfg.app_version.Trim()
    curVer = BestCine_GetAppVersion()
    if remVer = "" or LCase(remVer) = LCase(curVer) then return
    sec = CreateObject("roRegistrySection", "BestCineRemote")
    if sec.Exists("dismissed_version") and sec.Read("dismissed_version") = remVer then return
    if m.top.dialog <> invalid then return
    m.updateAlertShown = true
    m.updateAlertVersion = remVer
    dlg = CreateObject("roSGNode", "StandardMessageDialog")
    dlg.title = "Nova versão disponível"
    msgLinha1 = "Está disponível a versão " + remVer + " do BestCine TV (você está usando a " + curVer + ")."
    msgLinha2 = "Peça a atualização a quem instalou o app para você."
    dlg.message = [msgLinha1, "", msgLinha2]
    dlg.buttons = ["Entendi", "Não mostrar para esta versão"]
    dlg.ObserveField("buttonSelected", "onAppUpdateAlertBtn")
    m.activeDialog = dlg
    m.top.dialog = dlg
end sub

sub onAppUpdateAlertBtn()
    btn = m.activeDialog.buttonSelected
    m.top.dialog = invalid
    if btn = 1 then
        sec = CreateObject("roRegistrySection", "BestCineRemote")
        sec.Write("dismissed_version", m.updateAlertVersion)
        sec.Flush()
    end if
end sub

sub openConfigUrlDialog()
    dlg = CreateObject("roSGNode", "KeyboardDialog")
    dlg.title = "URL do config.json (GitHub)"
    curUrl = BestCine_GetConfigUrl()
    if curUrl = "" then
        curUrl = "https://raw.githubusercontent.com/Killerman47/Bestcine-tv-roku/Beta/config.json"
    end if
    dlg.text = curUrl
    dlg.message = ["Deixe vazio para auto-detectar Beta/main em Killerman47/Bestcine-tv-roku:"]
    dlg.buttons = ["Salvar e Sincronizar", "Usar Padrão", "Cancelar"]
    dlg.ObserveField("buttonSelected", "onConfigUrlDialogBtn")
    m.activeDialog = dlg
    m.top.dialog = dlg
end sub

sub onConfigUrlDialogBtn()
    btn = m.activeDialog.buttonSelected
    txt = m.activeDialog.text.Trim()
    m.top.dialog = invalid
    if btn = 0 then
        BestCine_SaveConfigUrl(txt)
        loadBestCineCatalogs()
    else if btn = 1 then
        BestCine_SaveConfigUrl("")
        loadBestCineCatalogs()
    end if
    focusSettings()
end sub

sub updateSettingsButtons()
    for i = 0 to 4
        bg = m.top.findNode("setBg" + i.ToStr().Trim())
        if bg <> invalid then
            if m.focusZone = "settings" and i = m.settingsBtnIdx then
                bg.color = "#1D63FF"
            else
                bg.color = "#111D3E"
            end if
        end if
    end for
end sub

' ============================================================================
' SEARCH & M3U DIALOGS
' ============================================================================
sub openSearchKeyboard()
    dlg = CreateObject("roSGNode", "KeyboardDialog")
    dlg.title = "Buscar no BestCine TV"
    dlg.message = ["Digite o nome do filme, série ou canal ao vivo:"]
    dlg.buttons = ["Buscar", "Limpar", "Cancelar"]
    dlg.ObserveField("buttonSelected", "onSearchDialogBtn")
    m.activeDialog = dlg
    m.top.dialog = dlg
end sub

sub onSearchDialogBtn()
    btn = m.activeDialog.buttonSelected
    rawQ = m.activeDialog.text.Trim()
    q = LCase(rawQ)
    m.top.dialog = invalid
    if btn = 0 and q <> "" then
        m.searchQueryLbl.text = "Buscando '" + rawQ + "'..."
        localMatches = []
        for each ch in m.allChannels
            if Instr(1, LCase(ch.title), q) > 0 or Instr(1, LCase(ch.category), q) > 0 then
                localMatches.Push(ch)
            end if
        end for
        m.pendingLocalSearch = localMatches
        m.searchTask = CreateObject("roSGNode", "ApiTask")
        m.searchTask.baseUrl = BestCine_GetBaseUrl()
        if m.session <> invalid then m.searchTask.token = m.session.token
        m.searchTask.searchQuery = rawQ
        m.searchTask.action = "search_tmdb"
        m.searchTask.ObserveField("result", "onTmdbSearchLoaded")
        m.searchTask.control = "RUN"
    else if btn = 1 then
        m.searchQueryLbl.text = "Pressione OK para digitar o nome do filme, série ou canal..."
        m.filteredSearchItems = []
        for each mv in m.allMovies : m.filteredSearchItems.Push(mv) : end for
        for each sr in m.allSeries : m.filteredSearchItems.Push(sr) : end for
        populateGrid(m.searchGrid, m.filteredSearchItems)
    end if
    focusSearchBox()
end sub

sub onTmdbSearchLoaded()
    res = m.searchTask.result
    combined = []
    if type(m.pendingLocalSearch) = "roArray" then
        for each ch in m.pendingLocalSearch : combined.Push(ch) : end for
    end if
    if res <> invalid and type(res.items) = "roArray" then
        for each it in res.items : combined.Push(it) : end for
    end if
    m.filteredSearchItems = combined
    populateGrid(m.searchGrid, combined)
    m.searchQueryLbl.text = "Resultados: " + combined.Count().ToStr().Trim() + " encontrado(s) (Baixo navega · OK nova busca)"
end sub

sub openM3uDialog()
    dlg = CreateObject("roSGNode", "KeyboardDialog")
    dlg.title = "Lista M3U Complementar"
    dlg.text = m.m3uUrl
    dlg.message = ["Cole o link HTTP/HTTPS da sua lista M3U (vazio para remover):"]
    dlg.buttons = ["Salvar e Atualizar", "Cancelar"]
    dlg.ObserveField("buttonSelected", "onM3uDialogBtn")
    m.activeDialog = dlg
    m.top.dialog = dlg
end sub

sub onM3uDialogBtn()
    btn = m.activeDialog.buttonSelected
    txt = m.activeDialog.text.Trim()
    m.top.dialog = invalid
    if btn = 0 then
        m.m3uUrl = txt
        secLib = CreateObject("roRegistrySection", "BestCineLibrary")
        secLib.Write("m3u_url", txt)
        secLib.Flush()
        loadBestCineCatalogs()
    end if
    focusSettings()
end sub

' ============================================================================
' REMOTE CONTROL KEY HANDLER (INTUITIVE CATEGORY PILL NAVIGATION)
' ============================================================================
function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false

    ' 1. Episode picker overlay
    if m.episodeOverlay.visible then
        if key = "back" then
            m.episodeOverlay.visible = false
            restoreCurrentViewFocus()
            return true
        end if
        return false
    end if

    ' 2. Fullscreen Video Player
    if m.playerGroup.visible then
        if key = "back" then
            closePlayer()
            return true
        else if key = "OK" or key = "play" then
            m.playerOsd.visible = not m.playerOsd.visible
            if m.playerOsd.visible then m.osdTimer.control = "start"
            return true
        else if key = "right" and m.currentStreams.Count() > 1 then
            m.currentStreamIdx = (m.currentStreamIdx + 1) mod m.currentStreams.Count()
            playCurrentStreamIndex()
            return true
        else if key = "left" and m.currentStreams.Count() > 1 then
            m.currentStreamIdx = (m.currentStreamIdx - 1 + m.currentStreams.Count()) mod m.currentStreams.Count()
            playCurrentStreamIndex()
            return true
        else if key = "up" and m.filteredChannels.Count() > 0 and m.pendingPlayItem.isLive = true then
            m.playingChannelIdx = (m.playingChannelIdx + 1) mod m.filteredChannels.Count()
            playMediaItem(m.filteredChannels[m.playingChannelIdx])
            return true
        else if key = "down" and m.filteredChannels.Count() > 0 and m.pendingPlayItem.isLive = true then
            m.playingChannelIdx = (m.playingChannelIdx - 1 + m.filteredChannels.Count()) mod m.filteredChannels.Count()
            playMediaItem(m.filteredChannels[m.playingChannelIdx])
            return true
        end if
        return true
    end if

    if m.loginScreen.visible then return false

    ' Global shortcut: Options (*) key ALWAYS jumps straight to Sidebar!
    if key = "options" then
        focusSidebar()
        return true
    end if

    ' 3. Sidebar Navigation (Entering Guia TV, Filmes, Séries lands FIRST on the Category Pill Bar!)
    if m.focusZone = "sidebar" then
        if key = "up" then
            if m.navIndex > 0 then switchTab(m.navIndex - 1)
            return true
        else if key = "down" then
            if m.navIndex < m.navCount - 1 then switchTab(m.navIndex + 1)
            return true
        else if key = "right" or key = "OK" then
            if m.navIndex = 0 then
                m.heroBtnIdx = 0
                focusHero()
            else if m.navIndex = 1 or m.navIndex = 2 or m.navIndex = 3 then
                focusCatBar(m.navIndex)
            else if m.navIndex = 4 then
                focusSearchBox()
            else if m.navIndex = 5 then
                tryFocusGrid(m.libraryGrid)
            else if m.navIndex = 6 then
                m.settingsBtnIdx = 0
                focusSettings()
            end if
            return true
        else if key = "back" then
            if m.navIndex <> 0 then
                switchTab(0)
                return true
            end if
            return false
        end if
        return false
    end if

    ' 4. Home Hero Buttons
    if m.navIndex = 0 and m.focusZone = "hero" then
        if key = "back" then
            focusSidebar()
            return true
        else if key = "left" then
            if m.heroBtnIdx > 0 then
                m.heroBtnIdx = 0
                updateHeroButtons()
            else
                focusSidebar()
            end if
            return true
        else if key = "right" then
            if m.heroBtnIdx < 1 then
                m.heroBtnIdx = 1
                updateHeroButtons()
            end if
            return true
        else if key = "down" then
            tryFocusGrid(m.homeRowList)
            return true
        else if key = "OK" then
            if m.currentHeroItem <> invalid then
                if m.heroBtnIdx = 0 then
                    openOrPlayItem(m.currentHeroItem)
                else
                    BestCine_ToggleFavorite(m.currentHeroItem)
                    setHeroItem(m.currentHeroItem)
                end if
            end if
            return true
        end if
        return true
    end if

    ' 5. Interactive Category Pill Bars (Guia TV, Filmes, Séries)
    if m.focusZone = "catbar" then
        if key = "back" then
            focusSidebar()
            return true
        else if key = "left" then
            if m.navIndex = 1 then
                if m.tvCatIdx > 0 then
                    m.tvCatIdx = m.tvCatIdx - 1
                    applyTvCategoryFilter()
                else
                    focusSidebar()
                end if
            else if m.navIndex = 2 then
                if m.movieGenreIdx > 0 then
                    m.movieGenreIdx = m.movieGenreIdx - 1
                    m.movieWinStart = adjustWindowStart(m.movieGenreIdx, m.movieWinStart, m.movieGenres.Count())
                    renderAllPillBars()
                    m.pendingCatTab = 2
                    m.catDebounceTimer.control = "stop"
                    m.catDebounceTimer.control = "start"
                else
                    focusSidebar()
                end if
            else if m.navIndex = 3 then
                if m.seriesGenreIdx > 0 then
                    m.seriesGenreIdx = m.seriesGenreIdx - 1
                    m.seriesWinStart = adjustWindowStart(m.seriesGenreIdx, m.seriesWinStart, m.seriesGenres.Count())
                    renderAllPillBars()
                    m.pendingCatTab = 3
                    m.catDebounceTimer.control = "stop"
                    m.catDebounceTimer.control = "start"
                else
                    focusSidebar()
                end if
            end if
            return true
        else if key = "right" then
            if m.navIndex = 1 and m.tvCatIdx < m.tvCategories.Count() - 1 then
                m.tvCatIdx = m.tvCatIdx + 1
                applyTvCategoryFilter()
            else if m.navIndex = 2 and m.movieGenreIdx < m.movieGenres.Count() - 1 then
                m.movieGenreIdx = m.movieGenreIdx + 1
                m.movieWinStart = adjustWindowStart(m.movieGenreIdx, m.movieWinStart, m.movieGenres.Count())
                renderAllPillBars()
                m.pendingCatTab = 2
                m.catDebounceTimer.control = "stop"
                m.catDebounceTimer.control = "start"
            else if m.navIndex = 3 and m.seriesGenreIdx < m.seriesGenres.Count() - 1 then
                m.seriesGenreIdx = m.seriesGenreIdx + 1
                m.seriesWinStart = adjustWindowStart(m.seriesGenreIdx, m.seriesWinStart, m.seriesGenres.Count())
                renderAllPillBars()
                m.pendingCatTab = 3
                m.catDebounceTimer.control = "stop"
                m.catDebounceTimer.control = "start"
            end if
            return true
        else if key = "OK" then
            m.catDebounceTimer.control = "stop"
            if m.navIndex = 1 then
                applyTvCategoryFilter()
                tryFocusGrid(m.guiaGrid)
            else if m.navIndex = 2 then
                g = m.movieGenres[m.movieGenreIdx]
                if g.id <> m.movieLoadedGenreId then
                    loadTmdbCategory("movie", g.id)
                else
                    tryFocusGrid(m.moviesGrid)
                end if
            else if m.navIndex = 3 then
                g = m.seriesGenres[m.seriesGenreIdx]
                if g.id <> m.seriesLoadedGenreId then
                    loadTmdbCategory("series", g.id)
                else
                    tryFocusGrid(m.seriesGrid)
                end if
            end if
            return true
        else if key = "down" then
            m.catDebounceTimer.control = "stop"
            if m.navIndex = 1 then
                tryFocusGrid(m.guiaGrid)
            else if m.navIndex = 2 then
                g = m.movieGenres[m.movieGenreIdx]
                if g.id <> m.movieLoadedGenreId then loadTmdbCategory("movie", g.id)
                tryFocusGrid(m.moviesGrid)
            else if m.navIndex = 3 then
                g = m.seriesGenres[m.seriesGenreIdx]
                if g.id <> m.seriesLoadedGenreId then loadTmdbCategory("series", g.id)
                tryFocusGrid(m.seriesGrid)
            end if
            return true
        end if
        return true
    end if

    ' 6. Search Box
    if m.navIndex = 4 and m.focusZone = "searchbox" then
        if key = "left" or key = "back" then
            focusSidebar()
            return true
        else if key = "down" then
            tryFocusGrid(m.searchGrid)
            return true
        else if key = "OK" then
            openSearchKeyboard()
            return true
        end if
        return true
    end if

    ' 7. Settings Buttons
    if m.navIndex = 6 and m.focusZone = "settings" then
        if key = "up" then
            if m.settingsBtnIdx > 0 then
                m.settingsBtnIdx = m.settingsBtnIdx - 1
                updateSettingsButtons()
            end if
            return true
        else if key = "down" then
            if m.settingsBtnIdx < 4 then
                m.settingsBtnIdx = m.settingsBtnIdx + 1
                updateSettingsButtons()
            end if
            return true
        else if key = "left" or key = "back" then
            focusSidebar()
            return true
        else if key = "OK" then
            if m.settingsBtnIdx = 0 then
                loadBestCineCatalogs()
            else if m.settingsBtnIdx = 1 then
                openConfigUrlDialog()
            else if m.settingsBtnIdx = 2 then
                openM3uDialog()
            else if m.settingsBtnIdx = 3 then
                showLoginScreen()
            else if m.settingsBtnIdx = 4 then
                BestCine_ClearSession()
                showLoginScreen()
            end if
            return true
        end if
        return true
    end if

    ' 8. Content Grids & RowList
    if m.focusZone = "content" then
        if key = "left" then
            focusSidebar()
            return true
        else if key = "back" then
            ' On Guia TV / Filmes / Séries: 1st Back returns to Category Pill Bar (so you can filter from ANY row), 2nd Back returns to Sidebar!
            if m.navIndex = 1 or m.navIndex = 2 or m.navIndex = 3 then
                focusCatBar(m.navIndex)
            else
                focusSidebar()
            end if
            return true
        else if key = "up" then
            if m.navIndex = 0 then
                focusHero()
                return true
            else if m.navIndex = 1 or m.navIndex = 2 or m.navIndex = 3 then
                focusCatBar(m.navIndex)
                return true
            else if m.navIndex = 4 then
                focusSearchBox()
                return true
            end if
        end if
    end if

    return false
end function
