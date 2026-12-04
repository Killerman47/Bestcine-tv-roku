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
    m.playerWatchdogTimer = m.top.findNode("playerWatchdogTimer")
    m.playerLoadingBox = m.top.findNode("playerLoadingBox")
    m.playerLoadTitleLbl = m.top.findNode("playerLoadTitleLbl")
    m.playerLoadSubLbl = m.top.findNode("playerLoadSubLbl")
    m.playerLoadBarFill = m.top.findNode("playerLoadBarFill")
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
    m.epSeasonFocus = m.top.findNode("epSeasonFocus")
    m.epHeaderLbl = m.top.findNode("epHeaderLbl")
    m.epSubHeaderLbl = m.top.findNode("epSubHeaderLbl")
    m.epSeasLeftArrow = m.top.findNode("epSeasLeftArrow")
    m.epSeasRightArrow = m.top.findNode("epSeasRightArrow")
    m.episodeList = m.top.findNode("episodeList")
    m.epPreviewThumb = m.top.findNode("epPreviewThumb")
    m.epPreviewTitleLbl = m.top.findNode("epPreviewTitleLbl")
    m.epPreviewMetaLbl = m.top.findNode("epPreviewMetaLbl")
    m.epPreviewDescLbl = m.top.findNode("epPreviewDescLbl")

    m.sidebarFocus = m.top.findNode("sidebarFocus")
    m.heroFocus = m.top.findNode("heroFocus")
    m.guiaCatFocus = m.top.findNode("guiaCatFocus")
    m.sportsCatFocus = m.top.findNode("sportsCatFocus")
    m.moviesCatFocus = m.top.findNode("moviesCatFocus")
    m.seriesCatFocus = m.top.findNode("seriesCatFocus")
    m.searchBoxFocus = m.top.findNode("searchBoxFocus")
    m.searchRecentFocus = m.top.findNode("searchRecentFocus")
    m.settingsFocus = m.top.findNode("settingsFocus")
    m.changelogOverlay = m.top.findNode("changelogOverlay")
    m.changelogFocus = m.top.findNode("changelogFocus")
    m.clBadgeLbl = m.top.findNode("clBadgeLbl")
    m.clHeaderTitleLbl = m.top.findNode("clHeaderTitleLbl")
    m.clHeaderSubLbl = m.top.findNode("clHeaderSubLbl")
    m.clBtn0 = m.top.findNode("clBtn0")
    m.clBtn1 = m.top.findNode("clBtn1")
    m.clBtnBg0 = m.top.findNode("clBtnBg0")
    m.clBtnBg1 = m.top.findNode("clBtnBg1")

    m.sidebarUserLbl = m.top.findNode("sidebarUserLbl")
    m.sidebarPlanLbl = m.top.findNode("sidebarPlanLbl")

    m.homeView = m.top.findNode("homeView")
    m.guiaView = m.top.findNode("guiaView")
    m.sportsView = m.top.findNode("sportsView")
    m.moviesView = m.top.findNode("moviesView")
    m.seriesView = m.top.findNode("seriesView")
    m.searchView = m.top.findNode("searchView")
    m.libraryView = m.top.findNode("libraryView")
    m.settingsView = m.top.findNode("settingsView")
    m.guiaErrBox = m.top.findNode("guiaErrBox")
    m.guiaErrDescLbl = m.top.findNode("guiaErrDescLbl")
    m.sportsHeaderLbl = m.top.findNode("sportsHeaderLbl")
    m.sportsCountLbl = m.top.findNode("sportsCountLbl")
    m.sportsGrid = m.top.findNode("sportsGrid")
    m.sportsEmptyBox = m.top.findNode("sportsEmptyBox")
    m.sportsEmptyBorder = m.top.findNode("sportsEmptyBorder")
    m.sportsEmptyTitleLbl = m.top.findNode("sportsEmptyTitleLbl")
    m.sportsEmptyDescLbl = m.top.findNode("sportsEmptyDescLbl")
    m.searchRecentBar = m.top.findNode("searchRecentBar")

    m.heroBackdrop = m.top.findNode("heroBackdrop")
    m.heroThumb = m.top.findNode("heroThumb")
    m.heroTagLbl = m.top.findNode("heroTagLbl")
    m.remoteNoticePill = m.top.findNode("remoteNoticePill")
    m.remoteNoticeLbl = m.top.findNode("remoteNoticeLbl")
    m.appVerLbl = m.top.findNode("appVerLbl")
    if m.appVerLbl <> invalid then m.appVerLbl.text = "BestCine " + BestCine_GetAppVersion()
    refreshSourceFilterLabels()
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
    m.sportsGrid.ObserveField("itemSelected", "onSportsItemSelected")
    m.moviesGrid.ObserveField("itemSelected", "onMoviesItemSelected")
    m.seriesGrid.ObserveField("itemSelected", "onSeriesItemSelected")
    m.searchGrid.ObserveField("itemSelected", "onSearchItemSelected")
    m.libraryGrid.ObserveField("itemSelected", "onLibraryItemSelected")
    m.episodeList.ObserveField("itemSelected", "onEpisodeSelected")
    m.episodeList.ObserveField("itemFocused", "onEpisodeFocused")

    m.detailSimilarRow.ObserveField("rowItemSelected", "onDetailSimilarSelected")
    m.videoPlayer.ObserveField("state", "onVideoStateChanged")
    m.videoPlayer.ObserveField("position", "onVideoPositionChanged")
    m.videoPlayer.ObserveField("bufferingStatus", "onVideoBufferingStatus")
    m.osdTimer.ObserveField("fire", "onOsdTimer")
    m.playerWatchdogTimer.ObserveField("fire", "onPlayerWatchdogTimeout")
    m.catDebounceTimer.ObserveField("fire", "onCatDebounceFire")

    ' Tab indices: 0=Início, 1=Guia TV, 2=Jogos, 3=Filmes, 4=Séries, 5=Busca, 6=Biblioteca, 7=Ajustes
    m.navIndex = 0
    m.navCount = 8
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
        { id: "bc_bestcine_series", name: "BestCine" },
        { id: "bc_bestcine_dorama", name: "Doramas" },
        { id: "bc_bestcine_anime", name: "Animes" },
        { id: "bc_bestcine_plat_crunchyroll", name: "Crunchyroll" },
        { id: "bc_bestcine_plat_discovery", name: "Discovery" },
        { id: "popular", name: "Populares" },
        { id: "on_the_air", name: "Lançamentos" },
        { id: "trending", name: "Em Alta" },
        { id: "top_rated", name: "Melhores" },
        { id: "18", name: "Drama" },
        { id: "35", name: "Comédia" },
        { id: "80", name: "Crime" },
        { id: "10759", name: "Ação" },
        { id: "10765", name: "Sci-Fi" }
    ]
    m.seriesGenreIdx = 0
    m.seriesLoadedGenreId = "bc_bestcine_series"
    m.seriesWinStart = 0
    m.allSeries = []

    m.pendingCatTab = -1
    m.allRows = []
    m.filteredSearchItems = []
    m.currentEpisodes = []
    m.epSeriesItem = invalid
    m.epSeasonsList = []
    m.epSeasonIdx = 0
    m.epSeasonWinStart = 0
    m.epFocusArea = "episodes"
    m.epSeasonsCache = {}
    m.epResolvedTmdbId = ""
    m.epResolvedImdbId = ""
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
    m.streamHasPlayed = false
    m.streamFailCount = 0
    m.lastBufPct = -1
    m.bufStallTicks = 0
    m.loadElapsedTicks = 0
    m.isSwitchingStream = false
    m.currentFormatProbeIdx = 0
    m.returnToDetailOnEpClose = false

    ' v1.1.28: Multi-sport Jogos de Hoje state
    m.sportsTabs = [
        { key: "todos", label: "Todos" },
        { key: "futebol", label: "Futebol" },
        { key: "nba", label: "NBA" },
        { key: "ufc", label: "UFC / MMA" },
        { key: "f1", label: "Fórmula 1" },
        { key: "tenis", label: "Tênis" },
        { key: "nfl", label: "Futebol Am." }
    ]
    m.sportsCounts = { todos: 0, futebol: 0, nba: 0, ufc: 0, f1: 0, tenis: 0, nfl: 0 }
    m.allSportsEvents = []
    m.filteredSportsEvents = []
    m.sportsCatIdx = 0
    m.sportsCatWinStart = 0
    m.sportsLoaded = false
    m.sportsLoading = false
    m.sportsErrorMsg = ""
    m.sportsDateDmy = ""
    m.pendingSportChannels = []
    m.tvLoadErrorMsg = ""

    ' v1.1.28: Recent searches & Changelog modal state
    m.recentSearches = BestCine_LoadRecentSearches()
    m.recentPillIdx = 0
    m.changelogBtnIdx = 0
    m.changelogIsUpdate = false
    m.changelogTargetVer = ""
    m.lastRemoteCfg = BestCine_GetRemoteConfig()

    secLib = CreateObject("roRegistrySection", "BestCineLibrary")
    if secLib.Exists("m3u_url") then m.m3uUrl = secLib.Read("m3u_url")

    applyRemoteConfigObject(BestCine_GetRemoteConfig(), "cache")
    updateSidebarVisuals()
    renderAllPillBars()
    renderRecentSearchPills()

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
    sportLabels = []
    for each st in m.sportsTabs
        cnt = 0
        if m.sportsCounts <> invalid and m.sportsCounts.DoesExist(st.key) then
            cnt = m.sportsCounts[st.key]
        end if
        sportLabels.Push(st.label + " (" + cnt.ToStr().Trim() + ")")
    end for
    renderPillBar("sports", sportLabels, m.sportsCatIdx, m.sportsCatWinStart, (m.focusZone = "catbar" and m.navIndex = 2))
    movieNames = []
    for each g in m.movieGenres : movieNames.Push(g.name) : end for
    renderPillBar("movies", movieNames, m.movieGenreIdx, m.movieWinStart, (m.focusZone = "catbar" and m.navIndex = 3))
    seriesNames = []
    for each g in m.seriesGenres : seriesNames.Push(g.name) : end for
    renderPillBar("series", seriesNames, m.seriesGenreIdx, m.seriesWinStart, (m.focusZone = "catbar" and m.navIndex = 4))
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
    if m.pendingCatTab = 3 then
        g = m.movieGenres[m.movieGenreIdx]
        if g.id <> m.movieLoadedGenreId then
            loadTmdbCategory("movie", g.id)
        end if
    else if m.pendingCatTab = 4 then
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
    m.sportsGrid.SetFocus(false)
    m.moviesGrid.SetFocus(false)
    m.seriesGrid.SetFocus(false)
    m.searchGrid.SetFocus(false)
    m.libraryGrid.SetFocus(false)
    m.detailSimilarRow.SetFocus(false)
    m.episodeList.SetFocus(false)
    if m.epSeasonFocus <> invalid then m.epSeasonFocus.SetFocus(false)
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
    renderRecentSearchPills()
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
        m.sportsCatFocus.SetFocus(true)
    else if tabIdx = 3 then
        m.moviesCatFocus.SetFocus(true)
    else if tabIdx = 4 then
        m.seriesCatFocus.SetFocus(true)
    end if
end sub

sub focusSearchBox()
    clearChildFocuses()
    m.focusZone = "searchbox"
    updateSidebarVisuals()
    m.searchBoxBg.color = "#1D63FF"
    renderRecentSearchPills()
    m.searchBoxFocus.SetFocus(true)
end sub

sub focusSearchRecent()
    if m.recentSearches.Count() = 0 then
        focusSearchBox()
        return
    end if
    clearChildFocuses()
    m.focusZone = "searchrecent"
    m.searchBoxBg.color = "#111D3E"
    updateSidebarVisuals()
    maxPillIdx = getRecentPillTotal() - 1
    if m.recentPillIdx > maxPillIdx then m.recentPillIdx = maxPillIdx
    if m.recentPillIdx < 0 then m.recentPillIdx = 0
    renderRecentSearchPills()
    m.searchRecentFocus.SetFocus(true)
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
    renderRecentSearchPills()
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
        if m.focusZone = "catbar" or not tryFocusGrid(m.sportsGrid) then focusCatBar(2)
    else if m.navIndex = 3 then
        if m.focusZone = "catbar" or not tryFocusGrid(m.moviesGrid) then focusCatBar(3)
    else if m.navIndex = 4 then
        if m.focusZone = "catbar" or not tryFocusGrid(m.seriesGrid) then focusCatBar(4)
    else if m.navIndex = 5 then
        if m.focusZone = "searchrecent" then
            focusSearchRecent()
        else if m.focusZone = "searchbox" or not tryFocusGrid(m.searchGrid) then
            focusSearchBox()
        end if
    else if m.navIndex = 6 then
        if not tryFocusGrid(m.libraryGrid) then focusSidebar()
    else if m.navIndex = 7 then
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
    m.detailOverlay.visible = false
    m.changelogOverlay.visible = false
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
    m.accServerLbl.text = "Servidor: " + BestCine_GetBaseUrl() + " (token protegido)"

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
        m.lastRemoteCfg = res.remoteConfig
        srcLbl = "local"
        if res.configSource <> invalid then srcLbl = res.configSource
        applyRemoteConfigObject(res.remoteConfig, srcLbl)
        checkAppUpdateAlert(res.remoteConfig)
    end if
    if res.diag <> invalid then
        m.accDiagLbl.text = "Diagnóstico: " + BestCine_MaskTokens(res.diag)
    end if
    m.tvLoadErrorMsg = ""
    if res.tvError <> invalid and type(res.tvError) = "roString" then
        m.tvLoadErrorMsg = BestCine_MaskTokens(res.tvError.Trim())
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
    loadSportsToday()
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
    if m.allChannels.Count() = 0 and m.tvLoadErrorMsg <> "" then
        m.guiaErrBox.visible = true
        m.guiaGrid.visible = false
        m.guiaErrDescLbl.text = "Motivo técnico: " + m.tvLoadErrorMsg + " (Verifique a rede ou sincronize novamente em Ajustes)."
        m.guiaCountLbl.text = "Erro ao carregar TV ao Vivo · Pressione Voltar para abrir o menu"
    else
        m.guiaErrBox.visible = false
        m.guiaGrid.visible = true
        m.guiaCountLbl.text = catName + " (" + m.filteredChannels.Count().ToStr().Trim() + " canais) · Esq/Dir troca categoria · Baixo/OK abre canais · Voltar abre menu"
    end if
    m.tvCatWinStart = adjustWindowStart(m.tvCatIdx, m.tvCatWinStart, m.tvCategories.Count())
    renderAllPillBars()
end sub

' ============================================================================
' JOGOS DE HOJE MULTI-ESPORTE (FUTEBOL, NBA, UFC, FORMULA 1, TENIS, NFL)
' ============================================================================
sub loadSportsToday()
    if m.sportsLoading then return
    m.sportsLoading = true
    m.sportsErrorMsg = ""
    if not m.sportsLoaded then
        m.sportsEmptyBorder.color = "#1E2E5A"
        m.sportsEmptyTitleLbl.text = "Carregando Jogos de Hoje..."
        m.sportsEmptyDescLbl.text = "Consultando Futebol, NBA, UFC / MMA, Fórmula 1, Tênis e NFL no horário de Brasília (UTC-3)."
        m.sportsEmptyBox.visible = true
        m.sportsGrid.visible = false
    end if
    m.sportsTask = CreateObject("roSGNode", "ApiTask")
    m.sportsTask.action = "load_sports"
    m.sportsTask.ObserveField("result", "onSportsLoaded")
    m.sportsTask.control = "RUN"
end sub

sub onSportsLoaded()
    m.sportsLoading = false
    res = m.sportsTask.result
    if res = invalid then
        m.sportsErrorMsg = "Sem resposta ao consultar a agenda esportiva."
        applySportsCategoryFilter()
        return
    end if

    m.sportsLoaded = true
    if res.todayDmy <> invalid and res.todayDmy <> "" then
        m.sportsDateDmy = res.todayDmy
        m.sportsHeaderLbl.text = "Jogos de Hoje · " + m.sportsDateDmy + " (Brasília)"
    end if
    if type(res.events) = "roArray" then
        m.allSportsEvents = res.events
    else
        m.allSportsEvents = []
    end if
    if type(res.counts) = "roAssociativeArray" then
        m.sportsCounts = res.counts
    end if
    m.sportsErrorMsg = ""
    if res.errorMsg <> invalid and res.errorMsg <> "" then
        m.sportsErrorMsg = BestCine_MaskTokens(res.errorMsg)
    end if
    applySportsCategoryFilter()
end sub

sub applySportsCategoryFilter()
    tabObj = m.sportsTabs[m.sportsCatIdx]
    sk = tabObj.key
    m.filteredSportsEvents = []
    if sk = "todos" then
        m.filteredSportsEvents = m.allSportsEvents
    else
        for each evItem in m.allSportsEvents
            if evItem.sportKey = sk then
                m.filteredSportsEvents.Push(evItem)
            end if
        end for
    end if

    populateGrid(m.sportsGrid, m.filteredSportsEvents)
    m.sportsCatWinStart = adjustWindowStart(m.sportsCatIdx, m.sportsCatWinStart, m.sportsTabs.Count())
    renderAllPillBars()

    if m.sportsErrorMsg <> "" and m.allSportsEvents.Count() = 0 then
        m.sportsEmptyBorder.color = "#DC2626"
        m.sportsEmptyTitleLbl.text = "Erro ao carregar a agenda esportiva"
        m.sportsEmptyDescLbl.text = m.sportsErrorMsg + " (Pressione OK na aba para tentar novamente)."
        m.sportsEmptyBox.visible = true
        m.sportsGrid.visible = false
        m.sportsCountLbl.text = "Falha de conexão na agenda esportiva · Voltar abre o menu"
    else if m.filteredSportsEvents.Count() = 0 then
        m.sportsEmptyBorder.color = "#1E2E5A"
        if sk = "todos" then
            m.sportsEmptyTitleLbl.text = "Nenhum evento esportivo encontrado para hoje."
        else
            m.sportsEmptyTitleLbl.text = "Nenhum evento de " + tabObj.label + " programado para hoje."
        end if
        m.sportsEmptyDescLbl.text = "Filtro automático pelo horário de Brasília (UTC-3). Use Esquerda/Direita acima para ver outras modalidades."
        m.sportsEmptyBox.visible = true
        m.sportsGrid.visible = false
        m.sportsCountLbl.text = tabObj.label + ": 0 eventos hoje · Esq/Dir muda categoria · Voltar abre o menu"
    else
        m.sportsEmptyBox.visible = false
        m.sportsGrid.visible = true
        m.sportsCountLbl.text = tabObj.label + ": " + m.filteredSportsEvents.Count().ToStr().Trim() + " evento(s) hoje/ao vivo · Baixo navega · OK abre canais esportivos"
    end if
end sub

sub onSportsItemSelected()
    idx = m.sportsGrid.itemSelected
    if idx < 0 or idx >= m.filteredSportsEvents.Count() then return
    evItem = m.filteredSportsEvents[idx]
    openSportEventActions(evItem)
end sub

sub openSportEventActions(evItem as Object)
    if evItem = invalid then return
    bList = []
    if type(evItem.broadcastChannels) = "roArray" then bList = evItem.broadcastChannels
    bStr = ""
    if evItem.broadcastStr <> invalid then bStr = evItem.broadcastStr.Trim()

    matched = findExactChannelsForBroadcasts(bList)
    m.pendingSportChannels = matched

    btns = []
    lim = 5
    if matched.Count() < lim then lim = matched.Count()
    for i = 0 to lim - 1
        btns.Push("Assistir: " + matched[i].title)
    end for
    btns.Push("Abrir Guia TV (Canais de Esporte)")
    btns.Push("Fechar")

    dlg = CreateObject("roSGNode", "StandardMessageDialog")
    dlg.title = evItem.title
    msg1 = evItem.sportLabel + " · " + evItem.subtitle

    if bStr <> "" then
        if matched.Count() > 0 then
            msg2 = "Transmissão: " + bStr + ". Selecione o canal disponível na sua grade abaixo:"
        else
            msg2 = "Transmissão: " + bStr + ". Nenhum canal com esse nome foi localizado na sua grade atual do Guia TV."
        end if
    else
        msg2 = "Canal deste evento ainda não divulgado pela fonte (FutebolnaTV / ESPN). Abra o Guia TV para verificar manualmente."
    end if

    dlg.message = [msg1, "", msg2]
    dlg.buttons = btns
    dlg.ObserveField("buttonSelected", "onSportActionBtn")
    m.activeDialog = dlg
    m.top.dialog = dlg
end sub

sub onSportActionBtn()
    btn = m.activeDialog.buttonSelected
    m.top.dialog = invalid
    lim = 5
    if m.pendingSportChannels.Count() < lim then lim = m.pendingSportChannels.Count()

    if btn >= 0 and btn < lim then
        ch = m.pendingSportChannels[btn]
        playMediaItem(ch, false)
    else if btn = lim then
        switchTab(1)
        sportCatIdx = 0
        ' First prefer official "Canais | ... Esporte" category
        for i = 0 to m.tvCategories.Count() - 1
            cLow = LCase(m.tvCategories[i])
            if (Instr(1, cLow, "canais |") > 0 or Instr(1, cLow, "canais|") > 0) and (Instr(1, cLow, "esport") > 0 or Instr(1, cLow, "sport") > 0 or Instr(1, cLow, "futeb") > 0) then
                sportCatIdx = i
                exit for
            end if
        end for
        if sportCatIdx = 0 then
            for i = 0 to m.tvCategories.Count() - 1
                cLow = LCase(m.tvCategories[i])
                if Instr(1, cLow, "esport") > 0 or Instr(1, cLow, "sport") > 0 or Instr(1, cLow, "futeb") > 0 then
                    sportCatIdx = i
                    exit for
                end if
            end for
        end if
        m.tvCatIdx = sportCatIdx
        applyTvCategoryFilter()
        if not tryFocusGrid(m.guiaGrid) then focusCatBar(1)
    else
        restoreCurrentViewFocus()
    end if
end sub

function normalizeChMatchText(rawTxt as String) as String
    if rawTxt = invalid or rawTxt = "" then return ""
    s = LCase(rawTxt.Trim())
    ' Remove parenthetical notes like (SP/PR), (YouTube), (PPV), (HD)
    pOpen = Instr(1, s, "(")
    if pOpen > 1 then
        s = Left(s, pOpen - 1).Trim()
    end if
    s = s.Replace("á", "a").Replace("à", "a").Replace("â", "a").Replace("ã", "a")
    s = s.Replace("é", "e").Replace("ê", "e").Replace("í", "i")
    s = s.Replace("ó", "o").Replace("ô", "o").Replace("õ", "o")
    s = s.Replace("ú", "u").Replace("ç", "c")
    s = s.Replace("[br]", " ").Replace("[4k]", " ").Replace("[fhd]", " ").Replace("[hd]", " ")
    s = s.Replace("uhd", " ").Replace("fhd", " ").Replace("4k", " ").Replace("h265", " ").Replace("hevc", " ").Replace("60fps", " ")
    s = s.Replace("|", " ").Replace("-", " ").Replace("_", " ").Replace("+", " plus ")
    ' Collapse spaces
    out = ""
    prevSp = false
    n = Len(s)
    for i = 1 to n
        c = Mid(s, i, 1)
        if c = " " then
            if not prevSp then
                out = out + " "
                prevSp = true
            end if
        else
            out = out + c
            prevSp = false
        end if
    end for
    return out.Trim()
end function

function channelMatchesBroadcaster(chTitleNorm as String, broadNorm as String, allowFamilyFallback as Boolean) as Boolean
    if chTitleNorm = "" or broadNorm = "" then return false
    ct = " " + chTitleNorm + " "
    bn = " " + broadNorm + " "

    ' 1. SporTV (numbered vs main)
    if Instr(1, bn, " sportv ") > 0 or Instr(1, bn, " sportv") > 0 then
        if Instr(1, bn, "sportv 4") > 0 or Instr(1, bn, "sportv4") > 0 then
            if Instr(1, ct, "sportv 4") > 0 or Instr(1, ct, "sportv4") > 0 then return true
            return allowFamilyFallback and Instr(1, ct, "sportv") > 0
        else if Instr(1, bn, "sportv 3") > 0 or Instr(1, bn, "sportv3") > 0 then
            if Instr(1, ct, "sportv 3") > 0 or Instr(1, ct, "sportv3") > 0 then return true
            return allowFamilyFallback and Instr(1, ct, "sportv") > 0
        else if Instr(1, bn, "sportv 2") > 0 or Instr(1, bn, "sportv2") > 0 then
            if Instr(1, ct, "sportv 2") > 0 or Instr(1, ct, "sportv2") > 0 then return true
            return allowFamilyFallback and Instr(1, ct, "sportv") > 0
        else
            if Instr(1, ct, "sportv") > 0 and Instr(1, ct, "sportv 2") = 0 and Instr(1, ct, "sportv2") = 0 and Instr(1, ct, "sportv 3") = 0 and Instr(1, ct, "sportv3") = 0 and Instr(1, ct, "sportv 4") = 0 and Instr(1, ct, "sportv4") = 0 then return true
            return allowFamilyFallback and Instr(1, ct, "sportv") > 0
        end if
    end if

    ' 2. ESPN (numbered vs main/Brasil)
    if Instr(1, bn, "espn") > 0 then
        if Instr(1, bn, "espn 6") > 0 or Instr(1, bn, "espn6") > 0 then
            if Instr(1, ct, "espn 6") > 0 or Instr(1, ct, "espn6") > 0 then return true
            return allowFamilyFallback and Instr(1, ct, "espn") > 0
        else if Instr(1, bn, "espn 5") > 0 or Instr(1, bn, "espn5") > 0 then
            if Instr(1, ct, "espn 5") > 0 or Instr(1, ct, "espn5") > 0 then return true
            return allowFamilyFallback and Instr(1, ct, "espn") > 0
        else if Instr(1, bn, "espn 4") > 0 or Instr(1, bn, "espn4") > 0 then
            if Instr(1, ct, "espn 4") > 0 or Instr(1, ct, "espn4") > 0 then return true
            return allowFamilyFallback and Instr(1, ct, "espn") > 0
        else if Instr(1, bn, "espn 3") > 0 or Instr(1, bn, "espn3") > 0 then
            if Instr(1, ct, "espn 3") > 0 or Instr(1, ct, "espn3") > 0 then return true
            return allowFamilyFallback and Instr(1, ct, "espn") > 0
        else if Instr(1, bn, "espn 2") > 0 or Instr(1, bn, "espn2") > 0 then
            if Instr(1, ct, "espn 2") > 0 or Instr(1, ct, "espn2") > 0 then return true
            return allowFamilyFallback and Instr(1, ct, "espn") > 0
        else
            if Instr(1, ct, "espn") > 0 and Instr(1, ct, "espn 2") = 0 and Instr(1, ct, "espn2") = 0 and Instr(1, ct, "espn 3") = 0 and Instr(1, ct, "espn3") = 0 and Instr(1, ct, "espn 4") = 0 and Instr(1, ct, "espn4") = 0 and Instr(1, ct, "espn 5") = 0 and Instr(1, ct, "espn5") = 0 and Instr(1, ct, "espn 6") = 0 and Instr(1, ct, "espn6") = 0 then return true
            return allowFamilyFallback and Instr(1, ct, "espn") > 0
        end if
    end if

    ' 3. Premiere (specific number first, fallback to Premiere Clubes / any Premiere)
    if Instr(1, bn, "premiere") > 0 then
        for pNum = 2 to 8
            pStr = pNum.ToStr().Trim()
            if Instr(1, bn, "premiere " + pStr) > 0 or Instr(1, bn, "premiere" + pStr) > 0 then
                if Instr(1, ct, "premiere " + pStr) > 0 or Instr(1, ct, "premiere" + pStr) > 0 then return true
                return allowFamilyFallback and Instr(1, ct, "premiere") > 0
            end if
        end for
        return (Instr(1, ct, "premiere") > 0)
    end if

    ' 4. BandSports vs Band
    if Instr(1, bn, "bandsports") > 0 or Instr(1, bn, "band sports") > 0 then
        return (Instr(1, ct, "bandsports") > 0 or Instr(1, ct, "band sports") > 0)
    else if Instr(1, bn, " band ") > 0 then
        return (Instr(1, ct, " band ") > 0 and Instr(1, ct, "bandsports") = 0 and Instr(1, ct, "band sports") = 0 and Instr(1, ct, "bandnews") = 0 and Instr(1, ct, "band news") = 0)
    end if

    ' 5. ge TV / Globoplay / Globo
    if Instr(1, bn, " ge tv ") > 0 or Instr(1, bn, " getv ") > 0 or Instr(1, bn, "globo esporte") > 0 then
        if Instr(1, ct, " ge tv ") > 0 or Instr(1, ct, " getv ") > 0 or Instr(1, ct, "globoplay") > 0 then return true
        return allowFamilyFallback and (Instr(1, ct, "globo") > 0 and Instr(1, ct, "globonews") = 0 and Instr(1, ct, "globo news") = 0)
    else if Instr(1, bn, "globoplay") > 0 then
        if Instr(1, ct, "globoplay") > 0 then return true
        return allowFamilyFallback and (Instr(1, ct, "globo") > 0 and Instr(1, ct, "globonews") = 0 and Instr(1, ct, "globo news") = 0)
    else if Instr(1, bn, "globo") > 0 then
        return (Instr(1, ct, "globo") > 0 and Instr(1, ct, "globonews") = 0 and Instr(1, ct, "globo news") = 0)
    end if

    ' 6. Streaming & Pay-TV Sports Channels
    if Instr(1, bn, "caze") > 0 then
        return (Instr(1, ct, "caze") > 0)
    else if Instr(1, bn, "combate") > 0 or Instr(1, bn, "ufc") > 0 or Instr(1, bn, "fight pass") > 0 then
        return (Instr(1, ct, "combate") > 0 or Instr(1, ct, "ufc") > 0 or Instr(1, ct, "fight pass") > 0)
    else if Instr(1, bn, "tnt") > 0 then
        return (Instr(1, ct, " tnt ") > 0 or Instr(1, ct, "tnt sports") > 0)
    else if Instr(1, bn, "space") > 0 then
        return (Instr(1, ct, " space ") > 0)
    else if Instr(1, bn, "record") > 0 then
        return (Instr(1, ct, "record") > 0 and Instr(1, ct, "record news") = 0 and Instr(1, ct, "recordnews") = 0)
    else if Instr(1, bn, " sbt ") > 0 then
        return (Instr(1, ct, " sbt ") > 0)
    else if Instr(1, bn, "redetv") > 0 or Instr(1, bn, "rede tv") > 0 then
        return (Instr(1, ct, "redetv") > 0 or Instr(1, ct, "rede tv") > 0)
    else if Instr(1, bn, "prime") > 0 or Instr(1, bn, "amazon") > 0 then
        return (Instr(1, ct, "prime") > 0 or Instr(1, ct, "amazon") > 0)
    else if Instr(1, bn, "disney") > 0 or Instr(1, bn, "star plus") > 0 then
        return (Instr(1, ct, "disney") > 0 or Instr(1, ct, "star plus") > 0)
    else if Instr(1, bn, " max ") > 0 or Instr(1, bn, "hbo max") > 0 then
        return (Instr(1, ct, " max ") > 0 or Instr(1, ct, "hbo max") > 0)
    else if Instr(1, bn, "paramount") > 0 then
        return (Instr(1, ct, "paramount") > 0)
    else if Instr(1, bn, "nosso futebol") > 0 then
        return (Instr(1, ct, "nosso futebol") > 0)
    else if Instr(1, bn, "goat") > 0 then
        return (Instr(1, ct, "goat") > 0)
    else if Instr(1, bn, "xsports") > 0 or Instr(1, bn, "x sports") > 0 then
        return (Instr(1, ct, "xsports") > 0 or Instr(1, ct, "x sports") > 0)
    else if Instr(1, bn, "dazn") > 0 then
        return (Instr(1, ct, "dazn") > 0)
    else if Instr(1, bn, "fox sports") > 0 then
        return (Instr(1, ct, "fox sports") > 0)
    else if Instr(1, bn, "nba") > 0 then
        return (Instr(1, ct, "nba") > 0)
    else if Instr(1, bn, "nfl") > 0 then
        return (Instr(1, ct, "nfl") > 0)
    else if Instr(1, bn, "furacao") > 0 then
        return (Instr(1, ct, "furacao") > 0)
    end if

    if Len(broadNorm) >= 4 then
        return (Instr(1, ct, broadNorm) > 0)
    end if
    return false
end function

function findExactChannelsForBroadcasts(broadcastList as Object) as Object
    out = []
    if type(broadcastList) <> "roArray" or broadcastList.Count() = 0 then return out

    ' Build ordered pool: official BestCine "Canais |" channels FIRST, then remaining channels
    orderedPool = []
    for each ch1 in m.allChannels
        cLow = LCase(ch1.category)
        if Instr(1, cLow, "canais |") > 0 or Instr(1, cLow, "canais|") > 0 then
            orderedPool.Push(ch1)
        end if
    end for
    for each ch2 in m.allChannels
        cLow2 = LCase(ch2.category)
        if Instr(1, cLow2, "canais |") = 0 and Instr(1, cLow2, "canais|") = 0 then
            orderedPool.Push(ch2)
        end if
    end for

    ' Pass 1: Strict exact broadcaster matching (e.g. SporTV 2 -> SporTV 2, Premiere -> Premiere)
    for each rawB in broadcastList
        bNorm = normalizeChMatchText(rawB)
        if bNorm <> "" then
            perBroad = 0
            for each ch in orderedPool
                if out.Count() >= 5 or perBroad >= 2 then exit for
                chNorm = normalizeChMatchText(ch.title)
                if channelMatchesBroadcaster(chNorm, bNorm, false) then
                    dupCh = false
                    for each ex in out
                        if ex.id = ch.id then dupCh = true
                    end for
                    if not dupCh then
                        out.Push(ch)
                        perBroad = perBroad + 1
                    end if
                end if
            end for
        end if
    end for

    ' Pass 2: Family fallback ONLY if a broadcaster had zero exact matches (e.g. Premiere 3 -> Premiere Clubes)
    if out.Count() < 3 then
        for each rawB2 in broadcastList
            bNorm2 = normalizeChMatchText(rawB2)
            if bNorm2 <> "" then
                perBroad2 = 0
                for each chF in orderedPool
                    if out.Count() >= 5 or perBroad2 >= 2 then exit for
                    chNormF = normalizeChMatchText(chF.title)
                    if channelMatchesBroadcaster(chNormF, bNorm2, true) then
                        dupCh2 = false
                        for each ex2 in out
                            if ex2.id = chF.id then dupCh2 = true
                        end for
                        if not dupCh2 then
                            out.Push(chF)
                            perBroad2 = perBroad2 + 1
                        end if
                    end if
                end for
            end if
        end for
    end if

    return out
end function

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
    if it.subtitle <> invalid then node.shortDescriptionLine1 = it.subtitle
    if it.description <> invalid then node.description = it.description
    if it.poster <> invalid then
        node.hdPosterUrl = it.poster
        node.sdPosterUrl = it.poster
    end if
    if it.streamUrl <> invalid then node.url = it.streamUrl
    if it.streamFormat <> invalid then node.streamFormat = it.streamFormat
    node.live = (it.isLive = true)
    bDrop = ""
    if it.backdrop <> invalid then bDrop = it.backdrop
    cGrp = ""
    if it.category <> invalid then cGrp = it.category
    mTyp = ""
    if it.mediaType <> invalid then mTyp = it.mediaType
    tId = ""
    if it.tmdbId <> invalid then tId = it.tmdbId
    nRes = (it.needsResolve = true)
    node.AddFields({
        backdrop: bDrop,
        category: cGrp,
        mediaType: mTyp,
        tmdbId: tId,
        needsResolve: nRes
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
    if it.mediaType = "sport" then
        openSportEventActions(it)
        return
    end if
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
    if it.title <> invalid then m.detTask.searchQuery = it.title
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

    if res.tmdbId <> invalid and res.tmdbId <> "" then
        m.detailItem.tmdbId = res.tmdbId
    end if
    if res.title <> invalid and res.title <> "" then
        if m.detailItem.title = "" or Left(LCase(m.detailItem.title.Trim()), 2) = "tt" then
            m.detailItem.title = res.title
            m.detailTitleLbl.text = res.title
        end if
    end if
    if res.poster <> invalid and res.poster <> "" and (m.detailItem.poster = "" or Instr(1, m.detailItem.poster, "fallback_") > 0) then
        m.detailItem.poster = res.poster
        m.detailPoster.uri = res.poster
    end if
    if res.backdrop <> invalid and res.backdrop <> "" and (m.detailItem.backdrop = "" or Instr(1, m.detailItem.backdrop, "login_fundo") > 0) then
        m.detailItem.backdrop = res.backdrop
        m.detailBackdrop.uri = res.backdrop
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
    btn3Grp = m.top.findNode("detBtn3")
    btn3Txt = m.top.findNode("detTxt3")

    if m.detailItem.mediaType = "series" then
        btn0Txt.text = "Ver Episódios"
        m.detailHasBtn1 = false
        btn1Grp.visible = false
        btn2Grp.translation = [312, 0]
        if btn3Grp <> invalid then btn3Grp.translation = [584, 0]
    else
        if savedPos >= 15 then
            btn0Txt.text = "Continuar de " + BestCine_FormatTimeMMSS(savedPos)
            m.detailHasBtn1 = true
            m.detailBtn1Mode = "restart"
            btn1Grp.visible = true
            btn1Txt.text = "Recomeçar"
            btn2Grp.translation = [604, 0]
            if btn3Grp <> invalid then btn3Grp.translation = [874, 0]
        else
            btn0Txt.text = "Assistir Agora"
            m.detailHasBtn1 = false
            btn1Grp.visible = false
            btn2Grp.translation = [312, 0]
            if btn3Grp <> invalid then btn3Grp.translation = [584, 0]
        end if
    end if

    if BestCine_IsFavorite(m.detailItem.id) then
        btn2Txt.text = "Na Minha Lista"
    else
        btn2Txt.text = "+  Minha Lista"
    end if

    if btn3Txt <> invalid then
        btn3Txt.text = "Filtro: " + BestCine_GetSourceFilterLabel(BestCine_GetSourceFilter())
    end if

    updateDetailButtonColors()
end sub

sub refreshSourceFilterLabels()
    lbl = BestCine_GetSourceFilterLabel(BestCine_GetSourceFilter())
    st1 = m.top.findNode("setTxt1")
    if st1 <> invalid then
        st1.text = "Filtro Rápido de Fontes: " + lbl + "  (OK alterna)"
    end if
    dt3 = m.top.findNode("detTxt3")
    if dt3 <> invalid then
        dt3.text = "Filtro: " + lbl
    end if
end sub

sub updateDetailButtonColors()
    for i = 0 to 3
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
    if it = invalid then return
    clearChildFocuses()
    m.returnToDetailOnEpClose = m.detailOverlay.visible
    m.epSeriesItem = it
    m.epSeasonsList = []
    m.epSeasonIdx = 0
    m.epSeasonWinStart = 0
    m.epFocusArea = "episodes"
    m.epSeasonsCache = {}
    m.epResolvedTmdbId = ""
    m.epResolvedImdbId = ""
    if it.tmdbId <> invalid then m.epResolvedTmdbId = it.tmdbId
    if it.imdbId <> invalid then m.epResolvedImdbId = it.imdbId
    m.currentEpisodes = []

    m.epHeaderLbl.text = it.title + " · Carregando temporadas..."
    m.epSubHeaderLbl.text = "Buscando temporadas e episódios oficiais no BestCine e TMDB..."
    m.episodeList.content = CreateObject("roSGNode", "ContentNode")
    m.epPreviewTitleLbl.text = it.title
    m.epPreviewMetaLbl.text = "Carregando episódios..."
    if it.description <> invalid then m.epPreviewDescLbl.text = it.description else m.epPreviewDescLbl.text = ""
    if it.backdrop <> invalid and it.backdrop <> "" then
        m.epPreviewThumb.uri = it.backdrop
    else
        m.epPreviewThumb.uri = "pkg:/images/login_fundo.jpg"
    end if
    renderEpisodeSeasonPills()
    m.episodeOverlay.visible = true
    m.epSeasonFocus.SetFocus(true)

    m.epTask = CreateObject("roSGNode", "ApiTask")
    m.epTask.baseUrl = BestCine_GetBaseUrl()
    if m.session <> invalid then m.epTask.token = m.session.token
    m.epTask.streamId = it.id
    if it.tmdbId <> invalid then m.epTask.tmdbId = it.tmdbId
    if it.imdbId <> invalid then m.epTask.imdbId = it.imdbId
    if it.title <> invalid then m.epTask.searchQuery = it.title
    m.epTask.action = "load_episodes"
    m.epTask.ObserveField("result", "onEpisodesLoaded")
    m.epTask.control = "RUN"
end sub

sub renderEpisodeSeasonPills()
    totalS = m.epSeasonsList.Count()
    m.epSeasLeftArrow.visible = (m.epSeasonWinStart > 0)
    m.epSeasRightArrow.visible = (m.epSeasonWinStart + 6 < totalS)

    for slot = 0 to 5
        idx = m.epSeasonWinStart + slot
        pGrp = m.top.findNode("epSeasPill" + slot.ToStr().Trim())
        pBrd = m.top.findNode("epSeasBrd" + slot.ToStr().Trim())
        pBg = m.top.findNode("epSeasBg" + slot.ToStr().Trim())
        pTxt = m.top.findNode("epSeasTxt" + slot.ToStr().Trim())
        if pGrp <> invalid then
            if idx < totalS then
                pGrp.visible = true
                pTxt.text = m.epSeasonsList[idx].label
                if idx = m.epSeasonIdx then
                    if m.epFocusArea = "seasons" then
                        pBrd.opacity = 1.0
                        pBg.color = "#1D63FF"
                        pTxt.color = "#FFFFFF"
                    else
                        pBrd.opacity = 0.0
                        pBg.color = "#16357A"
                        pTxt.color = "#FFFFFF"
                    end if
                else
                    pBrd.opacity = 0.0
                    pBg.color = "#111D3E"
                    pTxt.color = "#9CB0D9"
                end if
            else
                pGrp.visible = false
            end if
        end if
    end for
end sub

sub populateEpisodeListUI(epArr as Object, seasonNum as Integer)
    m.currentEpisodes = epArr
    sTitle = "Série"
    if m.epSeriesItem <> invalid and m.epSeriesItem.title <> invalid then sTitle = m.epSeriesItem.title
    m.epHeaderLbl.text = sTitle + " · Temporada " + seasonNum.ToStr().Trim() + " (" + epArr.Count().ToStr().Trim() + " eps)"
    m.epSubHeaderLbl.text = "Cima/Esq: Trocar Temporada (" + m.epSeasonsList.Count().ToStr().Trim() + " disp.) · OK: Assistir · Voltar: Fechar"

    root = CreateObject("roSGNode", "ContentNode")
    for each ep in epArr
        n = root.CreateChild("ContentNode")
        epLabel = ep.title
        if ep.listTitle <> invalid and ep.listTitle <> "" then epLabel = ep.listTitle
        epSaved = BestCine_GetItemProgress(ep.id)
        if epSaved >= 15 then
            n.title = epLabel + "  [Continuar " + BestCine_FormatTimeMMSS(epSaved) + "]"
        else
            n.title = epLabel
        end if
    end for
    m.episodeList.content = root
    if epArr.Count() > 0 then
        updateEpisodePreview(epArr[0])
    end if
end sub

sub updateEpisodePreview(ep as Object)
    if ep = invalid then return
    m.epPreviewTitleLbl.text = ep.title
    if ep.metaLine <> invalid and ep.metaLine <> "" then
        m.epPreviewMetaLbl.text = ep.metaLine
    else
        m.epPreviewMetaLbl.text = ep.subtitle
    end if
    if ep.description <> invalid and ep.description <> "" then
        m.epPreviewDescLbl.text = ep.description
    else
        m.epPreviewDescLbl.text = "Sem sinopse disponível para este episódio."
    end if
    if ep.backdrop <> invalid and ep.backdrop <> "" then
        m.epPreviewThumb.uri = ep.backdrop
    else
        m.epPreviewThumb.uri = "pkg:/images/login_fundo.jpg"
    end if
end sub

sub onEpisodeFocused()
    if not m.episodeOverlay.visible then return
    idx = m.episodeList.itemFocused
    if idx >= 0 and idx < m.currentEpisodes.Count() then
        updateEpisodePreview(m.currentEpisodes[idx])
    end if
end sub

sub onEpisodesLoaded()
    if not m.episodeOverlay.visible then return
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

    if res.tmdbId <> invalid and res.tmdbId <> "" then m.epResolvedTmdbId = res.tmdbId
    if res.imdbId <> invalid and res.imdbId <> "" then m.epResolvedImdbId = res.imdbId
    if type(res.seasons) = "roArray" and res.seasons.Count() > 0 then
        m.epSeasonsList = res.seasons
    else
        m.epSeasonsList = [{ num: 1, label: "Temporada 1", epCount: res.episodes.Count() }]
    end if
    m.epSeasonIdx = 0
    m.epSeasonWinStart = 0
    sNumLoaded = 1
    if res.seasonNum <> invalid and Int(res.seasonNum) > 0 then sNumLoaded = Int(res.seasonNum)
    m.epSeasonsCache[sNumLoaded.ToStr().Trim()] = res.episodes

    m.epFocusArea = "episodes"
    renderEpisodeSeasonPills()
    populateEpisodeListUI(res.episodes, sNumLoaded)
    m.episodeList.SetFocus(true)
end sub

sub loadSelectedSeasonEpisodes()
    if m.epSeasonIdx < 0 or m.epSeasonIdx >= m.epSeasonsList.Count() then return
    sObj = m.epSeasonsList[m.epSeasonIdx]
    sNum = sObj.num
    sKey = sNum.ToStr().Trim()

    if m.epSeasonsCache.DoesExist(sKey) then
        populateEpisodeListUI(m.epSeasonsCache[sKey], sNum)
        return
    end if

    m.epSubHeaderLbl.text = "Carregando Temporada " + sKey + "..."
    m.epSeasonTask = CreateObject("roSGNode", "ApiTask")
    m.epSeasonTask.baseUrl = BestCine_GetBaseUrl()
    if m.session <> invalid then m.epSeasonTask.token = m.session.token
    if m.epSeriesItem <> invalid then
        m.epSeasonTask.streamId = m.epSeriesItem.id
        if m.epSeriesItem.title <> invalid then m.epSeasonTask.searchQuery = m.epSeriesItem.title
    end if
    m.epSeasonTask.tmdbId = m.epResolvedTmdbId
    m.epSeasonTask.imdbId = m.epResolvedImdbId
    m.epSeasonTask.seasonNum = sNum
    m.epSeasonTask.action = "load_season_episodes"
    m.epSeasonTask.ObserveField("result", "onSeasonEpisodesLoaded")
    m.epSeasonTask.control = "RUN"
end sub

sub onSeasonEpisodesLoaded()
    if not m.episodeOverlay.visible then return
    res = m.epSeasonTask.result
    if res = invalid or type(res.episodes) <> "roArray" then return
    sNum = 1
    if res.seasonNum <> invalid and Int(res.seasonNum) > 0 then sNum = Int(res.seasonNum)
    m.epSeasonsCache[sNum.ToStr().Trim()] = res.episodes
    if m.epSeasonIdx >= 0 and m.epSeasonIdx < m.epSeasonsList.Count() and m.epSeasonsList[m.epSeasonIdx].num = sNum then
        populateEpisodeListUI(res.episodes, sNum)
    end if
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
    m.streamHasPlayed = false
    m.streamFailCount = 0
    m.lastBufPct = -1
    m.bufStallTicks = 0
    m.loadElapsedTicks = 0
    m.isSwitchingStream = false
    m.currentFormatProbeIdx = 0
    m.playerWatchdogTimer.control = "stop"
    if it.mediaType <> "series" then
        m.nextEpisodeItem = invalid
        m.currentEpisodeIdx = -1
    end if
    m.lastProgressSaveSec = -999
    m.introStart = -1
    m.introEnd = -1
    m.outroStart = -1
    m.introSkipped = false
    m.availableSubtitles = []
    m.selectedSubIdx = -1

    m.playerLoadingBox.visible = false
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
    m.playerLoadTitleLbl.text = it.title
    m.playerLoadSubLbl.text = "Buscando servidores disponíveis..."
    m.playerLoadBarFill.width = 68
    m.playerLoadingBox.visible = true
    m.playerGroup.visible = true
    m.playerOsd.visible = true
    m.playerFocus.SetFocus(true)

    m.resTask = CreateObject("roSGNode", "ApiTask")
    m.resTask.baseUrl = BestCine_GetBaseUrl()
    if m.session <> invalid then m.resTask.token = m.session.token
    m.resTask.streamId = it.streamUrl
    if it.mediaType <> invalid then m.resTask.mediaType = it.mediaType
    if it.tmdbId <> invalid then m.resTask.tmdbId = it.tmdbId
    if it.imdbId <> invalid then m.resTask.imdbId = it.imdbId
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
        m.playerLoadingBox.visible = false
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

sub playCurrentStreamIndex(resetFormatProbe = true as Boolean)
    if not m.playerGroup.visible then return
    if m.currentStreamIdx < 0 or m.currentStreamIdx >= m.currentStreams.Count() then return
    st = m.currentStreams[m.currentStreamIdx]

    if resetFormatProbe then
        m.currentFormatProbeIdx = 0
    end if

    effFormat = st.format
    if type(st.probeFormats) = "roArray" and m.currentFormatProbeIdx >= 0 and m.currentFormatProbeIdx < st.probeFormats.Count() then
        effFormat = st.probeFormats[m.currentFormatProbeIdx]
    end if
    if effFormat = invalid or effFormat = "" then effFormat = "mp4"

    m.playerWatchdogTimer.control = "stop"
    m.streamHasPlayed = false
    m.lastBufPct = -1
    m.bufStallTicks = 0
    m.loadElapsedTicks = 0

    vidContent = CreateObject("roSGNode", "ContentNode")
    vidContent.title = m.pendingPlayItem.title
    vidContent.url = st.url
    vidContent.streamFormat = effFormat
    vidContent.live = (m.pendingPlayItem.isLive = true)
    if type(st.headers) = "roArray" and st.headers.Count() > 0 then
        vidContent.HttpHeaders = st.headers
    end if
    ' PlayStart is safest on HLS/DASH; for MP4/MKV we seek once playback actually starts
    if m.pendingResumeSec >= 15 and m.pendingPlayItem.isLive <> true and (effFormat = "hls" or effFormat = "dash") then
        vidContent.PlayStart = m.pendingResumeSec
    end if
    if m.availableSubtitles.Count() > 0 then
        vidContent.SubtitleTracks = m.availableSubtitles
    end if

    ' Guard against stale "finished"/"error" events emitted by control="stop" from previous stream
    m.isSwitchingStream = true
    m.videoPlayer.control = "stop"
    m.videoPlayer.content = vidContent
    m.videoPlayer.control = "play"
    m.isSwitchingStream = false

    m.isVideoPaused = false
    m.playerFocus.SetFocus(true)
    m.playerWatchdogTimer.control = "start"

    updateOsdQualityBadges(st.name, st.url)
    m.osdTitleLbl.text = m.pendingPlayItem.title
    srcTxt = "Fonte " + (m.currentStreamIdx + 1).ToStr().Trim() + "/" + m.currentStreams.Count().ToStr().Trim() + " (" + UCase(effFormat) + "): " + st.name
    if m.pendingPlayItem.isLive <> true then
        fMode = BestCine_GetSourceFilter()
        if fMode <> "auto" then
            srcTxt = srcTxt + " [" + BestCine_GetSourceFilterLabel(fMode) + "]"
        end if
    end if
    if m.pendingResumeSec >= 15 and not m.resumeApplied then
        srcTxt = srcTxt + " · Retomando " + BestCine_FormatTimeMMSS(m.pendingResumeSec)
    end if
    m.osdSourceLbl.text = srcTxt
    m.playerLoadTitleLbl.text = "Carregando (" + UCase(effFormat) + ") · Fonte " + (m.currentStreamIdx + 1).ToStr().Trim() + "/" + m.currentStreams.Count().ToStr().Trim()
    m.playerLoadSubLbl.text = st.name
    m.playerLoadBarFill.width = 56
    m.playerLoadingBox.visible = true
    m.playerOsd.visible = true
    m.osdTimer.control = "stop"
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

sub onVideoBufferingStatus()
    if not m.playerGroup.visible then return
    bs = m.videoPlayer.bufferingStatus
    if type(bs) <> "roAssociativeArray" then return
    pct = 0
    if bs.percentage <> invalid then pct = Int(Val(bs.percentage.ToStr()))
    if pct < 0 then pct = 0
    if pct > 100 then pct = 100

    ' Any forward progress in buffering proves the high-quality stream IS loading -> reset stall counter!
    if pct > m.lastBufPct then
        m.lastBufPct = pct
        m.bufStallTicks = 0
    end if

    if m.playerLoadingBox.visible or m.videoPlayer.state = "buffering" then
        m.playerLoadingBox.visible = true
        barW = Int((pct * 680) / 100)
        if barW < 40 then barW = 40
        if barW > 680 then barW = 680
        m.playerLoadBarFill.width = barW
        if pct > 0 then
            m.playerLoadTitleLbl.text = "Carregando vídeo (" + pct.ToStr().Trim() + "%) · Fonte " + (m.currentStreamIdx + 1).ToStr().Trim() + "/" + m.currentStreams.Count().ToStr().Trim()
        else
            m.playerLoadTitleLbl.text = "Conectando ao servidor · Fonte " + (m.currentStreamIdx + 1).ToStr().Trim() + "/" + m.currentStreams.Count().ToStr().Trim()
        end if
    end if
end sub

sub onVideoStateChanged()
    if not m.playerGroup.visible or m.isSwitchingStream then return
    st = m.videoPlayer.state
    if st = "playing" then
        m.playerWatchdogTimer.control = "stop"
        m.playerLoadingBox.visible = false
        m.streamHasPlayed = true
        m.streamFailCount = 0
        m.bufStallTicks = 0
        m.osdTimer.control = "start"
        if m.pendingResumeSec >= 15 and not m.resumeApplied and m.pendingPlayItem <> invalid and m.pendingPlayItem.isLive <> true then
            m.resumeApplied = true
            if Int(m.videoPlayer.position) < 5 then
                m.videoPlayer.seek = m.pendingResumeSec
            end if
        end if
    else if st = "buffering" then
        m.playerLoadingBox.visible = true
        m.osdTimer.control = "stop"
        if not m.streamHasPlayed then
            m.playerWatchdogTimer.control = "start"
        end if
    else if st = "paused" then
        m.playerWatchdogTimer.control = "stop"
        m.playerLoadingBox.visible = false
    else if st = "finished" then
        m.playerWatchdogTimer.control = "stop"
        m.playerLoadingBox.visible = false
        curPosSec = Int(m.videoPlayer.position)
        durSec = Int(m.videoPlayer.duration)
        isLiveItem = (m.pendingPlayItem <> invalid and m.pendingPlayItem.isLive = true)
        isPremature = (not m.streamHasPlayed) or (not isLiveItem and curPosSec < 15)
        if not isPremature and not isLiveItem and durSec > 120 and curPosSec < (durSec - 30) then
            ' Stream dropped unexpectedly mid-movie instead of reaching the actual end
            isPremature = true
        end if
        if isPremature then
            tryNextFallbackStream("Fonte interrompida ou incompatível", not m.streamHasPlayed)
        else
            if m.pendingPlayItem <> invalid and not isLiveItem then
                BestCine_RemoveProgress(m.pendingPlayItem.id)
            end if
            if m.pendingPlayItem <> invalid and m.pendingPlayItem.mediaType = "series" and m.nextEpisodeItem <> invalid then
                playNextEpisodeNow()
            else
                closePlayer()
            end if
        end if
    else if st = "error" then
        m.playerWatchdogTimer.control = "stop"
        m.playerLoadingBox.visible = false
        eCode = 0
        if m.videoPlayer.errorCode <> invalid then eCode = Int(m.videoPlayer.errorCode)
        eDetail = "Erro ao reproduzir servidor"
        if eCode <> 0 then eDetail = "Erro player (" + eCode.ToStr().Trim() + ")"
        tryNextFallbackStream(eDetail, not m.streamHasPlayed)
    end if
end sub

sub onPlayerWatchdogTimeout()
    if not m.playerGroup.visible then return
    if m.streamHasPlayed then
        m.playerWatchdogTimer.control = "stop"
        return
    end if
    st = m.videoPlayer.state
    if st = "playing" or st = "paused" then
        m.playerWatchdogTimer.control = "stop"
        m.playerLoadingBox.visible = false
        return
    end if

    m.loadElapsedTicks = m.loadElapsedTicks + 1

    ' Re-check bufferingStatus on every 2s heartbeat
    bs = m.videoPlayer.bufferingStatus
    curPct = m.lastBufPct
    if type(bs) = "roAssociativeArray" and bs.percentage <> invalid then
        pNow = Int(Val(bs.percentage.ToStr()))
        if pNow > curPct then curPct = pNow
    end if

    if curPct > m.lastBufPct then
        ' Still actively downloading high-quality video! Never abort while progressing.
        m.lastBufPct = curPct
        m.bufStallTicks = 0
        barW = Int((curPct * 680) / 100)
        if barW < 40 then barW = 40
        if barW > 680 then barW = 680
        m.playerLoadBarFill.width = barW
        m.playerLoadTitleLbl.text = "Carregando vídeo (" + curPct.ToStr().Trim() + "%) · Fonte " + (m.currentStreamIdx + 1).ToStr().Trim() + "/" + m.currentStreams.Count().ToStr().Trim()
        return
    end if

    m.bufStallTicks = m.bufStallTicks + 1
    elapsedSec = m.loadElapsedTicks * 2
    stallSec = m.bufStallTicks * 2

    isLiveItem = (m.pendingPlayItem <> invalid and m.pendingPlayItem.isLive = true)
    ' Patient thresholds:
    '   - Live TV: 16s without progress
    '   - VOD 0% (no response yet): 24s without progress
    '   - VOD >0% (already buffering heavy 1080p/4K file): 36s without progress!
    maxStallSec = 24
    if isLiveItem then
        maxStallSec = 16
    else if m.lastBufPct > 0 then
        maxStallSec = 36
    end if

    if stallSec >= 10 and stallSec < maxStallSec then
        if m.lastBufPct > 0 then
            m.playerLoadTitleLbl.text = "Carregando vídeo em alta qualidade (" + m.lastBufPct.ToStr().Trim() + "%) · " + elapsedSec.ToStr().Trim() + "s"
        else
            m.playerLoadTitleLbl.text = "Aguardando resposta do servidor (" + elapsedSec.ToStr().Trim() + "s)..."
        end if
    end if

    if stallSec >= maxStallSec then
        tryNextFallbackStream("Servidor não respondeu após " + elapsedSec.ToStr().Trim() + "s", false)
    end if
end sub

sub tryNextFallbackStream(reasonTxt as String, allowFormatProbe = true as Boolean)
    if not m.playerGroup.visible then return
    m.playerWatchdogTimer.control = "stop"

    ' Step 1: If the stream failed at 0s before playing, auto-probe next container format (mp4 -> hls -> mkv) on the SAME server!
    if allowFormatProbe and m.currentStreamIdx >= 0 and m.currentStreamIdx < m.currentStreams.Count() then
        curSt = m.currentStreams[m.currentStreamIdx]
        if type(curSt.probeFormats) = "roArray" and (m.currentFormatProbeIdx + 1) < curSt.probeFormats.Count() then
            m.currentFormatProbeIdx = m.currentFormatProbeIdx + 1
            nxtFmt = curSt.probeFormats[m.currentFormatProbeIdx]
            m.osdSourceLbl.text = "Testando formato " + UCase(nxtFmt) + " na fonte " + (m.currentStreamIdx + 1).ToStr().Trim() + "..."
            m.playerOsd.visible = true
            playCurrentStreamIndex(false)
            return
        end if
    end if

    ' Step 2: Advance to next server in list
    m.streamFailCount = m.streamFailCount + 1
    totalS = m.currentStreams.Count()
    if totalS > 1 and m.streamFailCount < totalS then
        m.currentStreamIdx = (m.currentStreamIdx + 1) mod totalS
        m.osdSourceLbl.text = reasonTxt + " · Trocando para fonte " + (m.currentStreamIdx + 1).ToStr().Trim() + "/" + totalS.ToStr().Trim() + "..."
        m.playerOsd.visible = true
        playCurrentStreamIndex(true)
    else
        m.isSwitchingStream = true
        m.videoPlayer.control = "stop"
        m.isSwitchingStream = false
        m.playerLoadingBox.visible = false
        hintSuffix = " · Voltar: sair do player."
        if totalS > 1 then hintSuffix = " · Esq/Dir: outra fonte · Voltar: sair."
        m.osdSourceLbl.text = reasonTxt + " (codec/formato não suportado pela Roku)" + hintSuffix
        m.playerOsd.visible = true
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
    ' Never hide OSD while still connecting/buffering before playback begins
    if m.playerLoadingBox.visible or not m.streamHasPlayed then return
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
    m.playerWatchdogTimer.control = "stop"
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
    m.sportsView.visible = (idx = 2)
    m.moviesView.visible = (idx = 3)
    m.seriesView.visible = (idx = 4)
    m.searchView.visible = (idx = 5)
    m.libraryView.visible = (idx = 6)
    m.settingsView.visible = (idx = 7)
    if idx = 2 and (not m.sportsLoaded or m.sportsErrorMsg <> "") then
        loadSportsToday()
    end if
    if idx = 5 then renderRecentSearchPills()
    if idx = 6 then refreshLibraryGrid()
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
        hasBcPrimary = false
        for each g0 in cfg.series_genres
            if type(g0) = "roAssociativeArray" and g0.id <> invalid and Left(g0.id.ToStr().Trim(), 3) = "bc_" then
                hasBcPrimary = true
                exit for
            end if
        end for
        if not hasBcPrimary then
            cleanS.Push({ id: "bc_bestcine_series", name: "BestCine" })
            cleanS.Push({ id: "bc_bestcine_dorama", name: "Doramas" })
            cleanS.Push({ id: "bc_bestcine_anime", name: "Animes" })
            cleanS.Push({ id: "bc_bestcine_plat_crunchyroll", name: "Crunchyroll" })
            cleanS.Push({ id: "bc_bestcine_plat_discovery", name: "Discovery" })
        end if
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
        if remVer <> "" and BestCine_IsVersionNewer(remVer, curVer) then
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
    if remVer = "" or not BestCine_IsVersionNewer(remVer, curVer) then return
    sec = CreateObject("roRegistrySection", "BestCineRemote")
    if sec.Exists("dismissed_version") and sec.Read("dismissed_version") = remVer then return
    if m.top.dialog <> invalid or m.playerGroup.visible then return
    m.updateAlertShown = true
    openChangelogOverlay(true, remVer, cfg)
end sub

sub openChangelogOverlay(isUpdate as Boolean, remVer as String, cfg as Dynamic)
    clearChildFocuses()
    m.changelogIsUpdate = isUpdate
    m.changelogTargetVer = remVer
    m.changelogBtnIdx = 0
    curVer = BestCine_GetAppVersion()

    if isUpdate and remVer <> "" then
        m.clBadgeLbl.text = "ATUALIZAÇÃO DISPONÍVEL"
        m.clHeaderTitleLbl.text = "Nova versão " + remVer + " disponível (atual: " + curVer + ")"
        m.clHeaderSubLbl.text = "Baixe o bestcine-roku-tv.zip nas Releases do GitHub e envie via Replace na TV."
        m.clBtn1.visible = true
    else
        m.clBadgeLbl.text = "NOVIDADES · " + curVer
        m.clHeaderTitleLbl.text = "Atualização e Novidades · BestCine TV"
        m.clHeaderSubLbl.text = "Notas das versões recentes instaladas nesta Roku TV (Voltar fecha)"
        m.clBtn1.visible = false
    end if

    cards = BestCine_GetChangelogCards(cfg)
    for i = 0 to 2
        cardGrp = m.top.findNode("clCard" + i.ToStr().Trim())
        verLbl = m.top.findNode("clVer" + i.ToStr().Trim())
        titLbl = m.top.findNode("clTitle" + i.ToStr().Trim())
        bodLbl = m.top.findNode("clBody" + i.ToStr().Trim())
        if cardGrp <> invalid then
            if i < cards.Count() then
                cardGrp.visible = true
                cObj = cards[i]
                verLbl.text = cObj.version
                if cObj.title <> invalid then titLbl.text = cObj.title
                bodyStr = ""
                if type(cObj.items) = "roArray" then
                    for j = 0 to cObj.items.Count() - 1
                        if j > 0 then bodyStr = bodyStr + Chr(10)
                        bodyStr = bodyStr + "· " + cObj.items[j]
                    end for
                end if
                bodLbl.text = bodyStr
            else
                cardGrp.visible = false
            end if
        end if
    end for

    updateChangelogButtons()
    m.changelogOverlay.visible = true
    m.changelogFocus.SetFocus(true)
end sub

sub updateChangelogButtons()
    if m.changelogBtnIdx = 0 then
        m.clBtnBg0.color = "#1D63FF"
        m.clBtnBg1.color = "#131F42"
    else
        m.clBtnBg0.color = "#16357A"
        m.clBtnBg1.color = "#1D63FF"
    end if
end sub

sub closeChangelogOverlay(dismissVer as Boolean)
    if dismissVer and m.changelogTargetVer <> "" then
        sec = CreateObject("roRegistrySection", "BestCineRemote")
        sec.Write("dismissed_version", m.changelogTargetVer)
        sec.Flush()
    end if
    m.changelogOverlay.visible = false
    restoreCurrentViewFocus()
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
    refreshSourceFilterLabels()
    for i = 0 to 7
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
    dlg.message = ["Digite filme, série, canal ou esporte (ex.: NBA, UFC, Fórmula 1, Flamengo):"]
    dlg.buttons = ["Buscar", "Limpar", "Cancelar"]
    dlg.ObserveField("buttonSelected", "onSearchDialogBtn")
    m.activeDialog = dlg
    m.top.dialog = dlg
end sub

sub onSearchDialogBtn()
    btn = m.activeDialog.buttonSelected
    rawQ = m.activeDialog.text.Trim()
    m.top.dialog = invalid
    if btn = 0 and rawQ <> "" then
        executeSearchQuery(rawQ)
    else if btn = 1 then
        m.searchQueryLbl.text = "Pressione OK para digitar filme, série, canal ou esporte (NBA, UFC, F1...)"
        m.filteredSearchItems = []
        for each mv in m.allMovies : m.filteredSearchItems.Push(mv) : end for
        for each sr in m.allSeries : m.filteredSearchItems.Push(sr) : end for
        populateGrid(m.searchGrid, m.filteredSearchItems)
    end if
    focusSearchBox()
end sub

sub executeSearchQuery(rawQ as String)
    cleanQ = rawQ.Trim()
    if cleanQ = "" then return
    q = LCase(cleanQ)
    BestCine_AddRecentSearch(cleanQ)
    m.recentSearches = BestCine_LoadRecentSearches()
    renderRecentSearchPills()

    m.searchQueryLbl.text = "Buscando '" + cleanQ + "'..."
    localMatches = []

    ' 1. Match today's sports events (by team, league, or sport name: NBA, UFC, F1, Futebol...)
    for each evSp in m.allSportsEvents
        hay = LCase(evSp.title + " " + evSp.sportLabel + " " + evSp.league + " " + evSp.subtitle)
        if Instr(1, hay, q) > 0 then
            localMatches.Push(evSp)
        end if
    end for

    ' 2. Match Live TV channels
    for each ch in m.allChannels
        if Instr(1, LCase(ch.title), q) > 0 or Instr(1, LCase(ch.category), q) > 0 then
            localMatches.Push(ch)
        end if
    end for

    m.pendingLocalSearch = localMatches
    m.searchTask = CreateObject("roSGNode", "ApiTask")
    m.searchTask.baseUrl = BestCine_GetBaseUrl()
    if m.session <> invalid then m.searchTask.token = m.session.token
    m.searchTask.searchQuery = cleanQ
    m.searchTask.action = "search_tmdb"
    m.searchTask.ObserveField("result", "onTmdbSearchLoaded")
    m.searchTask.control = "RUN"
end sub

function getRecentPillTotal() as Integer
    cnt = m.recentSearches.Count()
    if cnt = 0 then return 0
    if cnt > 5 then cnt = 5
    return cnt + 1 ' +1 for Limpar pill
end function

sub renderRecentSearchPills()
    if m.searchRecentBar = invalid then return
    cnt = m.recentSearches.Count()
    if cnt = 0 then
        m.searchRecentBar.visible = false
        return
    end if
    m.searchRecentBar.visible = true
    showTerms = cnt
    if showTerms > 5 then showTerms = 5
    isRecFocus = (m.focusZone = "searchrecent" and m.navIndex = 5)

    for i = 0 to 4
        grp = m.top.findNode("recPill" + i.ToStr().Trim())
        brd = m.top.findNode("recPillBrd" + i.ToStr().Trim())
        bg = m.top.findNode("recPillBg" + i.ToStr().Trim())
        txt = m.top.findNode("recPillTxt" + i.ToStr().Trim())
        if grp <> invalid then
            if i < showTerms then
                grp.visible = true
                txt.text = m.recentSearches[i]
                if isRecFocus and i = m.recentPillIdx then
                    brd.opacity = 1.0
                    bg.color = "#1D63FF"
                    txt.color = "#FFFFFF"
                else
                    brd.opacity = 0.0
                    bg.color = "#111D3E"
                    txt.color = "#DCE6FA"
                end if
            else
                grp.visible = false
            end if
        end if
    end for

    ' Pill 5 is always "Limpar" positioned cleanly right after the last visible recent pill
    clrGrp = m.top.findNode("recPill5")
    clrBrd = m.top.findNode("recPillBrd5")
    clrBg = m.top.findNode("recPillBg5")
    clrTxt = m.top.findNode("recPillTxt5")
    if clrGrp <> invalid then
        clrGrp.visible = true
        clrGrp.translation = [118 + showTerms * 228, 0]
        if isRecFocus and m.recentPillIdx = showTerms then
            clrBrd.opacity = 1.0
            clrBg.color = "#DC2626"
            clrTxt.color = "#FFFFFF"
        else
            clrBrd.opacity = 0.0
            clrBg.color = "#26142A"
            clrTxt.color = "#FCA5A5"
        end if
    end if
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

    ' 1. Episode & Season picker overlay (Rebuilt v1.1.29)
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

        if m.epFocusArea = "seasons" then
            if key = "left" then
                if m.epSeasonIdx > 0 then
                    m.epSeasonIdx = m.epSeasonIdx - 1
                    m.epSeasonWinStart = adjustWindowStart(m.epSeasonIdx, m.epSeasonWinStart, m.epSeasonsList.Count())
                    renderEpisodeSeasonPills()
                    loadSelectedSeasonEpisodes()
                end if
                return true
            else if key = "right" then
                if m.epSeasonIdx < m.epSeasonsList.Count() - 1 then
                    m.epSeasonIdx = m.epSeasonIdx + 1
                    m.epSeasonWinStart = adjustWindowStart(m.epSeasonIdx, m.epSeasonWinStart, m.epSeasonsList.Count())
                    renderEpisodeSeasonPills()
                    loadSelectedSeasonEpisodes()
                end if
                return true
            else if key = "down" or key = "OK" then
                if m.currentEpisodes.Count() > 0 then
                    m.epFocusArea = "episodes"
                    renderEpisodeSeasonPills()
                    m.episodeList.SetFocus(true)
                end if
                return true
            end if
            return true
        else
            if key = "up" and m.episodeList.itemFocused <= 0 and m.epSeasonsList.Count() > 0 then
                m.epFocusArea = "seasons"
                m.episodeList.SetFocus(false)
                renderEpisodeSeasonPills()
                m.epSeasonFocus.SetFocus(true)
                return true
            else if key = "left" and m.epSeasonsList.Count() > 1 then
                m.epFocusArea = "seasons"
                m.episodeList.SetFocus(false)
                renderEpisodeSeasonPills()
                m.epSeasonFocus.SetFocus(true)
                return true
            end if
            return false
        end if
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
            m.streamFailCount = 0
            m.currentStreamIdx = (m.currentStreamIdx + 1) mod m.currentStreams.Count()
            playCurrentStreamIndex()
            return true
        else if key = "left" and m.currentStreams.Count() > 1 then
            m.streamFailCount = 0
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
                if m.detailBtnIdx = 3 then
                    m.detailBtnIdx = 2
                else if m.detailBtnIdx = 2 then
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
                else if m.detailBtnIdx = 2 then
                    m.detailBtnIdx = 3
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
                    else if m.detailBtnIdx = 3 then
                        BestCine_CycleSourceFilter()
                        refreshSourceFilterLabels()
                        refreshDetailButtons()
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

    ' 2c. Redesigned Changelog / Update Cards Overlay
    if m.changelogOverlay.visible then
        if key = "back" then
            closeChangelogOverlay(false)
            return true
        else if key = "left" then
            m.changelogBtnIdx = 0
            updateChangelogButtons()
            return true
        else if key = "right" and m.clBtn1.visible then
            m.changelogBtnIdx = 1
            updateChangelogButtons()
            return true
        else if key = "OK" then
            closeChangelogOverlay(m.changelogBtnIdx = 1)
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

    ' 3. Sidebar Navigation (0=Início, 1=Guia TV, 2=Jogos, 3=Filmes, 4=Séries, 5=Busca, 6=Biblioteca, 7=Ajustes)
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
            else if m.navIndex = 1 or m.navIndex = 2 or m.navIndex = 3 or m.navIndex = 4 then
                focusCatBar(m.navIndex)
            else if m.navIndex = 5 then
                focusSearchBox()
            else if m.navIndex = 6 then
                tryFocusGrid(m.libraryGrid)
            else if m.navIndex = 7 then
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

    ' 5. Interactive Category Pill Bars (1=Guia TV, 2=Jogos, 3=Filmes, 4=Séries)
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
                if m.sportsCatIdx > 0 then
                    m.sportsCatIdx = m.sportsCatIdx - 1
                    applySportsCategoryFilter()
                else
                    focusSidebar()
                end if
            else if m.navIndex = 3 then
                if m.movieGenreIdx > 0 then
                    m.movieGenreIdx = m.movieGenreIdx - 1
                    m.movieWinStart = adjustWindowStart(m.movieGenreIdx, m.movieWinStart, m.movieGenres.Count())
                    renderAllPillBars()
                    m.pendingCatTab = 3
                    m.catDebounceTimer.control = "stop"
                    m.catDebounceTimer.control = "start"
                else
                    focusSidebar()
                end if
            else if m.navIndex = 4 then
                if m.seriesGenreIdx > 0 then
                    m.seriesGenreIdx = m.seriesGenreIdx - 1
                    m.seriesWinStart = adjustWindowStart(m.seriesGenreIdx, m.seriesWinStart, m.seriesGenres.Count())
                    renderAllPillBars()
                    m.pendingCatTab = 4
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
            else if m.navIndex = 2 and m.sportsCatIdx < m.sportsTabs.Count() - 1 then
                m.sportsCatIdx = m.sportsCatIdx + 1
                applySportsCategoryFilter()
            else if m.navIndex = 3 and m.movieGenreIdx < m.movieGenres.Count() - 1 then
                m.movieGenreIdx = m.movieGenreIdx + 1
                m.movieWinStart = adjustWindowStart(m.movieGenreIdx, m.movieWinStart, m.movieGenres.Count())
                renderAllPillBars()
                m.pendingCatTab = 3
                m.catDebounceTimer.control = "stop"
                m.catDebounceTimer.control = "start"
            else if m.navIndex = 4 and m.seriesGenreIdx < m.seriesGenres.Count() - 1 then
                m.seriesGenreIdx = m.seriesGenreIdx + 1
                m.seriesWinStart = adjustWindowStart(m.seriesGenreIdx, m.seriesWinStart, m.seriesGenres.Count())
                renderAllPillBars()
                m.pendingCatTab = 4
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
                if m.sportsErrorMsg <> "" or not m.sportsLoaded then
                    loadSportsToday()
                else
                    applySportsCategoryFilter()
                    tryFocusGrid(m.sportsGrid)
                end if
            else if m.navIndex = 3 then
                g = m.movieGenres[m.movieGenreIdx]
                if g.id <> m.movieLoadedGenreId then
                    loadTmdbCategory("movie", g.id)
                else
                    tryFocusGrid(m.moviesGrid)
                end if
            else if m.navIndex = 4 then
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
                tryFocusGrid(m.sportsGrid)
            else if m.navIndex = 3 then
                g = m.movieGenres[m.movieGenreIdx]
                if g.id <> m.movieLoadedGenreId then loadTmdbCategory("movie", g.id)
                tryFocusGrid(m.moviesGrid)
            else if m.navIndex = 4 then
                g = m.seriesGenres[m.seriesGenreIdx]
                if g.id <> m.seriesLoadedGenreId then loadTmdbCategory("series", g.id)
                tryFocusGrid(m.seriesGrid)
            end if
            return true
        end if
        return true
    end if

    ' 6. Search Box & Buscas Recentes (Tab 5)
    if m.navIndex = 5 and m.focusZone = "searchbox" then
        if key = "left" or key = "back" then
            focusSidebar()
            return true
        else if key = "down" then
            if m.recentSearches.Count() > 0 then
                m.recentPillIdx = 0
                focusSearchRecent()
            else
                tryFocusGrid(m.searchGrid)
            end if
            return true
        else if key = "OK" then
            openSearchKeyboard()
            return true
        end if
        return true
    end if

    if m.navIndex = 5 and m.focusZone = "searchrecent" then
        totRec = getRecentPillTotal()
        showTerms = totRec - 1
        if key = "back" then
            focusSidebar()
            return true
        else if key = "up" then
            focusSearchBox()
            return true
        else if key = "down" then
            tryFocusGrid(m.searchGrid)
            return true
        else if key = "left" then
            if m.recentPillIdx > 0 then
                m.recentPillIdx = m.recentPillIdx - 1
                renderRecentSearchPills()
            else
                focusSidebar()
            end if
            return true
        else if key = "right" then
            if m.recentPillIdx < totRec - 1 then
                m.recentPillIdx = m.recentPillIdx + 1
                renderRecentSearchPills()
            end if
            return true
        else if key = "OK" then
            if m.recentPillIdx = showTerms then
                BestCine_ClearRecentSearches()
                m.recentSearches = []
                renderRecentSearchPills()
                focusSearchBox()
            else if m.recentPillIdx >= 0 and m.recentPillIdx < m.recentSearches.Count() then
                chosenTerm = m.recentSearches[m.recentPillIdx]
                executeSearchQuery(chosenTerm)
                focusSearchBox()
            end if
            return true
        end if
        return true
    end if

    ' 7. Settings Buttons (Tab 7, buttons 0..7)
    if m.navIndex = 7 and m.focusZone = "settings" then
        if key = "up" then
            if m.settingsBtnIdx > 0 then
                m.settingsBtnIdx = m.settingsBtnIdx - 1
                updateSettingsButtons()
            end if
            return true
        else if key = "down" then
            if m.settingsBtnIdx < 7 then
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
                BestCine_CycleSourceFilter()
                refreshSourceFilterLabels()
                updateSettingsButtons()
            else if m.settingsBtnIdx = 2 then
                openChangelogOverlay(false, "", m.lastRemoteCfg)
            else if m.settingsBtnIdx = 3 then
                openConfigUrlDialog()
            else if m.settingsBtnIdx = 4 then
                openExtraTvAddonsDialog()
            else if m.settingsBtnIdx = 5 then
                openM3uDialog()
            else if m.settingsBtnIdx = 6 then
                showLoginScreen()
            else if m.settingsBtnIdx = 7 then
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
            if m.navIndex = 1 or m.navIndex = 2 or m.navIndex = 3 or m.navIndex = 4 then
                focusCatBar(m.navIndex)
            else if m.navIndex = 5 then
                focusSearchBox()
            else
                focusSidebar()
            end if
            return true
        else if key = "up" then
            if m.navIndex = 0 then
                focusHero()
                return true
            else if m.navIndex = 1 or m.navIndex = 2 or m.navIndex = 3 or m.navIndex = 4 then
                focusCatBar(m.navIndex)
                return true
            else if m.navIndex = 5 then
                if m.recentSearches.Count() > 0 then
                    focusSearchRecent()
                else
                    focusSearchBox()
                end if
                return true
            end if
        end if
    end if

    return false
end function
