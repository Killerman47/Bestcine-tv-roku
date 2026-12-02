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

    m.detailOverlay = m.top.findNode("detailOverlay")
    m.detailFocus = m.top.findNode("detailFocus")
    m.detailBackdrop = m.top.findNode("detailBackdrop")
    m.detailPoster = m.top.findNode("detailPoster")
    m.detailTagLbl = m.top.findNode("detailTagLbl")
    m.detailRatingBadge = m.top.findNode("detailRatingBadge")
    m.detailRatingLbl = m.top.findNode("detailRatingLbl")
    m.detailTitleLbl = m.top.findNode("detailTitleLbl")
    m.detailMetaLbl = m.top.findNode("detailMetaLbl")
    m.detailDescLbl = m.top.findNode("detailDescLbl")
    m.detailCastLbl = m.top.findNode("detailCastLbl")
    m.detailDirLbl = m.top.findNode("detailDirLbl")
    m.detailSimilarLbl = m.top.findNode("detailSimilarLbl")
    m.detailSimilarRow = m.top.findNode("detailSimilarRow")

    m.skipPillGroup = m.top.findNode("skipPillGroup")
    m.skipPillLbl = m.top.findNode("skipPillLbl")
    m.nextEpPillGroup = m.top.findNode("nextEpPillGroup")
    m.nextEpPillLbl = m.top.findNode("nextEpPillLbl")
    m.osdSubTrackLbl = m.top.findNode("osdSubTrackLbl")
    m.osdProgressGroup = m.top.findNode("osdProgressGroup")
    m.osdProgressFill = m.top.findNode("osdProgressFill")
    m.osdTimeLbl = m.top.findNode("osdTimeLbl")
    m.heroBrandBadge = m.top.findNode("heroBrandBadge")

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

    m.detailSimilarRow.ObserveField("rowItemSelected", "onDetailSimilarSelected")
    m.videoPlayer.ObserveField("state", "onVideoStateChanged")
    m.videoPlayer.ObserveField("position", "onVideoPositionChanged")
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
    m.catalogBaseRows = []
    m.detailItem = invalid
    m.detailSimilarItems = []
    m.detailBtnIdx = 0
    m.detailFocusArea = "buttons"
    m.detailHasBtn1 = true
    m.detailBtn1Mode = "episodes"
    m.currentEpisodeIdx = -1
    m.nextEpisodeItem = invalid
    m.pendingResumeSec = 0
    m.resumeApplied = false
    m.lastProgressSaveSec = -999
    m.introStart = -1
    m.introEnd = -1
    m.outroStart = -1
    m.introSkipped = false
    m.availableSubtitles = []
    m.selectedSubIdx = -1
    m.isVideoPaused = false
    m.returnToDetailOnEpClose = false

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
    m.detailSimilarRow.SetFocus(false)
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

    ' Store base catalog rows and rebuild Home RowList with Continuar Assistindo on top!
    m.catalogBaseRows = res.rows
    rebuildHomeRowList()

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

    if m.heroBrandBadge <> invalid then
        if it.isLive = true then
            m.heroBrandBadge.visible = false
            m.heroMetaLbl.translation = [0, 96]
        else
            m.heroBrandBadge.visible = true
            m.heroMetaLbl.translation = [56, 96]
        end if
    end if

    if BestCine_IsFavorite(it.id) then
        m.heroBtnFavTxt.text = "Na Minha Lista"
    else
        m.heroBtnFavTxt.text = "+  Minha Lista"
    end if
end sub

sub rebuildHomeRowList()
    combinedRows = []
    progList = BestCine_LoadProgressList()
    if type(progList) = "roArray" and progList.Count() > 0 then
        combinedRows.Push({ title: "Continuar Assistindo", isLiveRow: false, items: progList })
    end if
    if type(m.catalogBaseRows) = "roArray" then
        for each br in m.catalogBaseRows
            combinedRows.Push(br)
        end for
    end if
    m.allRows = combinedRows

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
' FICHA TECNICA (DETAILS OVERLAY), EPISODES & ENHANCED STREAM PLAYER (v1.1.27)
' ============================================================================
sub openOrPlayItem(it as Object)
    if it = invalid then return
    if it.isLive = true or it.mediaType = "tv" then
        m.currentEpisodeIdx = -1
        m.nextEpisodeItem = invalid
        playMediaItem(it, false)
        return
    end if

    if it.mediaType = "series" then
        parts = it.id.Split(":")
        isEpisode = false
        if Left(it.id, 5) = "tmdb:" and parts.Count() >= 4 then isEpisode = true
        if Left(it.id, 5) <> "tmdb:" and parts.Count() >= 3 then isEpisode = true
        if isEpisode then
            playMediaItem(it, false)
            return
        end if
    end if

    openDetailsOverlay(it)
end sub

sub openDetailsOverlay(it as Object)
    if it = invalid then return
    clearChildFocuses()
    m.detailItem = it
    m.detailSimilarItems = []
    m.detailBtnIdx = 0
    m.detailFocusArea = "buttons"

    if it.mediaType = "series" then
        m.detailTagLbl.text = "SÉRIE · FICHA TÉCNICA"
    else
        m.detailTagLbl.text = "FILME · FICHA TÉCNICA"
    end if
    m.detailTitleLbl.text = it.title
    m.detailMetaLbl.text = it.subtitle
    m.detailDescLbl.text = it.description
    m.detailCastLbl.text = "Elenco: carregando informações do TMDB..."
    m.detailDirLbl.text = ""
    m.detailRatingBadge.visible = false
    m.detailRatingLbl.text = ""
    m.detailSimilarLbl.text = "Títulos Similares & Recomendados (carregando...)"
    m.detailSimilarRow.content = CreateObject("roSGNode", "ContentNode")

    if it.backdrop <> invalid and it.backdrop <> "" then
        m.detailBackdrop.uri = it.backdrop
    else
        m.detailBackdrop.uri = "pkg:/images/login_fundo.jpg"
    end if
    if it.poster <> invalid and it.poster <> "" then
        m.detailPoster.uri = it.poster
    else
        m.detailPoster.uri = "pkg:/images/fallback_poster.png"
    end if

    refreshDetailButtons()
    m.detailOverlay.visible = true
    m.detailFocus.SetFocus(true)

    m.detTask = CreateObject("roSGNode", "ApiTask")
    m.detTask.baseUrl = BestCine_GetBaseUrl()
    if m.session <> invalid then m.detTask.token = m.session.token
    m.detTask.mediaType = it.mediaType
    m.detTask.mediaId = it.id
    if it.tmdbId <> invalid then m.detTask.tmdbId = it.tmdbId
    m.detTask.action = "load_details"
    m.detTask.ObserveField("result", "onDetailsLoaded")
    m.detTask.control = "RUN"
end sub

sub onDetailsLoaded()
    if not m.detailOverlay.visible or m.detailItem = invalid then return
    res = m.detTask.result
    if res = invalid or res.ok <> true then
        m.detailCastLbl.text = "Elenco: indisponível no momento"
        m.detailSimilarLbl.text = "Pressione OK em Assistir ou Voltar para retornar"
        return
    end if

    if res.imdbId <> invalid and res.imdbId <> "" then
        m.detailItem.imdbId = res.imdbId
        m.detailRatingBadge.uri = "pkg:/images/badge_imdb.png"
    else
        m.detailRatingBadge.uri = "pkg:/images/badge_tmdb.png"
    end if

    if res.ratingStr <> invalid and res.ratingStr <> "" then
        m.detailRatingBadge.visible = true
        m.detailRatingLbl.text = res.ratingStr + " / 10"
    end if

    metaParts = []
    if res.yearStr <> "" then metaParts.Push(res.yearStr)
    if res.runtimeStr <> "" then metaParts.Push(res.runtimeStr)
    if res.genresStr <> "" then metaParts.Push(res.genresStr)
    if metaParts.Count() > 0 then
        mStr = ""
        for i = 0 to metaParts.Count() - 1
            if i > 0 then mStr = mStr + " · "
            mStr = mStr + metaParts[i]
        end for
        m.detailMetaLbl.text = mStr
    end if

    if res.overview <> invalid and res.overview <> "" then
        m.detailDescLbl.text = res.overview
        m.detailItem.description = res.overview
    end if

    if res.castStr <> invalid and res.castStr <> "" then
        m.detailCastLbl.text = "Elenco: " + res.castStr
    else
        m.detailCastLbl.text = ""
    end if

    if res.directorStr <> invalid and res.directorStr <> "" then
        dirLabel = "Direção: "
        if m.detailItem.mediaType = "series" then dirLabel = "Criação: "
        m.detailDirLbl.text = dirLabel + res.directorStr
    end if

    if type(res.similar) = "roArray" and res.similar.Count() > 0 then
        m.detailSimilarItems = res.similar
        m.detailSimilarLbl.text = "Títulos Similares & Recomendados (" + res.similar.Count().ToStr().Trim() + ") · Baixo navega · Voltar fecha"
        root = CreateObject("roSGNode", "ContentNode")
        rNode = root.CreateChild("ContentNode")
        rNode.title = ""
        for each si in res.similar
            cn = rNode.CreateChild("ContentNode")
            fillContentNode(cn, si)
        end for
        m.detailSimilarRow.content = root
    else
        m.detailSimilarLbl.text = "Pressione OK nos botões acima ou Voltar para fechar"
    end if
end sub

sub refreshDetailButtons()
    if m.detailItem = invalid then return
    savedPos = BestCine_GetItemProgress(m.detailItem.id)
    btn0Txt = m.top.findNode("detTxt0")
    btn1Grp = m.top.findNode("detBtn1")
    btn1Txt = m.top.findNode("detTxt1")
    btn2Grp = m.top.findNode("detBtn2")
    btn2Txt = m.top.findNode("detTxt2")

    if m.detailItem.mediaType = "series" then
        btn0Txt.text = "Ver Episódios"
        m.detailHasBtn1 = false
        btn1Grp.visible = false
        btn2Grp.translation = [312, 0]
    else
        if savedPos >= 15 then
            btn0Txt.text = "Continuar de " + BestCine_FormatTimeMMSS(savedPos)
            m.detailHasBtn1 = true
            m.detailBtn1Mode = "restart"
            btn1Grp.visible = true
            btn1Txt.text = "Recomeçar"
            btn2Grp.translation = [604, 0]
        else
            btn0Txt.text = "Assistir Agora"
            m.detailHasBtn1 = false
            btn1Grp.visible = false
            btn2Grp.translation = [312, 0]
        end if
    end if

    if BestCine_IsFavorite(m.detailItem.id) then
        btn2Txt.text = "Na Minha Lista"
    else
        btn2Txt.text = "+  Minha Lista"
    end if

    updateDetailButtonColors()
end sub

sub updateDetailButtonColors()
    for i = 0 to 2
        bg = m.top.findNode("detBg" + i.ToStr().Trim())
        if bg <> invalid then
            if m.detailFocusArea = "buttons" and i = m.detailBtnIdx then
                bg.color = "#1D63FF"
            else if i = 0 then
                bg.color = "#16357A"
            else
                bg.color = "#131F42"
            end if
        end if
    end for
end sub

sub onDetailSimilarSelected()
    idx = m.detailSimilarRow.rowItemSelected
    if type(idx) = "roArray" and idx.Count() = 2 then
        cIdx = idx[1]
        if cIdx >= 0 and cIdx < m.detailSimilarItems.Count() then
            openDetailsOverlay(m.detailSimilarItems[cIdx])
        end if
    end if
end sub

sub closeDetailsOverlay()
    m.detailOverlay.visible = false
    m.detailFocusArea = "buttons"
    restoreCurrentViewFocus()
end sub

sub openSeriesEpisodes(it as Object)
    clearChildFocuses()
    m.returnToDetailOnEpClose = m.detailOverlay.visible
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
        if m.returnToDetailOnEpClose and m.detailOverlay.visible then
            m.detailFocus.SetFocus(true)
        else
            restoreCurrentViewFocus()
        end if
        return
    end if
    m.currentEpisodes = res.episodes
    m.epHeaderLbl.text = "Episódios (" + m.currentEpisodes.Count().ToStr().Trim() + ")"
    root = CreateObject("roSGNode", "ContentNode")
    for each ep in m.currentEpisodes
        n = root.CreateChild("ContentNode")
        epSaved = BestCine_GetItemProgress(ep.id)
        if epSaved >= 15 then
            n.title = ep.title + "  [Continuar " + BestCine_FormatTimeMMSS(epSaved) + "]"
        else
            n.title = ep.title
        end if
    end for
    m.episodeList.content = root
    m.episodeList.SetFocus(true)
end sub

sub onEpisodeSelected()
    idx = m.episodeList.itemSelected
    if idx >= 0 and idx < m.currentEpisodes.Count() then
        ep = m.currentEpisodes[idx]
        m.currentEpisodeIdx = idx
        if idx + 1 < m.currentEpisodes.Count() then
            m.nextEpisodeItem = m.currentEpisodes[idx + 1]
        else
            m.nextEpisodeItem = invalid
        end if
        m.episodeOverlay.visible = false
        m.detailOverlay.visible = false
        playMediaItem(ep, false)
    end if
end sub

sub playMediaItem(it as Object, forceRestart = false as Boolean)
    if it = invalid then return
    clearChildFocuses()
    m.pendingPlayItem = it
    m.currentStreams = []
    m.currentStreamIdx = 0
    m.isVideoPaused = false
    m.resumeApplied = false
    m.lastProgressSaveSec = -999
    m.introStart = -1
    m.introEnd = -1
    m.outroStart = -1
    m.introSkipped = false
    m.availableSubtitles = []
    m.selectedSubIdx = -1

    m.skipPillGroup.visible = false
    m.nextEpPillGroup.visible = false
    m.osdSubTrackLbl.text = ""
    clearOsdBadges()

    if it.isLive = true then
        m.pendingResumeSec = 0
        m.osdProgressGroup.visible = false
    else
        if forceRestart then
            BestCine_RemoveProgress(it.id)
            m.pendingResumeSec = 0
        else
            m.pendingResumeSec = BestCine_GetItemProgress(it.id)
        end if
        m.osdProgressGroup.visible = true
        m.osdProgressFill.width = 0
        m.osdTimeLbl.text = "00:00 / 00:00"
    end if

    m.osdTitleLbl.text = it.title
    if m.pendingResumeSec >= 15 then
        m.osdSourceLbl.text = "Buscando fontes... (Retomando de " + BestCine_FormatTimeMMSS(m.pendingResumeSec) + ")"
    else
        m.osdSourceLbl.text = "Buscando fontes assinadas no BestCine..."
    end if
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

    if it.isLive <> true and it.mediaType <> "tv" then
        m.extrasTask = CreateObject("roSGNode", "ApiTask")
        m.extrasTask.mediaType = it.mediaType
        m.extrasTask.mediaId = it.id
        if it.tmdbId <> invalid then m.extrasTask.tmdbId = it.tmdbId
        m.extrasTask.action = "load_player_extras"
        m.extrasTask.ObserveField("result", "onPlayerExtrasLoaded")
        m.extrasTask.control = "RUN"
    end if
end sub

sub onPlayerExtrasLoaded()
    if not m.playerGroup.visible then return
    res = m.extrasTask.result
    if res = invalid then return

    if res.introStart <> invalid and res.introEnd <> invalid and res.introEnd > res.introStart then
        m.introStart = res.introStart
        m.introEnd = res.introEnd
    end if
    if res.outroStart <> invalid and res.outroStart > 60 then
        m.outroStart = res.outroStart
    end if

    if type(res.subtitles) = "roArray" and res.subtitles.Count() > 0 then
        m.availableSubtitles = res.subtitles
        if m.videoPlayer.content <> invalid then
            m.videoPlayer.content.SubtitleTracks = m.availableSubtitles
        end if
        m.osdSubTrackLbl.text = "Legendas: " + m.availableSubtitles.Count().ToStr().Trim() + " disp. (* ativa)"
    end if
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

sub clearOsdBadges()
    for i = 0 to 3
        b = m.top.findNode("osdBadge" + i.ToStr().Trim())
        if b <> invalid then b.visible = false
    end for
end sub

sub updateOsdQualityBadges(streamName as String, streamUrl as String)
    clearOsdBadges()
    low = LCase(streamName + " " + streamUrl)
    uris = []
    if Instr(1, low, "4k") > 0 or Instr(1, low, "2160") > 0 or Instr(1, low, "uhd") > 0 then
        uris.Push("pkg:/images/badge_4k.png")
    else if Instr(1, low, "1080") > 0 or Instr(1, low, "fhd") > 0 then
        uris.Push("pkg:/images/badge_1080.png")
    else if Instr(1, low, "720") > 0 then
        uris.Push("pkg:/images/badge_720.png")
    end if

    if Instr(1, low, "vision") > 0 or Instr(1, low, "dovi") > 0 or Instr(1, low, " dv ") > 0 then
        uris.Push("pkg:/images/badge_dv.png")
    else if Instr(1, low, "hdr") > 0 then
        uris.Push("pkg:/images/badge_hdr.png")
    end if

    if Instr(1, low, "atmos") > 0 then
        uris.Push("pkg:/images/badge_atmos.png")
    end if

    if Instr(1, low, "web-dl") > 0 or Instr(1, low, "webdl") > 0 then
        uris.Push("pkg:/images/badge_webdl.png")
    end if

    lim = 4
    if uris.Count() < lim then lim = uris.Count()
    for i = 0 to lim - 1
        b = m.top.findNode("osdBadge" + i.ToStr().Trim())
        if b <> invalid then
            b.uri = uris[i]
            b.visible = true
        end if
    end for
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
    if m.pendingResumeSec >= 15 and m.pendingPlayItem.isLive <> true then
        vidContent.PlayStart = m.pendingResumeSec
    end if
    if m.availableSubtitles.Count() > 0 then
        vidContent.SubtitleTracks = m.availableSubtitles
    end if

    m.videoPlayer.control = "stop"
    m.videoPlayer.content = vidContent
    m.videoPlayer.control = "play"
    m.isVideoPaused = false
    m.playerFocus.SetFocus(true)

    updateOsdQualityBadges(st.name, st.url)
    m.osdTitleLbl.text = m.pendingPlayItem.title
    srcTxt = "Fonte " + (m.currentStreamIdx + 1).ToStr().Trim() + "/" + m.currentStreams.Count().ToStr().Trim() + ": " + st.name
    if m.pendingResumeSec >= 15 and not m.resumeApplied then
        srcTxt = srcTxt + " · Retomando " + BestCine_FormatTimeMMSS(m.pendingResumeSec)
    end if
    m.osdSourceLbl.text = srcTxt
    m.playerOsd.visible = true
    m.osdTimer.control = "start"
end sub

sub cycleExternalSubtitle()
    if m.availableSubtitles.Count() = 0 then
        m.osdSubTrackLbl.text = "Legenda: nenhuma encontrada no OpenSubtitles"
        m.playerOsd.visible = true
        m.osdTimer.control = "start"
        return
    end if

    m.selectedSubIdx = m.selectedSubIdx + 1
    if m.selectedSubIdx >= m.availableSubtitles.Count() then
        m.selectedSubIdx = -1
        m.videoPlayer.globalCaptionMode = "Off"
        m.osdSubTrackLbl.text = "Legenda: Desligada (* ativa)"
    else
        tr = m.availableSubtitles[m.selectedSubIdx]
        if m.videoPlayer.content <> invalid then
            m.videoPlayer.content.SubtitleTracks = m.availableSubtitles
        end if
        m.videoPlayer.globalCaptionMode = "On"
        m.videoPlayer.subtitleTrack = tr.TrackName
        m.osdSubTrackLbl.text = "Legenda: " + tr.Description + " (" + (m.selectedSubIdx + 1).ToStr().Trim() + "/" + m.availableSubtitles.Count().ToStr().Trim() + ")"
    end if
    m.playerOsd.visible = true
    m.osdTimer.control = "start"
end sub

sub onVideoPositionChanged()
    if not m.playerGroup.visible or m.pendingPlayItem = invalid then return
    if m.pendingPlayItem.isLive = true then return

    curPosSec = Int(m.videoPlayer.position)
    durSec = Int(m.videoPlayer.duration)

    if durSec > 0 then
        m.osdTimeLbl.text = BestCine_FormatTimeMMSS(curPosSec) + " / " + BestCine_FormatTimeMMSS(durSec)
        fillW = Int((curPosSec * 1560) / durSec)
        if fillW < 0 then fillW = 0
        if fillW > 1560 then fillW = 1560
        m.osdProgressFill.width = fillW
    else
        m.osdTimeLbl.text = BestCine_FormatTimeMMSS(curPosSec)
    end if

    if curPosSec >= 15 and (curPosSec - m.lastProgressSaveSec >= 15 or curPosSec < m.lastProgressSaveSec) then
        m.lastProgressSaveSec = curPosSec
        BestCine_SaveProgress(m.pendingPlayItem, curPosSec, durSec)
    end if

    showSkip = false
    if m.introEnd > m.introStart and m.introEnd > 5 and not m.introSkipped then
        if curPosSec >= m.introStart and curPosSec < (m.introEnd - 2) then
            showSkip = true
        end if
    end if
    m.skipPillGroup.visible = showSkip

    showNext = false
    if not showSkip and m.nextEpisodeItem <> invalid then
        if (m.outroStart > 60 and curPosSec >= m.outroStart) or (durSec > 180 and (durSec - curPosSec) <= 60) then
            showNext = true
            m.nextEpPillLbl.text = "OK: Próximo >> " + m.nextEpisodeItem.title
        end if
    end if
    m.nextEpPillGroup.visible = showNext
end sub

sub onVideoStateChanged()
    if not m.playerGroup.visible then return
    st = m.videoPlayer.state
    if st = "playing" then
        if m.pendingResumeSec >= 15 and not m.resumeApplied and m.pendingPlayItem <> invalid and m.pendingPlayItem.isLive <> true then
            m.resumeApplied = true
            if Int(m.videoPlayer.position) < 5 then
                m.videoPlayer.seek = m.pendingResumeSec
            end if
        end if
    else if st = "finished" then
        if m.pendingPlayItem <> invalid and m.pendingPlayItem.isLive <> true then
            BestCine_RemoveProgress(m.pendingPlayItem.id)
        end if
        if m.nextEpisodeItem <> invalid then
            playNextEpisodeNow()
        else
            closePlayer()
        end if
    else if st = "error" then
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

sub playNextEpisodeNow()
    if m.nextEpisodeItem = invalid then return
    nxt = m.nextEpisodeItem
    m.currentEpisodeIdx = m.currentEpisodeIdx + 1
    if m.currentEpisodeIdx + 1 < m.currentEpisodes.Count() then
        m.nextEpisodeItem = m.currentEpisodes[m.currentEpisodeIdx + 1]
    else
        m.nextEpisodeItem = invalid
    end if
    playMediaItem(nxt, false)
end sub

sub onOsdTimer()
    m.playerOsd.visible = false
end sub

sub closePlayer()
    if m.pendingPlayItem <> invalid and m.pendingPlayItem.isLive <> true then
        curPos = Int(m.videoPlayer.position)
        curDur = Int(m.videoPlayer.duration)
        if curPos >= 15 then
            BestCine_SaveProgress(m.pendingPlayItem, curPos, curDur)
        end if
    end if

    m.osdTimer.control = "stop"
    m.videoPlayer.control = "stop"
    m.videoPlayer.content = invalid
    m.skipPillGroup.visible = false
    m.nextEpPillGroup.visible = false
    m.playerGroup.visible = false

    if m.catalogBaseRows <> invalid and m.catalogBaseRows.Count() > 0 then
        rebuildHomeRowList()
    end if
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
    for i = 0 to 5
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
' EXTRA TV ADD-ONS (MANIFEST.JSON PROVIDERS FROM APK CURATION)
' ============================================================================
sub openExtraTvAddonsDialog()
    m.curatedTvAddons = [
        { name: "Fenix TV", url: "https://fenixtv.fenixhub.online/manifest.json" },
        { name: "Meu Futebol", url: "https://meufutebol.oneplayhd.com/manifest.json" },
        { name: "Pluto TV", url: "https://dev.nebulawp.org/stremio/pluto-tv-addon/manifest.json" }
    ]
    btns = []
    for each ca in m.curatedTvAddons
        if BestCine_HasExtraTvAddon(ca.url) then
            btns.Push("[ATIVO] " + ca.name)
        else
            btns.Push("[+] Ativar " + ca.name)
        end if
    end for
    btns.Push("Adicionar URL manual de manifest.json")
    btns.Push("Desativar todos os extras")
    btns.Push("Fechar")

    curCount = BestCine_LoadExtraTvAddons().Count()
    dlg = CreateObject("roSGNode", "StandardMessageDialog")
    dlg.title = "Provedores Extras de TV (" + curCount.ToStr().Trim() + " ativo(s))"
    dlg.message = ["Ative add-ons públicos de canais (manifest.json) ou adicione sua própria URL para somar canais no Guia TV:"]
    dlg.buttons = btns
    dlg.ObserveField("buttonSelected", "onExtraTvAddonsBtn")
    m.activeDialog = dlg
    m.top.dialog = dlg
end sub

sub onExtraTvAddonsBtn()
    btn = m.activeDialog.buttonSelected
    m.top.dialog = invalid
    if btn >= 0 and btn < m.curatedTvAddons.Count() then
        ca = m.curatedTvAddons[btn]
        BestCine_ToggleExtraTvAddon(ca.name, ca.url)
        loadBestCineCatalogs()
        focusSettings()
    else if btn = m.curatedTvAddons.Count() then
        openCustomTvAddonDialog()
    else if btn = m.curatedTvAddons.Count() + 1 then
        BestCine_SaveExtraTvAddons([])
        loadBestCineCatalogs()
        focusSettings()
    else
        focusSettings()
    end if
end sub

sub openCustomTvAddonDialog()
    dlg = CreateObject("roSGNode", "KeyboardDialog")
    dlg.title = "URL do Add-on de TV (manifest.json)"
    dlg.text = "https://"
    dlg.message = ["Cole o link do manifest.json de um provedor de canais (type tv/channel):"]
    dlg.buttons = ["Adicionar e Atualizar", "Cancelar"]
    dlg.ObserveField("buttonSelected", "onCustomTvAddonBtn")
    m.activeDialog = dlg
    m.top.dialog = dlg
end sub

sub onCustomTvAddonBtn()
    btn = m.activeDialog.buttonSelected
    txt = m.activeDialog.text.Trim()
    m.top.dialog = invalid
    if btn = 0 and Len(txt) > 10 then
        BestCine_ToggleExtraTvAddon("TV Extra", txt)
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
            if m.returnToDetailOnEpClose and m.detailOverlay.visible then
                m.detailFocusArea = "buttons"
                updateDetailButtonColors()
                m.detailFocus.SetFocus(true)
            else
                restoreCurrentViewFocus()
            end if
            return true
        end if
        return false
    end if

    ' 2. Fullscreen Video Player (Skip Intro, Next Episode, Subtitles, Pause, Rewind/FF, Source Switch, Live Zap)
    if m.playerGroup.visible then
        if key = "back" then
            closePlayer()
            return true
        else if key = "OK" then
            if m.skipPillGroup.visible and m.introEnd > 0 then
                m.introSkipped = true
                m.skipPillGroup.visible = false
                m.videoPlayer.seek = m.introEnd
                m.osdSourceLbl.text = "Abertura pulada para " + BestCine_FormatTimeMMSS(m.introEnd)
                m.playerOsd.visible = true
                m.osdTimer.control = "start"
                return true
            else if m.nextEpPillGroup.visible and m.nextEpisodeItem <> invalid then
                playNextEpisodeNow()
                return true
            else
                m.playerOsd.visible = not m.playerOsd.visible
                if m.playerOsd.visible then m.osdTimer.control = "start"
                return true
            end if
        else if key = "play" then
            if m.pendingPlayItem <> invalid and m.pendingPlayItem.isLive <> true then
                if m.isVideoPaused then
                    m.videoPlayer.control = "resume"
                    m.isVideoPaused = false
                else
                    m.videoPlayer.control = "pause"
                    m.isVideoPaused = true
                end if
            end if
            m.playerOsd.visible = true
            m.osdTimer.control = "start"
            return true
        else if key = "rewind" and m.pendingPlayItem <> invalid and m.pendingPlayItem.isLive <> true then
            newPos = Int(m.videoPlayer.position) - 15
            if newPos < 0 then newPos = 0
            m.videoPlayer.seek = newPos
            m.playerOsd.visible = true
            m.osdTimer.control = "start"
            return true
        else if key = "fastforward" and m.pendingPlayItem <> invalid and m.pendingPlayItem.isLive <> true then
            newPos = Int(m.videoPlayer.position) + 15
            m.videoPlayer.seek = newPos
            m.playerOsd.visible = true
            m.osdTimer.control = "start"
            return true
        else if key = "options" then
            cycleExternalSubtitle()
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
            playMediaItem(m.filteredChannels[m.playingChannelIdx], false)
            return true
        else if key = "down" and m.filteredChannels.Count() > 0 and m.pendingPlayItem.isLive = true then
            m.playingChannelIdx = (m.playingChannelIdx - 1 + m.filteredChannels.Count()) mod m.filteredChannels.Count()
            playMediaItem(m.filteredChannels[m.playingChannelIdx], false)
            return true
        end if
        return true
    end if

    ' 2b. Fullscreen Ficha Tecnica / Details Overlay
    if m.detailOverlay.visible then
        if key = "back" then
            closeDetailsOverlay()
            return true
        end if
        if m.detailFocusArea = "buttons" then
            if key = "left" then
                if m.detailBtnIdx = 2 then
                    if m.detailHasBtn1 then
                        m.detailBtnIdx = 1
                    else
                        m.detailBtnIdx = 0
                    end if
                else if m.detailBtnIdx = 1 then
                    m.detailBtnIdx = 0
                end if
                updateDetailButtonColors()
                return true
            else if key = "right" then
                if m.detailBtnIdx = 0 then
                    if m.detailHasBtn1 then
                        m.detailBtnIdx = 1
                    else
                        m.detailBtnIdx = 2
                    end if
                else if m.detailBtnIdx = 1 then
                    m.detailBtnIdx = 2
                end if
                updateDetailButtonColors()
                return true
            else if key = "down" then
                if m.detailSimilarItems.Count() > 0 then
                    m.detailFocusArea = "similar"
                    updateDetailButtonColors()
                    m.detailSimilarRow.SetFocus(true)
                end if
                return true
            else if key = "OK" then
                if m.detailItem <> invalid then
                    if m.detailBtnIdx = 0 then
                        if m.detailItem.mediaType = "series" then
                            openSeriesEpisodes(m.detailItem)
                        else
                            m.detailOverlay.visible = false
                            playMediaItem(m.detailItem, false)
                        end if
                    else if m.detailBtnIdx = 1 and m.detailHasBtn1 then
                        m.detailOverlay.visible = false
                        playMediaItem(m.detailItem, true)
                    else if m.detailBtnIdx = 2 then
                        BestCine_ToggleFavorite(m.detailItem)
                        refreshDetailButtons()
                        refreshLibraryGrid()
                    end if
                end if
                return true
            end if
            return true
        else if m.detailFocusArea = "similar" then
            if key = "up" then
                m.detailFocusArea = "buttons"
                m.detailSimilarRow.SetFocus(false)
                updateDetailButtonColors()
                m.detailFocus.SetFocus(true)
                return true
            end if
            return false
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

    ' 7. Settings Buttons (0..5)
    if m.navIndex = 6 and m.focusZone = "settings" then
        if key = "up" then
            if m.settingsBtnIdx > 0 then
                m.settingsBtnIdx = m.settingsBtnIdx - 1
                updateSettingsButtons()
            end if
            return true
        else if key = "down" then
            if m.settingsBtnIdx < 5 then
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
                openExtraTvAddonsDialog()
            else if m.settingsBtnIdx = 3 then
                openM3uDialog()
            else if m.settingsBtnIdx = 4 then
                showLoginScreen()
            else if m.settingsBtnIdx = 5 then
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
