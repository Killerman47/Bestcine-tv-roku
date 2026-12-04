sub init()
    m.top.functionName = "executeTask"
end sub

sub executeTask()
    act = m.top.action
    base = m.top.baseUrl
    if base = invalid or base = "" then base = BestCine_GetBaseUrl()
    while Right(base, 1) = "/"
        base = Left(base, Len(base) - 1)
    end while

    if act = "sync_remote_config" then
        m.top.result = doSyncRemoteConfig()
    else if act = "init_qr" then
        doSyncRemoteConfig()
        base = BestCine_GetBaseUrl()
        while Right(base, 1) = "/"
            base = Left(base, Len(base) - 1)
        end while
        m.top.result = doInitQr(base)
    else if act = "poll_qr" then
        m.top.result = doPollQr(base, m.top.deviceCode)
    else if act = "check_token" then
        m.top.result = doCheckToken(base, m.top.token)
    else if act = "load_catalog" then
        m.top.result = doLoadCatalog(base, m.top.token, m.top.m3uUrl)
    else if act = "load_tmdb_category" then
        m.top.result = doLoadTmdbCategory(base, m.top.token, m.top.mediaType, m.top.genreId)
    else if act = "search_tmdb" then
        m.top.result = doSearchTmdb(base, m.top.token, m.top.searchQuery)
    else if act = "resolve_stream" then
        m.top.result = doResolveStream(base, m.top.token, m.top.streamId, m.top.mediaType, m.top.tmdbId, m.top.imdbId)
    else if act = "load_episodes" then
        m.top.result = doLoadEpisodes(base, m.top.token, m.top.streamId, m.top.tmdbId, m.top.imdbId, m.top.searchQuery)
    else if act = "load_season_episodes" then
        m.top.result = doLoadSeasonEpisodes(base, m.top.token, m.top.streamId, m.top.tmdbId, m.top.imdbId, m.top.seasonNum, m.top.searchQuery)
    else if act = "load_details" then
        m.top.result = doLoadDetails(base, m.top.token, m.top.mediaType, m.top.mediaId, m.top.tmdbId, m.top.searchQuery)
    else if act = "load_player_extras" then
        m.top.result = doLoadPlayerExtras(m.top.mediaType, m.top.mediaId, m.top.tmdbId)
    else if act = "load_sports" then
        m.top.result = doLoadSportsToday()
    end if
end sub

function createHttp(url as String) as Object
    http = CreateObject("roUrlTransfer")
    http.SetUrl(url)
    http.SetCertificatesFile("common:/certs/ca-bundle.crt")
    http.EnableEncodings(true)
    http.RetainBodyOnError(true)
    http.AddHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0 Safari/537.36")
    http.AddHeader("Accept", "application/json, */*")
    return http
end function

function httpGetSigned(url as String, token as String, timeoutMs = 14000 as Integer, allowClockRetry = true as Boolean) as Object
    http = createHttp(url)
    if token <> "" then
        BestCine_SignUrlIfNeeded(http, url, token)
    end if
    port = CreateObject("roMessagePort")
    http.SetMessagePort(port)
    if http.AsyncGetToString() then
        msg = wait(timeoutMs, port)
        if type(msg) = "roUrlEvent" then
            rCode = msg.GetResponseCode()
            hdrs = msg.GetResponseHeaders()
            calibrated = false
            if hdrs <> invalid and rCode >= 200 and rCode < 500 then
                calibrated = BestCine_CalibrateClockFromHeaders(hdrs)
            end if
            if rCode = 403 and calibrated and allowClockRetry and token <> "" then
                return httpGetSigned(url, token, timeoutMs, false)
            end if
            fReason = ""
            if rCode <= 0 or rCode >= 400 then
                fReason = msg.GetFailureReason()
                if fReason = invalid then fReason = ""
            end if
            return { code: rCode, body: msg.GetString(), reason: fReason }
        else
            http.AsyncCancel()
            return { code: -28, body: "", reason: "timeout" }
        end if
    end if
    return { code: 0, body: "", reason: "Falha ao iniciar requisição HTTP" }
end function

' Official BestCine TV TMDB helper: tries api.themoviedb.org first, falls back to api.tmdb.org if ISP blocks it
function tmdbGet(pathAndQuery as String) as Object
    key = BestCine_GetTmdbKey()
    sep = "?"
    if Instr(1, pathAndQuery, "?") > 0 then sep = "&"
    suffix = pathAndQuery + sep + "api_key=" + key

    u1 = "https://api.themoviedb.org/3" + suffix
    r = httpGetSigned(u1, "", 10000)
    if r.code >= 200 and r.code < 300 and r.body <> "" then
        return r
    end if

    u2 = "https://api.tmdb.org/3" + suffix
    return httpGetSigned(u2, "", 10000)
end function

function httpPostRaw(url as String, bodyStr as String) as Object
    http = createHttp(url)
    http.AddHeader("Content-Type", "application/json")
    port = CreateObject("roMessagePort")
    http.SetMessagePort(port)
    if http.AsyncPostFromString(bodyStr) then
        msg = wait(12000, port)
        if type(msg) = "roUrlEvent" then
            return { code: msg.GetResponseCode(), body: msg.GetString() }
        end if
    end if
    return { code: 0, body: "" }
end function

function doInitQr(base as String) as Object
    endpoint = base + "/api/tv/code"
    resp = httpPostRaw(endpoint, "{}")
    if resp.code = 405 then
        resp = httpGetSigned(endpoint, "")
    end if

    if resp.code = 0 then
        return { ok: false, error: "Não foi possível conectar ao BestCine. Verifique sua internet/DNS." }
    end if
    if resp.code = 429 then
        return { ok: false, error: "Muitas tentativas. Aguarde um minuto e tente novamente." }
    end if
    if resp.code < 200 or resp.code >= 300 then
        return { ok: false, error: "Servidor BestCine retornou HTTP " + resp.code.ToStr().Trim() + " ao gerar o QR Code." }
    end if

    data = ParseJson(resp.body)
    if type(data) <> "roAssociativeArray" then
        return { ok: false, error: "Resposta inválida ao gerar o QR Code." }
    end if

    devCode = getStrField(data, ["device_code", "deviceCode", "code"])
    dispCode = getStrField(data, ["display_code", "displayCode", "user_code", "code"])
    if dispCode = "" then dispCode = devCode
    verifyUrl = getStrField(data, ["verify_url", "verifyUrl", "verification_uri"])
    if verifyUrl = "" then verifyUrl = base + "/tv?code=" + dispCode

    if devCode = "" and dispCode = "" then
        return { ok: false, error: "Servidor não retornou código de pareamento." }
    end if

    return { ok: true, device_code: devCode, display_code: dispCode, verify_url: verifyUrl }
end function

function extractBestCineUser(data as Object) as Object
    uObj = data
    if data.usuario <> invalid and type(data.usuario) = "roAssociativeArray" then
        uObj = data.usuario
    end if

    tok = getStrField(uObj, ["token_instalacao", "token", "access_token"])
    if tok = "" then tok = getStrField(data, ["token_instalacao", "token", "access_token"])

    nome = getStrField(uObj, ["nome", "name", "username", "email"])
    if nome = "" and type(data.usuario) = "roString" then nome = data.usuario
    if nome = "" then nome = getStrField(data, ["nome", "email"])
    if nome = "" then nome = "Conta BestCine"

    email = getStrField(uObj, ["email"])
    if email = "" then email = getStrField(data, ["email"])
    avatar = getStrField(uObj, ["avatar"])
    if avatar = "" then avatar = getStrField(data, ["avatar"])
    plano = getStrField(uObj, ["plano", "plan"])
    if plano = "" then plano = getStrField(data, ["plano", "plan"])
    if plano = "" then plano = "BestCine"
    venc = getStrField(uObj, ["vencimento_apoio", "vencimento"])
    if venc = "" then venc = getStrField(data, ["vencimento_apoio", "vencimento"])

    banido = false
    if uObj.banido = true or data.banido = true then banido = true
    if type(uObj.banido) = "roInt" and uObj.banido <> 0 then banido = true
    motivoBan = getStrField(uObj, ["motivo_ban"])
    if motivoBan = "" then motivoBan = getStrField(data, ["motivo_ban"])

    return {
        token: tok, usuario: nome, email: email, avatar: avatar,
        plano: plano, vencimento: venc, banido: banido, motivo_ban: motivoBan
    }
end function

function doPollQr(base as String, deviceCode as String) as Object
    if deviceCode = invalid or deviceCode = "" then
        return { status: "error", error: "Sessão de QR Code inválida." }
    end if

    resp = httpGetSigned(base + "/api/tv/poll?device_code=" + deviceCode, "")
    if resp.code = 0 then return { status: "pending" }
    if resp.code = 410 or resp.code = 404 then
        return { status: "expired", error: "O código expirou. Clique em Gerar novo QR Code." }
    end if

    data = ParseJson(resp.body)
    if type(data) <> "roAssociativeArray" then return { status: "pending" }

    info = extractBestCineUser(data)
    if info.banido = true then
        msg = "Sua conta BestCine está suspensa."
        if info.motivo_ban <> "" then msg = "Conta BestCine suspensa: " + info.motivo_ban
        return { status: "banned", error: msg }
    end if

    st = LCase(getStrField(data, ["status"]))
    if st = "expired" or st = "cancelled" then
        return { status: "expired", error: "O código expirou. Gere um novo QR Code." }
    end if

    if info.token <> "" or st = "approved" or st = "authorized" or st = "ok" or data.autorizado = true then
        if info.token = "" then
            return { status: "error", error: "Resposta inválida do servidor BestCine ao confirmar login." }
        end if
        BestCine_SaveSession(info)
        return { status: "approved", session: info }
    end if

    return { status: "pending" }
end function

function doCheckToken(base as String, token as String) as Object
    if token = invalid or token = "" then return { valid: false, reason: "missing" }
    resp = httpGetSigned(base + "/api/app/status?token=" + token, token)
    if resp.code = 0 then return { valid: true, offline: true }

    data = ParseJson(resp.body)
    if type(data) = "roAssociativeArray" then
        if data.token_invalido = true or resp.code = 401 or resp.code = 403 then
            BestCine_ClearSession()
            return { valid: false, reason: "Sessão expirada ou token redefinido." }
        end if
        info = extractBestCineUser(data)
        if info.banido = true then
            BestCine_ClearSession()
            return { valid: false, reason: "Sua conta BestCine está suspensa." }
        end if
        sess = BestCine_LoadSession()
        if sess <> invalid then
            if info.usuario <> "" and info.usuario <> "Conta BestCine" then sess.usuario = info.usuario
            if info.email <> "" then sess.email = info.email
            if info.plano <> "" then sess.plano = info.plano
            if info.vencimento <> "" then sess.vencimento = info.vencimento
            BestCine_SaveSession(sess)
            return { valid: true, session: sess }
        end if
    end if
    return { valid: true }
end function

function doSyncRemoteConfig() as Object
    dt = CreateObject("roDateTime")
    ts = dt.AsSeconds().ToStr().Trim()

    candidates = []
    customUrl = BestCine_GetConfigUrl()
    if customUrl <> "" then
        candidates.Push({ label: "custom", url: customUrl })
    end if
    candidates.Push({ label: "Beta", url: "https://raw.githubusercontent.com/Killerman47/Bestcine-tv-roku/Beta/config.json" })
    candidates.Push({ label: "main", url: "https://raw.githubusercontent.com/Killerman47/Bestcine-tv-roku/main/config.json" })
    candidates.Push({ label: "master", url: "https://raw.githubusercontent.com/Killerman47/Bestcine-tv-roku/master/config.json" })

    for each cand in candidates
        sep = "?"
        if Instr(1, cand.url, "?") > 0 then sep = "&"
        fullUrl = cand.url + sep + "t=" + ts
        resp = httpGetSigned(fullUrl, "", 7000)
        if resp.code >= 200 and resp.code < 300 and resp.body <> "" then
            parsed = ParseJson(resp.body)
            if type(parsed) = "roAssociativeArray" then
                BestCine_SaveRemoteConfig(parsed)
                return { ok: true, source: cand.label, config: parsed }
            end if
        end if
    end for

    cached = BestCine_GetRemoteConfig()
    return { ok: false, source: "local", config: cached }
end function

function doLoadCatalog(base as String, token as String, m3uUrl as String) as Object
    channels = []
    movies = []
    series = []
    rows = []
    diagNotes = []

    ' 0. Pull remote config.json from GitHub (Beta -> main -> master) before loading catalogs!
    cfgSync = doSyncRemoteConfig()
    remoteCfg = cfgSync.config
    diagNotes.Push("cfg:" + cfgSync.source)

    ' Re-resolve base URL in case config.json updated it
    effBase = BestCine_GetBaseUrl()
    if effBase <> "" then base = effBase
    while Right(base, 1) = "/"
        base = Left(base, Len(base) - 1)
    end while

    ' Apply remote M3U URL if user has not set a custom local M3U
    effM3u = m3uUrl
    if (effM3u = invalid or effM3u = "") and remoteCfg <> invalid and remoteCfg.m3u_url <> invalid and type(remoteCfg.m3u_url) = "roString" then
        effM3u = remoteCfg.m3u_url.Trim()
    end if

    acctBase = base
    if token <> "" then acctBase = base + "/" + token

    ' 1. Official BestCine manifest.json
    manResp = httpGetSigned(acctBase + "/manifest.json", token)
    diagNotes.Push("manifest:" + manResp.code.ToStr().Trim())

    ' 2. Official BestCine Live TV catalog: /<token>/bestcine-tv/catalog.json (SIGNED)
    bestcineChannels = []
    extraChannels = []
    tvErrorMsg = ""
    liveResp = httpGetSigned(acctBase + "/bestcine-tv/catalog.json", token)
    diagNotes.Push("tv:" + liveResp.code.ToStr().Trim())
    if liveResp.code >= 200 and liveResp.code < 300 and liveResp.body <> "" then
        metas = extractMetasArray(ParseJson(liveResp.body))
        if metas <> invalid then
            for each mItem in metas
                ch = normalizeLiveItem(mItem, acctBase)
                if ch <> invalid then
                    ch.isExtraSource = false
                    bestcineChannels.Push(ch)
                    channels.Push(ch)
                end if
            end for
        end if
        if bestcineChannels.Count() = 0 then
            tvErrorMsg = "Grade de canais retornou vazia para esta conta."
        end if
    else
        rTxt = ""
        if liveResp.reason <> invalid then rTxt = liveResp.reason
        tvErrorMsg = BestCine_ClassifyHttpError(liveResp.code, rTxt)
    end if

    ' 3. Optional user or remote config M3U list (tagged as extra source -> goes to END of category bar)
    if effM3u <> invalid and effM3u <> "" then
        m3uResp = httpGetSigned(effM3u, "")
        if m3uResp.code >= 200 and m3uResp.code < 300 and m3uResp.body <> "" then
            for each c in parseM3uPlaylist(m3uResp.body)
                c.isExtraSource = true
                extraChannels.Push(c)
                channels.Push(c)
            end for
        end if
    end if

    ' 3b. Extra TV Add-ons (Stremio-format manifest.json providers -> goes to END of category bar)
    extraAddons = []
    localAddons = BestCine_LoadExtraTvAddons()
    for each la in localAddons
        extraAddons.Push(la)
    end for
    if remoteCfg <> invalid and type(remoteCfg.extra_tv_addons) = "roArray" then
        for each ra in remoteCfg.extra_tv_addons
            if type(ra) = "roAssociativeArray" and ra.url <> invalid and ra.url <> "" then
                dupA = false
                for each ea in extraAddons
                    if LCase(ea.url) = LCase(ra.url) then dupA = true
                end for
                if not dupA then extraAddons.Push(ra)
            end if
        end for
    end if
    extraTvCount = 0
    for each addon in extraAddons
        if type(addon) = "roAssociativeArray" and addon.url <> invalid and addon.url <> "" then
            addonChs = fetchExtraTvAddonChannels(addon.name, addon.url)
            for each ac in addonChs
                ac.isExtraSource = true
                extraChannels.Push(ac)
                channels.Push(ac)
                extraTvCount = extraTvCount + 1
            end for
        end if
    end for
    if extraAddons.Count() > 0 then
        diagNotes.Push("addons:" + extraTvCount.ToStr().Trim())
    end if

    ' 4. Official BestCine Account Series Catalog + TMDB pt-BR Movies & Series (APK 1.1.20 parity)
    popMovies = fetchTmdbList("/discover/movie?language=pt-BR&region=BR&sort_by=popularity.desc&include_adult=false&page=1", "movie", "Filmes Populares", acctBase)
    nowMovies = fetchTmdbList("/movie/now_playing?language=pt-BR&region=BR&page=1", "movie", "Lançamentos nos Cinemas", acctBase)
    bcSeries = fetchBestCineCatalog(acctBase, token, "series", "bestcine_series", "Destaques BestCine")
    popSeries = bcSeries
    if popSeries.Count() < 12 then
        tmdbPopS = fetchTmdbList("/discover/tv?language=pt-BR&sort_by=popularity.desc&include_adult=false&page=1", "series", "Séries Populares", acctBase)
        for each tsIt in tmdbPopS
            if not hasItemId(popSeries, tsIt.id) then popSeries.Push(tsIt)
        end for
    end if
    topSeries = fetchTmdbList("/trending/tv/week?language=pt-BR&page=1", "series", "Séries em Alta", acctBase)

    diagNotes.Push("filmes:" + popMovies.Count().ToStr().Trim())
    diagNotes.Push("series:" + popSeries.Count().ToStr().Trim() + "(bc:" + bcSeries.Count().ToStr().Trim() + ")")

    ' Fallback to Cinemeta only if TMDB completely unreachable
    if popMovies.Count() = 0 then
        popMovies = fetchCinemetaList("movie", "Filmes Populares", acctBase)
    end if
    if popSeries.Count() = 0 then
        popSeries = fetchCinemetaList("series", "Séries Populares", acctBase)
    end if

    for each mv in popMovies : movies.Push(mv) : end for
    for each mv in nowMovies
        if not hasItemId(movies, mv.id) then movies.Push(mv)
    end for

    for each sr in popSeries : series.Push(sr) : end for
    for each sr in topSeries
        if not hasItemId(series, sr.id) then series.Push(sr)
    end for

    ' 5. Build Home Rows: balanced mix so Movies, Series, and Live TV are ALL immediately visible on Início!
    if popMovies.Count() > 0 then
        rows.Push({ title: "Filmes Populares · BestCine", isLiveRow: false, items: popMovies })
    end if
    if popSeries.Count() > 0 then
        rows.Push({ title: "Séries Populares · BestCine", isLiveRow: false, items: popSeries })
    end if
    if nowMovies.Count() > 0 then
        rows.Push({ title: "Lançamentos de Filmes", isLiveRow: false, items: nowMovies })
    end if
    if topSeries.Count() > 0 then
        rows.Push({ title: "Séries em Alta na Semana", isLiveRow: false, items: topSeries })
    end if

    ' Group Live TV channels:
    '   1. Everything containing "Canais |" FIRST (official BestCine categories)
    '   2. Other non-generic BestCine categories (if any)
    '   3. Extra source categories (Add-ons / M3U) at the END of the category ruler
    '   4. Generic tabs (Outros, Geral, Sem Categoria, TV, Canais, Ao Vivo, Live, etc.) REMOVED from the ruler!
    groupsMap = {}
    canonName = {}
    bcPipeOrder = []
    bcOtherOrder = []
    extraOrder = []

    ' Pass 1: Official BestCine channels
    for each ch in bestcineChannels
        grp = ch.category
        if grp = invalid or grp.Trim() = "" then grp = ""
        grp = grp.Trim()
        gKey = LCase(grp)
        hasPipe = (Instr(1, gKey, "canais |") > 0 or Instr(1, gKey, "canais|") > 0)
        isGen = (not hasPipe) and isGenericTvCategory(grp)
        if not isGen and grp <> "" then
            if not canonName.DoesExist(gKey) then
                canonName[gKey] = grp
                groupsMap[grp] = []
                if hasPipe then
                    bcPipeOrder.Push(grp)
                else
                    bcOtherOrder.Push(grp)
                end if
            end if
            realGrp = canonName[gKey]
            ch.category = realGrp
            groupsMap[realGrp].Push(ch)
        end if
    end for

    ' Pass 2: Extra source channels (Add-ons / M3U) strictly at the END of the category ruler!
    for each exCh in extraChannels
        grp = exCh.category
        if grp = invalid or grp.Trim() = "" then grp = ""
        grp = grp.Trim()
        gKey = LCase(grp)
        if grp <> "" and not isGenericTvCategory(grp) then
            if canonName.DoesExist(gKey) then
                exGrp = grp + " (Extra)"
                exKey = LCase(exGrp)
                if not canonName.DoesExist(exKey) then
                    canonName[exKey] = exGrp
                    groupsMap[exGrp] = []
                    extraOrder.Push(exGrp)
                end if
                realGrp = canonName[exKey]
                exCh.category = realGrp
                exCh.subtitle = realGrp
                groupsMap[realGrp].Push(exCh)
            else
                canonName[gKey] = grp
                groupsMap[grp] = []
                extraOrder.Push(grp)
                exCh.category = grp
                groupsMap[grp].Push(exCh)
            end if
        end if
    end for

    groupOrder = []
    for each g0 in bcPipeOrder : groupOrder.Push(g0) : end for
    for each g1 in bcOtherOrder : groupOrder.Push(g1) : end for
    for each g2 in extraOrder : groupOrder.Push(g2) : end for

    ' Add top 4 Live TV groups on Home (full list with category filter is in Guia TV!)
    liveLim = 4
    if groupOrder.Count() < liveLim then liveLim = groupOrder.Count()
    for i = 0 to liveLim - 1
        gName = groupOrder[i]
        rows.Push({ title: "TV ao Vivo · " + gName, isLiveRow: true, items: groupsMap[gName] })
    end for

    diagStr = ""
    for i = 0 to diagNotes.Count() - 1
        if i > 0 then diagStr = diagStr + " | "
        diagStr = diagStr + diagNotes[i]
    end for
    diagStr = BestCine_MaskTokens(diagStr + " | canais:" + channels.Count().ToStr().Trim())
    if tvErrorMsg <> "" and channels.Count() > 0 then
        tvErrorMsg = ""
    end if

    return {
        ok: true,
        channels: channels,
        movies: movies,
        series: series,
        rows: rows,
        tvCategories: groupOrder,
        remoteConfig: remoteCfg,
        configSource: cfgSync.source,
        tvError: BestCine_MaskTokens(tvErrorMsg),
        diag: diagStr
    }
end function

function hasItemId(arr as Object, cid as String) as Boolean
    for each it in arr
        if it.id = cid then return true
    end for
    return false
end function

function fetchBestCineCatalog(acctBase as String, token as String, mType as String, catalogId as String, catLabel as String) as Object
    out = []
    if acctBase = invalid or acctBase = "" or catalogId = "" then return out
    normType = normalizeCatalogType(mType)
    cUrl = acctBase + "/catalog/" + normType + "/" + catalogId + ".json"
    resp = httpGetSigned(cUrl, token, 10000)
    if resp.code < 200 or resp.code >= 300 or resp.body = "" then return out

    metas = extractMetasArray(ParseJson(resp.body))
    if metas = invalid then return out

    lim = 42
    if metas.Count() < lim then lim = metas.Count()
    typeLbl = "Filme"
    if normType = "series" then typeLbl = "Série"

    for i = 0 to lim - 1
        raw = metas[i]
        if type(raw) = "roAssociativeArray" then
            cid = getStrField(raw, ["id", "imdb_id"])
            cname = stripNonLatin1(getStrField(raw, ["name", "title"]))
            if cid <> "" and cname <> "" then
                poster = getStrField(raw, ["poster"])
                if poster = "" then poster = "pkg:/images/fallback_poster.png"
                bg = getStrField(raw, ["background"])
                if bg = "" then bg = "pkg:/images/login_fundo.jpg"
                tid = ""
                imdbStr = ""
                if Left(cid, 5) = "tmdb:" then
                    tid = Mid(cid, 6).Split(":")[0]
                else if Left(cid, 2) = "tt" then
                    imdbStr = cid.Split(":")[0]
                end if

                rel = getStrField(raw, ["releaseInfo", "year"])
                yr = ""
                if Len(rel) >= 4 then yr = Left(rel, 4)
                rating = getStrField(raw, ["imdbRating"])
                subTxt = typeLbl
                if yr <> "" then subTxt = subTxt + " · " + yr
                if rating <> "" and rating <> "0" then subTxt = subTxt + " · Nota " + rating

                desc = stripNonLatin1(getStrField(raw, ["description"]))
                if desc = "" then desc = catLabel + " · BestCine TV"

                out.Push({
                    id: cid,
                    tmdbId: tid,
                    imdbId: imdbStr,
                    title: cname,
                    category: catLabel,
                    subtitle: subTxt,
                    mediaType: normType,
                    poster: poster,
                    backdrop: bg,
                    streamUrl: acctBase + "/bestcine-vod/stream/" + normType + "/" + cid + ".json",
                    streamFormat: "mp4",
                    description: desc,
                    isLive: false,
                    needsResolve: true
                })
            end if
        end if
    end for
    return out
end function

function doLoadTmdbCategory(base as String, token as String, mType as String, genreId as String) as Object
    acctBase = base
    if token <> "" then acctBase = base + "/" + token

    items = []
    if Left(genreId, 3) = "bc_" then
        bcCatId = Mid(genreId, 4)
        bcLbl = "Destaques BestCine"
        if bcCatId = "bestcine_dorama" then bcLbl = "Doramas"
        if bcCatId = "bestcine_anime" then bcLbl = "Animes"
        if bcCatId = "bestcine_plat_crunchyroll" then bcLbl = "Crunchyroll"
        if bcCatId = "bestcine_plat_discovery" then bcLbl = "Discovery"
        items = fetchBestCineCatalog(acctBase, token, mType, bcCatId, bcLbl)
        if items.Count() = 0 and mType = "series" then
            if bcCatId = "bestcine_anime" or bcCatId = "bestcine_plat_crunchyroll" then
                items = fetchTmdbList("/discover/tv?language=pt-BR&sort_by=popularity.desc&with_genres=16&with_original_language=ja&page=1", "series", bcLbl, acctBase)
            else if bcCatId = "bestcine_dorama" then
                items = fetchTmdbList("/discover/tv?language=pt-BR&sort_by=popularity.desc&with_original_language=ko&page=1", "series", bcLbl, acctBase)
            else
                items = fetchTmdbList("/discover/tv?language=pt-BR&sort_by=popularity.desc&include_adult=false&page=1", "series", bcLbl, acctBase)
            end if
        end if
        return { ok: true, mediaType: mType, items: items }
    end if

    if mType = "movie" then
        if genreId = "popular" then
            items = fetchTmdbList("/discover/movie?language=pt-BR&region=BR&sort_by=popularity.desc&include_adult=false&page=1", "movie", "Populares", acctBase)
        else if genreId = "now_playing" then
            items = fetchTmdbList("/movie/now_playing?language=pt-BR&region=BR&page=1", "movie", "Lançamentos", acctBase)
        else if genreId = "top_rated" then
            items = fetchTmdbList("/movie/top_rated?language=pt-BR&region=BR&page=1", "movie", "Melhores Avaliados", acctBase)
        else
            items = fetchTmdbList("/discover/movie?language=pt-BR&region=BR&sort_by=popularity.desc&include_adult=false&with_genres=" + genreId + "&page=1", "movie", "Filmes", acctBase)
        end if
    else
        if genreId = "popular" then
            items = fetchTmdbList("/discover/tv?language=pt-BR&sort_by=popularity.desc&include_adult=false&page=1", "series", "Populares", acctBase)
        else if genreId = "trending" then
            items = fetchTmdbList("/trending/tv/week?language=pt-BR&page=1", "series", "Em Alta", acctBase)
        else if genreId = "on_the_air" then
            items = fetchTmdbList("/tv/on_the_air?language=pt-BR&page=1", "series", "Lançamentos", acctBase)
        else if genreId = "top_rated" then
            items = fetchTmdbList("/tv/top_rated?language=pt-BR&page=1", "series", "Melhores Avaliadas", acctBase)
        else
            items = fetchTmdbList("/discover/tv?language=pt-BR&sort_by=popularity.desc&include_adult=false&with_genres=" + genreId + "&page=1", "series", "Séries", acctBase)
        end if
    end if
    return { ok: true, mediaType: mType, items: items }
end function

function doSearchTmdb(base as String, token as String, queryStr as String) as Object
    acctBase = base
    if token <> "" then acctBase = base + "/" + token
    out = []
    if queryStr = invalid or queryStr.Trim() = "" then return { ok: true, items: out }

    ut = CreateObject("roUrlTransfer")
    enc = ut.Escape(queryStr.Trim())
    resp = tmdbGet("/search/multi?language=pt-BR&include_adult=false&page=1&query=" + enc)
    if resp.code >= 200 and resp.code < 300 and resp.body <> "" then
        parsed = ParseJson(resp.body)
        if type(parsed) = "roAssociativeArray" and type(parsed.results) = "roArray" then
            for each r in parsed.results
                if type(r) = "roAssociativeArray" then
                    mt = getStrField(r, ["media_type"])
                    if mt = "movie" then
                        it = normalizeTmdbItem(r, "movie", "Busca", acctBase)
                        if it <> invalid then out.Push(it)
                    else if mt = "tv" then
                        it = normalizeTmdbItem(r, "series", "Busca", acctBase)
                        if it <> invalid then out.Push(it)
                    end if
                end if
            end for
        end if
    end if
    return { ok: true, items: out }
end function

function fetchTmdbList(pathAndQuery as String, mType as String, catName as String, acctBase as String) as Object
    out = []
    resp = tmdbGet(pathAndQuery)
    if resp.code < 200 or resp.code >= 300 or resp.body = "" then return out
    parsed = ParseJson(resp.body)
    if type(parsed) <> "roAssociativeArray" or type(parsed.results) <> "roArray" then return out
    for each raw in parsed.results
        it = normalizeTmdbItem(raw, mType, catName, acctBase)
        if it <> invalid then out.Push(it)
    end for
    return out
end function

function normalizeTmdbItem(raw as Object, mType as String, catName as String, acctBase as String) as Object
    if type(raw) <> "roAssociativeArray" then return invalid
    tid = getStrField(raw, ["id"])
    cname = getStrField(raw, ["title", "name", "original_title", "original_name"])
    if tid = "" or cname = "" then return invalid

    pPath = getStrField(raw, ["poster_path"])
    bPath = getStrField(raw, ["backdrop_path"])
    poster = "pkg:/images/fallback_poster.png"
    if pPath <> "" then poster = "https://image.tmdb.org/t/p/w342" + pPath
    bg = "pkg:/images/login_fundo.jpg"
    if bPath <> "" then bg = "https://image.tmdb.org/t/p/w780" + bPath

    relDate = getStrField(raw, ["release_date", "first_air_date"])
    yr = ""
    if Len(relDate) >= 4 then yr = Left(relDate, 4)

    nota = ""
    if raw.vote_average <> invalid then
        v = Val(raw.vote_average.ToStr())
        if v > 0 then nota = "Nota " + Left(v.ToStr().Trim(), 3)
    end if

    typeLbl = "Filme"
    if mType = "series" then typeLbl = "Série"
    subTxt = typeLbl
    if yr <> "" then subTxt = subTxt + " · " + yr
    if nota <> "" then subTxt = subTxt + " · " + nota

    desc = getStrField(raw, ["overview"])
    if desc = "" then desc = catName + " · BestCine TV"

    return {
        id: "tmdb:" + tid,
        tmdbId: tid,
        title: cname,
        category: catName,
        subtitle: subTxt,
        mediaType: mType,
        poster: poster,
        backdrop: bg,
        streamUrl: acctBase + "/bestcine-vod/stream/" + mType + "/tmdb:" + tid + ".json",
        streamFormat: "hls",
        description: desc,
        isLive: false,
        needsResolve: true
    }
end function

function normalizeCatalogType(rawType as String) as String
    t = LCase(rawType.Trim())
    if t = "tv" or t = "show" or t = "series" or t = "serie" then return "series"
    return "movie"
end function

function translateCatalogLabel(rawCat as String) as String
    if rawCat = invalid then return "Destaques"
    c = rawCat.Trim()
    cLow = LCase(c)
    if cLow = "featured" or cLow = "top" or cLow = "popular" then return "Destaques"
    return c
end function

function fetchCinemetaList(mType as String, catName as String, acctBase as String) as Object
    out = []
    normType = normalizeCatalogType(mType)
    effCat = translateCatalogLabel(catName)
    resp = httpGetSigned("https://v3-cinemeta.strem.io/catalog/" + normType + "/top.json", "", 10000)
    if resp.code < 200 or resp.code >= 300 or resp.body = "" then return out
    metas = extractMetasArray(ParseJson(resp.body))
    if metas = invalid then return out
    lim = 24
    if metas.Count() < lim then lim = metas.Count()
    for i = 0 to lim - 1
        raw = metas[i]
        cid = getStrField(raw, ["id", "imdb_id"])
        cname = getStrField(raw, ["name", "title"])
        if cid <> "" and cname <> "" then
            poster = getStrField(raw, ["poster"])
            if poster = "" then poster = "pkg:/images/fallback_poster.png"
            bg = getStrField(raw, ["background"])
            if bg = "" then bg = "pkg:/images/login_fundo.jpg"
            typeLbl = "Filme"
            if mType = "series" then typeLbl = "Série"
            out.Push({
                id: cid,
                tmdbId: "",
                title: cname,
                category: effCat,
                subtitle: typeLbl,
                mediaType: normType,
                poster: poster,
                backdrop: bg,
                streamUrl: acctBase + "/bestcine-vod/stream/" + mType + "/" + cid + ".json",
                streamFormat: "hls",
                description: getStrField(raw, ["description"]),
                isLive: false,
                needsResolve: true
            })
        end if
    end for
    return out
end function

function extractMetasArray(parsed as Dynamic) as Dynamic
    if type(parsed) <> "roAssociativeArray" then return invalid
    if type(parsed.metas) = "roArray" then return parsed.metas
    if type(parsed.channels) = "roArray" then return parsed.channels
    if type(parsed.canais) = "roArray" then return parsed.canais
    if type(parsed.items) = "roArray" then return parsed.items
    return invalid
end function

function normalizeLiveItem(raw as Object, acctBase as String) as Object
    if type(raw) <> "roAssociativeArray" then return invalid
    cid = getStrField(raw, ["id", "channel_id"])
    cname = getStrField(raw, ["name", "title"])
    if cname = "" then return invalid
    if cid = "" then cid = cname

    grp = stripNonLatin1(getStrField(raw, ["group", "group_title", "group-title", "category", "categoria"]))
    ' Prefer an official "Canais | ..." category if present in genres/genre arrays!
    if (grp = "" or Instr(1, LCase(grp), "canais |") = 0) and raw.genres <> invalid then
        if type(raw.genres) = "roArray" and raw.genres.Count() > 0 then
            bestG = ""
            for each gv in raw.genres
                gs = stripNonLatin1(gv.ToStr().Trim())
                if gs <> "" then
                    if Instr(1, LCase(gs), "canais |") > 0 or Instr(1, LCase(gs), "canais|") > 0 then
                        bestG = gs
                        exit for
                    else if bestG = "" and not isGenericTvCategory(gs) then
                        bestG = gs
                    end if
                end if
            end for
            if bestG <> "" then grp = bestG
        else if (type(raw.genres) = "roString" or type(raw.genres) = "String") and grp = "" then
            grp = stripNonLatin1(raw.genres.Trim())
        end if
    end if
    if (grp = "" or Instr(1, LCase(grp), "canais |") = 0) and raw.genre <> invalid then
        if type(raw.genre) = "roArray" and raw.genre.Count() > 0 then
            bestG2 = ""
            for each gv2 in raw.genre
                gs2 = stripNonLatin1(gv2.ToStr().Trim())
                if gs2 <> "" then
                    if Instr(1, LCase(gs2), "canais |") > 0 or Instr(1, LCase(gs2), "canais|") > 0 then
                        bestG2 = gs2
                        exit for
                    else if bestG2 = "" and not isGenericTvCategory(gs2) then
                        bestG2 = gs2
                    end if
                end if
            end for
            if bestG2 <> "" then grp = bestG2
        else if (type(raw.genre) = "roString" or type(raw.genre) = "String") and grp = "" then
            grp = stripNonLatin1(raw.genre.Trim())
        end if
    end if
    if isGenericTvCategory(grp) then
        grp = ""
    end if

    logo = getStrField(raw, ["logo", "poster"])
    if logo = "" then logo = "pkg:/images/fallback_channel.png"
    bg = "pkg:/images/login_fundo.jpg"

    sUrl = getStrField(raw, ["url", "streamUrl"])
    needsRes = false
    if sUrl = "" then
        sUrl = acctBase + "/bestcine-tv/stream/" + cid + ".json"
        needsRes = true
    end if

    ' Keep only real non-generic channel description; card subtitle shows clean BestCine category (card already has AO VIVO badge!)
    rawDesc = stripNonLatin1(getStrField(raw, ["description"]))
    desc = cleanGenericTvDesc(rawDesc, cname, grp)

    return {
        id: cid,
        tmdbId: "",
        title: stripNonLatin1(cname),
        category: grp,
        subtitle: grp,
        mediaType: "tv",
        poster: logo,
        backdrop: bg,
        streamUrl: sUrl,
        streamFormat: detectStreamFormat(sUrl),
        description: desc,
        isLive: true,
        needsResolve: needsRes
    }
end function

function resolveSeriesIdentities(seriesId as String, tmdbId as String, imdbIdHint as String, titleHint as String) as Object
    ids = {
        tmdbId: "",
        imdbId: "",
        tvdbId: "",
        showName: "",
        poster: "pkg:/images/fallback_poster.png",
        backdrop: "pkg:/images/login_fundo.jpg",
        overview: "",
        seasons: []
    }
    if tmdbId <> invalid then ids.tmdbId = tmdbId.Trim()
    if imdbIdHint <> invalid then ids.imdbId = imdbIdHint.Trim()

    if seriesId <> invalid then
        sClean = seriesId.Trim()
        if Left(sClean, 5) = "tmdb:" then
            p = Mid(sClean, 6).Split(":")
            if p.Count() > 0 and ids.tmdbId = "" then ids.tmdbId = p[0].Trim()
        else if Left(sClean, 2) = "tt" then
            p2 = sClean.Split(":")
            if p2.Count() > 0 and ids.imdbId = "" then ids.imdbId = p2[0].Trim()
        end if
    end if

    ' 1. If we only have IMDb tt..., find TMDB ID in pt-BR
    if ids.tmdbId = "" and ids.imdbId <> "" then
        fResp = tmdbGet("/find/" + ids.imdbId + "?language=pt-BR&external_source=imdb_id")
        if fResp.code >= 200 and fResp.code < 300 and fResp.body <> "" then
            fData = ParseJson(fResp.body)
            if type(fData) = "roAssociativeArray" and type(fData.tv_results) = "roArray" and fData.tv_results.Count() > 0 then
                ids.tmdbId = getStrField(fData.tv_results[0], ["id"])
            end if
        end if
    end if

    ' 2. Fallback search by title if still no TMDB ID
    if ids.tmdbId = "" and titleHint <> invalid and titleHint.Trim() <> "" and Left(LCase(titleHint.Trim()), 2) <> "tt" then
        cleanQ = titleHint.Trim()
        pIdx = Instr(1, cleanQ, "(")
        if pIdx > 2 then cleanQ = Left(cleanQ, pIdx - 1).Trim()
        sr = tmdbGet("/search/tv?language=pt-BR&query=" + urlEscapeStr(cleanQ))
        if sr.code >= 200 and sr.code < 300 and sr.body <> "" then
            sd = ParseJson(sr.body)
            if type(sd) = "roAssociativeArray" and type(sd.results) = "roArray" and sd.results.Count() > 0 then
                ids.tmdbId = getStrField(sd.results[0], ["id"])
            end if
        end if
    end if

    ' 3. Fetch full TMDB show info + external_ids (imdb_id, tvdb_id) + ALL seasons
    if ids.tmdbId <> "" then
        showResp = tmdbGet("/tv/" + ids.tmdbId + "?language=pt-BR&append_to_response=external_ids")
        if showResp.code >= 200 and showResp.code < 300 and showResp.body <> "" then
            showData = ParseJson(showResp.body)
            if type(showData) = "roAssociativeArray" then
                ids.showName = stripNonLatin1(getStrField(showData, ["name", "original_name"]))
                ids.overview = stripNonLatin1(getStrField(showData, ["overview"]))
                sp = getStrField(showData, ["poster_path"])
                if sp <> "" then ids.poster = "https://image.tmdb.org/t/p/w342" + sp
                sb = getStrField(showData, ["backdrop_path"])
                if sb <> "" then ids.backdrop = "https://image.tmdb.org/t/p/w780" + sb
                if type(showData.external_ids) = "roAssociativeArray" then
                    im = getStrField(showData.external_ids, ["imdb_id"])
                    if im <> "" then ids.imdbId = im
                    tvd = getStrField(showData.external_ids, ["tvdb_id"])
                    if tvd <> "" then ids.tvdbId = tvd
                end if
                if type(showData.seasons) = "roArray" then
                    for each sObj in showData.seasons
                        if type(sObj) = "roAssociativeArray" and sObj.season_number <> invalid then
                            sn = Int(Val(sObj.season_number.ToStr()))
                            epCnt = 0
                            if sObj.episode_count <> invalid then epCnt = Int(Val(sObj.episode_count.ToStr()))
                            if sn > 0 and (epCnt > 0 or showData.seasons.Count() <= 2) then
                                sLbl = "Temporada " + sn.ToStr().Trim()
                                ids.seasons.Push({ num: sn, label: sLbl, epCount: epCnt })
                            end if
                        end if
                    end for
                end if
            end if
        end if
    end if

    ' 4. ARM cross-ID lookup (exact APK fallback for animes/doramas missing IMDb/TVDB on TMDB)
    if ids.imdbId = "" and ids.tmdbId <> "" then
        armResp = httpGetSigned("https://arm.haglund.dev/api/v2/ids?source=themoviedb&id=" + ids.tmdbId, "", 5500)
        if armResp.code >= 200 and armResp.code < 300 and armResp.body <> "" then
            armData = ParseJson(armResp.body)
            if type(armData) = "roAssociativeArray" then
                aim = getStrField(armData, ["imdb"])
                if aim <> "" then ids.imdbId = aim
                atv = getStrField(armData, ["thetvdb"])
                if atv <> "" and ids.tvdbId = "" then ids.tvdbId = atv
            end if
        end if
    end if

    return ids
end function

function fetchSeriesMetaVideosMap(acctBase as String, token as String, ids as Object, seriesId as String) as Object
    out = { bySeason: {}, seasonsOrder: [], serverVideoIds: {} }

    metaUrls = []
    if ids.imdbId <> "" then
        metaUrls.Push(acctBase + "/meta/series/" + ids.imdbId + ".json")
    end if
    if ids.tmdbId <> "" then
        metaUrls.Push(acctBase + "/meta/series/tmdb:" + ids.tmdbId + ".json")
    end if
    if seriesId <> "" and seriesId <> ids.imdbId and seriesId <> ("tmdb:" + ids.tmdbId) then
        metaUrls.Push(acctBase + "/meta/series/" + seriesId + ".json")
    end if
    if ids.imdbId <> "" then
        metaUrls.Push("https://v3-cinemeta.strem.io/meta/series/" + ids.imdbId + ".json")
    end if

    vidsArr = invalid
    for each mUrl in metaUrls
        mResp = httpGetSigned(mUrl, token, 7500)
        if mResp.code >= 200 and mResp.code < 300 and mResp.body <> "" then
            parsed = ParseJson(mResp.body)
            if type(parsed) = "roAssociativeArray" and type(parsed.meta) = "roAssociativeArray" and type(parsed.meta.videos) = "roArray" and parsed.meta.videos.Count() > 0 then
                vidsArr = parsed.meta.videos
                if ids.showName = "" then ids.showName = stripNonLatin1(getStrField(parsed.meta, ["name"]))
                exit for
            end if
        end if
    end for

    if vidsArr = invalid then return out

    seenS = {}
    for each v in vidsArr
        if type(v) = "roAssociativeArray" and v.season <> invalid then
            sNum = Int(Val(v.season.ToStr()))
            eNum = 1
            if v.episode <> invalid then eNum = Int(Val(v.episode.ToStr()))
            if sNum > 0 and eNum > 0 then
                sKey = sNum.ToStr().Trim()
                if not out.bySeason.DoesExist(sKey) then
                    out.bySeason[sKey] = []
                end if
                if not seenS.DoesExist(sKey) then
                    seenS[sKey] = true
                    out.seasonsOrder.Push(sNum)
                end if
                vidId = getStrField(v, ["id"])
                seKey = sKey + ":" + eNum.ToStr().Trim()
                if vidId <> "" then out.serverVideoIds[seKey] = vidId
                out.bySeason[sKey].Push({
                    seasonNum: sNum,
                    episodeNum: eNum,
                    serverVideoId: vidId,
                    name: stripNonLatin1(getStrField(v, ["name", "title"])),
                    overview: stripNonLatin1(getStrField(v, ["overview", "description"])),
                    thumbnail: getStrField(v, ["thumbnail"]),
                    released: getStrField(v, ["released"])
                })
            end if
        end if
    end for

    ' Sort seasonsOrder ascending
    nS = out.seasonsOrder.Count()
    if nS > 1 then
        for i = 0 to nS - 2
            for j = 0 to nS - 2 - i
                if out.seasonsOrder[j] > out.seasonsOrder[j + 1] then
                    tmpS = out.seasonsOrder[j]
                    out.seasonsOrder[j] = out.seasonsOrder[j + 1]
                    out.seasonsOrder[j + 1] = tmpS
                end if
            end for
        end for
    end if
    return out
end function

function buildSeasonEpisodesList(acctBase as String, ids as Object, seasonNum as Integer, metaMap as Object) as Object
    episodes = []
    sKey = seasonNum.ToStr().Trim()
    streamBaseId = ids.imdbId
    if streamBaseId = "" and ids.tmdbId <> "" then streamBaseId = "tmdb:" + ids.tmdbId
    if streamBaseId = "" then streamBaseId = "tmdb:0"

    ' Map meta videos for this season by episode number (for exact serverVideoId + fallback text)
    metaByEp = {}
    if type(metaMap) = "roAssociativeArray" and type(metaMap.bySeason) = "roAssociativeArray" and metaMap.bySeason.DoesExist(sKey) then
        for each mv in metaMap.bySeason[sKey]
            metaByEp[mv.episodeNum.ToStr().Trim()] = mv
        end for
    end if

    ' 1. Prefer TMDB pt-BR season episodes for Portuguese titles, synopses & HD episode stills!
    if ids.tmdbId <> "" then
        sResp = tmdbGet("/tv/" + ids.tmdbId + "/season/" + sKey + "?language=pt-BR")
        if sResp.code >= 200 and sResp.code < 300 and sResp.body <> "" then
            sData = ParseJson(sResp.body)
            if type(sData) = "roAssociativeArray" and type(sData.episodes) = "roArray" and sData.episodes.Count() > 0 then
                seasPoster = getStrField(sData, ["poster_path"])
                epPosterUrl = ids.poster
                if seasPoster <> "" then epPosterUrl = "https://image.tmdb.org/t/p/w342" + seasPoster

                for each ep in sData.episodes
                    if type(ep) = "roAssociativeArray" then
                        eNum = 1
                        if ep.episode_number <> invalid then eNum = Int(Val(ep.episode_number.ToStr()))
                        if eNum <= 0 then eNum = 1
                        eKey = eNum.ToStr().Trim()
                        mMatch = invalid
                        if metaByEp.DoesExist(eKey) then mMatch = metaByEp[eKey]

                        epName = stripNonLatin1(getStrField(ep, ["name"]))
                        if epName = "" and mMatch <> invalid then epName = mMatch.name
                        if epName = "" then epName = "Episódio " + eKey

                        epDesc = stripNonLatin1(getStrField(ep, ["overview"]))
                        if epDesc = "" and mMatch <> invalid then epDesc = mMatch.overview
                        if epDesc = "" then epDesc = ids.overview

                        epStill = getStrField(ep, ["still_path"])
                        epBgUrl = ids.backdrop
                        if epStill <> "" then
                            epBgUrl = "https://image.tmdb.org/t/p/w780" + epStill
                        else if mMatch <> invalid and mMatch.thumbnail <> "" then
                            epBgUrl = mMatch.thumbnail
                        end if

                        airStr = getStrField(ep, ["air_date"])
                        rtStr = ""
                        if ep.runtime <> invalid then
                            rtMin = Int(Val(ep.runtime.ToStr()))
                            if rtMin > 0 then rtStr = rtMin.ToStr().Trim() + " min"
                        end if

                        canonEpId = streamBaseId + ":" + sKey + ":" + eKey
                        srvVidId = ""
                        if mMatch <> invalid and mMatch.serverVideoId <> "" then srvVidId = mMatch.serverVideoId
                        targetStreamEpId = canonEpId
                        if srvVidId <> "" and (Left(srvVidId, 2) = "tt" or Left(srvVidId, 5) = "tmdb:") then
                            targetStreamEpId = srvVidId
                        end if

                        ePad = eKey
                        if Len(ePad) = 1 then ePad = "0" + ePad
                        epTitle = "E" + ePad + " · " + epName
                        fullEpLabel = "T" + sKey + "E" + ePad + " · " + epName
                        metaLine = "Temporada " + sKey + " · Episódio " + eKey
                        if rtStr <> "" then metaLine = metaLine + " · " + rtStr
                        if airStr <> "" then metaLine = metaLine + " · " + airStr

                        episodes.Push({
                            id: canonEpId,
                            serverVideoId: srvVidId,
                            tmdbId: ids.tmdbId,
                            imdbId: ids.imdbId,
                            tvdbId: ids.tvdbId,
                            seriesTitle: ids.showName,
                            seasonNum: seasonNum,
                            episodeNum: eNum,
                            listTitle: epTitle,
                            title: fullEpLabel,
                            metaLine: metaLine,
                            subtitle: ids.showName + " · " + fullEpLabel,
                            poster: epPosterUrl,
                            backdrop: epBgUrl,
                            description: epDesc,
                            streamUrl: acctBase + "/bestcine-vod/stream/series/" + targetStreamEpId + ".json",
                            mediaType: "series",
                            isLive: false,
                            needsResolve: true
                        })
                    end if
                end for
            end if
        end if
    end if

    ' 2. Fallback to Meta/Cinemeta episodes if TMDB season returned empty
    if episodes.Count() = 0 and type(metaMap) = "roAssociativeArray" and type(metaMap.bySeason) = "roAssociativeArray" and metaMap.bySeason.DoesExist(sKey) then
        for each mv2 in metaMap.bySeason[sKey]
            eKey = mv2.episodeNum.ToStr().Trim()
            ePad = eKey
            if Len(ePad) = 1 then ePad = "0" + ePad
            epName = mv2.name
            if epName = "" then epName = "Episódio " + eKey
            epDesc = mv2.overview
            if epDesc = "" then epDesc = ids.overview
            epBg = mv2.thumbnail
            if epBg = "" then epBg = ids.backdrop
            canonEpId = streamBaseId + ":" + sKey + ":" + eKey
            targetStreamEpId = canonEpId
            if mv2.serverVideoId <> "" then targetStreamEpId = mv2.serverVideoId

            episodes.Push({
                id: canonEpId,
                serverVideoId: mv2.serverVideoId,
                tmdbId: ids.tmdbId,
                imdbId: ids.imdbId,
                tvdbId: ids.tvdbId,
                seriesTitle: ids.showName,
                seasonNum: seasonNum,
                episodeNum: mv2.episodeNum,
                listTitle: "E" + ePad + " · " + epName,
                title: "T" + sKey + "E" + ePad + " · " + epName,
                metaLine: "Temporada " + sKey + " · Episódio " + eKey,
                subtitle: ids.showName + " · T" + sKey + "E" + ePad,
                poster: ids.poster,
                backdrop: epBg,
                description: epDesc,
                streamUrl: acctBase + "/bestcine-vod/stream/series/" + targetStreamEpId + ".json",
                mediaType: "series",
                isLive: false,
                needsResolve: true
            })
        end for
    end if

    return episodes
end function

function doLoadEpisodes(base as String, token as String, seriesId as String, tmdbId as String, imdbIdHint = "" as String, titleHint = "" as String) as Object
    acctBase = base
    if token <> "" then acctBase = base + "/" + token

    ids = resolveSeriesIdentities(seriesId, tmdbId, imdbIdHint, titleHint)
    metaMap = fetchSeriesMetaVideosMap(acctBase, token, ids, seriesId)

    ' Merge season lists from TMDB + Meta/Cinemeta so NO season is ever missed
    if ids.seasons.Count() = 0 and metaMap.seasonsOrder.Count() > 0 then
        for each sN in metaMap.seasonsOrder
            epC = 0
            sk = sN.ToStr().Trim()
            if metaMap.bySeason.DoesExist(sk) then epC = metaMap.bySeason[sk].Count()
            ids.seasons.Push({ num: sN, label: "Temporada " + sk, epCount: epC })
        end for
    end if
    if ids.seasons.Count() = 0 then
        ids.seasons.Push({ num: 1, label: "Temporada 1", epCount: 1 })
    end if

    firstSeasonNum = ids.seasons[0].num
    episodes = buildSeasonEpisodesList(acctBase, ids, firstSeasonNum, metaMap)

    if episodes.Count() = 0 then
        fbBase = ids.imdbId
        if fbBase = "" and ids.tmdbId <> "" then fbBase = "tmdb:" + ids.tmdbId
        if fbBase = "" then fbBase = seriesId
        epId = fbBase + ":" + firstSeasonNum.ToStr().Trim() + ":1"
        episodes.Push({
            id: epId,
            serverVideoId: "",
            tmdbId: ids.tmdbId,
            imdbId: ids.imdbId,
            tvdbId: ids.tvdbId,
            seriesTitle: ids.showName,
            seasonNum: firstSeasonNum,
            episodeNum: 1,
            listTitle: "E01 · Episódio 1",
            title: "T" + firstSeasonNum.ToStr().Trim() + "E01 · Episódio 1",
            metaLine: "Temporada " + firstSeasonNum.ToStr().Trim() + " · Episódio 1",
            subtitle: ids.showName,
            poster: ids.poster,
            backdrop: ids.backdrop,
            description: ids.overview,
            streamUrl: acctBase + "/bestcine-vod/stream/series/" + epId + ".json",
            mediaType: "series",
            isLive: false,
            needsResolve: true
        })
    end if

    return {
        ok: true,
        tmdbId: ids.tmdbId,
        imdbId: ids.imdbId,
        tvdbId: ids.tvdbId,
        showName: ids.showName,
        seasons: ids.seasons,
        seasonNum: firstSeasonNum,
        episodes: episodes
    }
end function

function doLoadSeasonEpisodes(base as String, token as String, seriesId as String, tmdbId as String, imdbIdHint as String, seasonNum as Integer, titleHint = "" as String) as Object
    acctBase = base
    if token <> "" then acctBase = base + "/" + token
    reqSeason = seasonNum
    if reqSeason <= 0 then reqSeason = 1

    ids = resolveSeriesIdentities(seriesId, tmdbId, imdbIdHint, titleHint)
    metaMap = { bySeason: {}, seasonsOrder: [], serverVideoIds: {} }
    episodes = buildSeasonEpisodesList(acctBase, ids, reqSeason, metaMap)

    if episodes.Count() = 0 then
        metaMap = fetchSeriesMetaVideosMap(acctBase, token, ids, seriesId)
        episodes = buildSeasonEpisodesList(acctBase, ids, reqSeason, metaMap)
    end if

    return {
        ok: true,
        seasonNum: reqSeason,
        episodes: episodes
    }
end function

sub pushUniqueCandidateUrl(arr as Object, u as String)
    if u = invalid or u.Trim() = "" then return
    cleanU = u.Trim()
    for each ex in arr
        if ex = cleanU then return
    end for
    arr.Push(cleanU)
end sub

function resolveClientResolveUrl(crVal as Dynamic, reqHdrs as Object, baseUrl as String, token as String) as String
    crUrl = ""
    if type(crVal) = "roString" or type(crVal) = "String" then
        crUrl = crVal.Trim()
    else if type(crVal) = "roAssociativeArray" then
        crUrl = getStrField(crVal, ["url", "endpoint", "resolveUrl", "src"])
    end if
    if crUrl = "" then return ""
    if Left(crUrl, 2) = "//" then
        crUrl = "https:" + crUrl
    else if Left(crUrl, 1) = "/" and baseUrl <> "" then
        crUrl = baseUrl + crUrl
    end if
    if Left(LCase(crUrl), 7) <> "http://" and Left(LCase(crUrl), 8) <> "https://" then return ""

    resp = httpGetSigned(crUrl, token, 9000)
    if resp.code >= 200 and resp.code < 300 and resp.body <> "" then
        d = ParseJson(resp.body)
        if type(d) = "roAssociativeArray" then
            u = getStrField(d, ["url", "streamUrl", "src", "hls", "mp4"])
            if u = "" and type(d.stream) = "roAssociativeArray" then
                u = getStrField(d.stream, ["url", "streamUrl", "src"])
            end if
            if u = "" and type(d.streams) = "roArray" and d.streams.Count() > 0 and type(d.streams[0]) = "roAssociativeArray" then
                u = getStrField(d.streams[0], ["url", "streamUrl", "src"])
            end if
            if u <> "" then return u
        end if
    end if
    return ""
end function

function doResolveStream(base as String, token as String, streamEndpoint as String, mediaType as String, tmdbId as String, imdbIdHint = "" as String) as Object
    if streamEndpoint = invalid or streamEndpoint = "" then
        return { ok: false, error: "Link de transmissão vazio." }
    end if

    if Instr(1, LCase(streamEndpoint), ".json") = 0 then
        dFmt = detectStreamFormatEx(streamEndpoint, "", "", mediaType)
        return {
            ok: true,
            streams: [{
                name: "Direto",
                url: streamEndpoint,
                format: dFmt,
                probeFormats: buildStreamProbeFormats(streamEndpoint, "", "", dFmt, mediaType),
                fileHint: "",
                headers: [],
                rokuScore: 0
            }]
        }
    end if

    acctBase = base
    if token <> "" then acctBase = base + "/" + token

    if mediaType = "tv" or Instr(1, streamEndpoint, "/bestcine-tv/") > 0 then
        respTv = httpGetSigned(streamEndpoint, token)
        tvStats = { totalRaw: 0, p2pCount: 0 }
        tvOut = parseStreamsList(respTv.body, "tv", base, token, tvStats)
        if tvOut.Count() > 0 then
            return { ok: true, streams: tvOut }
        end if
        return { ok: false, error: "Nenhuma fonte reproduzível encontrada (HTTP " + respTv.code.ToStr().Trim() + ")." }
    end if

    effType = normalizeCatalogType(mediaType)
    tmdbKind = "movie"
    if effType = "series" then tmdbKind = "tv"

    ' Extract the stream item ID segment from .../stream/<type>/<rawItemId>.json
    rawItemId = ""
    sMarker = "/stream/" + effType + "/"
    mPos = Instr(1, streamEndpoint, sMarker)
    if mPos > 0 then
        tailSeg = Mid(streamEndpoint, mPos + Len(sMarker))
        dotIdx = Instr(1, tailSeg, ".json")
        if dotIdx > 1 then
            rawItemId = Left(tailSeg, dotIdx - 1)
        end if
    end if
    rawItemIdDec = rawItemId.Replace("%3A", ":").Replace("%3a", ":")

    baseIdPart = rawItemIdDec
    epSuffix = ""
    tid = ""
    if tmdbId <> invalid then tid = tmdbId.Trim()
    imdbId = ""
    if imdbIdHint <> invalid then imdbId = imdbIdHint.Trim()
    tvdbId = ""

    if Left(rawItemIdDec, 5) = "tmdb:" then
        pArr = rawItemIdDec.Split(":")
        if pArr.Count() >= 2 then
            if tid = "" then tid = pArr[1].Trim()
            baseIdPart = "tmdb:" + pArr[1].Trim()
            if pArr.Count() >= 4 then
                epSuffix = ":" + Int(Val(pArr[2])).ToStr().Trim() + ":" + Int(Val(pArr[3])).ToStr().Trim()
            end if
        end if
    else if Left(rawItemIdDec, 2) = "tt" then
        pArr2 = rawItemIdDec.Split(":")
        if pArr2.Count() >= 1 then
            imdbId = pArr2[0].Trim()
            baseIdPart = imdbId
            if pArr2.Count() >= 3 then
                epSuffix = ":" + Int(Val(pArr2[1])).ToStr().Trim() + ":" + Int(Val(pArr2[2])).ToStr().Trim()
            end if
        end if
    else if Instr(1, rawItemIdDec, ":") > 0 then
        pArr3 = rawItemIdDec.Split(":")
        if pArr3.Count() >= 3 then
            baseIdPart = pArr3[0].Trim()
            epSuffix = ":" + Int(Val(pArr3[pArr3.Count() - 2])).ToStr().Trim() + ":" + Int(Val(pArr3[pArr3.Count() - 1])).ToStr().Trim()
        end if
    end if

    ' Resolve complementary IDs (IMDb / TMDB / TVDB / ARM)
    if tid = "" and imdbId <> "" then
        fResp = tmdbGet("/find/" + imdbId + "?language=pt-BR&external_source=imdb_id")
        if fResp.code >= 200 and fResp.code < 300 and fResp.body <> "" then
            fData = ParseJson(fResp.body)
            if type(fData) = "roAssociativeArray" then
                arrKey = "movie_results"
                if effType = "series" then arrKey = "tv_results"
                if type(fData[arrKey]) = "roArray" and fData[arrKey].Count() > 0 then
                    tid = getStrField(fData[arrKey][0], ["id"])
                end if
            end if
        end if
    end if

    if tid <> "" and (imdbId = "" or effType = "series") then
        extResp = tmdbGet("/" + tmdbKind + "/" + tid + "/external_ids")
        if extResp.code >= 200 and extResp.code < 300 and extResp.body <> "" then
            extData = ParseJson(extResp.body)
            if type(extData) = "roAssociativeArray" then
                im2 = getStrField(extData, ["imdb_id"])
                if im2 <> "" and imdbId = "" then imdbId = im2
                tv2 = getStrField(extData, ["tvdb_id"])
                if tv2 <> "" then tvdbId = tv2
            end if
        end if
    end if

    if imdbId = "" and tid <> "" and effType = "series" then
        armR = httpGetSigned("https://arm.haglund.dev/api/v2/ids?source=themoviedb&id=" + tid, "", 5000)
        if armR.code >= 200 and armR.code < 300 and armR.body <> "" then
            armD = ParseJson(armR.body)
            if type(armD) = "roAssociativeArray" then
                aim = getStrField(armD, ["imdb"])
                if aim <> "" then imdbId = aim
                atv = getStrField(armD, ["thetvdb"])
                if atv <> "" and tvdbId = "" then tvdbId = atv
            end if
        end if
    end if

    ' Build ordered ID variants following exact APK cat_id_stream (literal ":" first, then "%3A")
    idVariants = []
    if imdbId <> "" then
        idVariants.Push(imdbId + epSuffix)
    end if
    if tid <> "" then
        idVariants.Push("tmdb:" + tid + epSuffix)
    end if
    if tvdbId <> "" and effType = "series" then
        idVariants.Push("tvdb:" + tvdbId + epSuffix)
    end if
    if rawItemIdDec <> "" then
        idVariants.Push(rawItemIdDec)
    end if

    ' Candidate URLs:
    ' 1. Primary APK signed route /bc_<tok>/bestcine-vod/stream/<type>/<id>.json (literal ":")
    ' 2. Generic /bc_<tok>/stream/<type>/<id>.json
    ' 3. Percent-encoded %3A variants on both routes
    candUrls = []
    pushUniqueCandidateUrl(candUrls, streamEndpoint)
    for each vId in idVariants
        pushUniqueCandidateUrl(candUrls, acctBase + "/bestcine-vod/stream/" + effType + "/" + vId + ".json")
    end for
    for each vId2 in idVariants
        pushUniqueCandidateUrl(candUrls, acctBase + "/stream/" + effType + "/" + vId2 + ".json")
    end for
    if epSuffix <> "" or Instr(1, rawItemIdDec, ":") > 0 then
        for each vId3 in idVariants
            encId = vId3.Replace(":", "%3A")
            if encId <> vId3 then
                pushUniqueCandidateUrl(candUrls, acctBase + "/bestcine-vod/stream/" + effType + "/" + encId + ".json")
                pushUniqueCandidateUrl(candUrls, acctBase + "/stream/" + effType + "/" + encId + ".json")
            end if
        end for
    end if

    lastCode = 0
    maxRawTotal = 0
    maxP2pTotal = 0
    streamsOut = []
    for each cUrl in candUrls
        resp = httpGetSigned(cUrl, token, 11000)
        if resp.code > 0 then lastCode = resp.code
        if resp.code >= 200 and resp.code < 300 and resp.body <> "" then
            stStats = { totalRaw: 0, p2pCount: 0 }
            streamsOut = parseStreamsList(resp.body, effType, base, token, stStats)
            if stStats.totalRaw > maxRawTotal then maxRawTotal = stStats.totalRaw
            if stStats.p2pCount > maxP2pTotal then maxP2pTotal = stStats.p2pCount
            if streamsOut.Count() > 0 then exit for
        end if
    end for

    if streamsOut.Count() > 0 then
        sortStreamsForRoku(streamsOut, BestCine_GetSourceFilter())
        return { ok: true, streams: streamsOut }
    end if

    diagId = baseIdPart + epSuffix
    if imdbId <> "" and Left(diagId, 2) <> "tt" then diagId = imdbId + epSuffix
    if tid <> "" and Instr(1, diagId, "tmdb:") = 0 then diagId = diagId + " / tmdb:" + tid + epSuffix

    if maxP2pTotal > 0 and maxP2pTotal >= maxRawTotal then
        return { ok: false, error: BestCine_MaskTokens("Apenas " + maxP2pTotal.ToStr().Trim() + " fontes P2P/Torrent (incompatível com Roku · HTTP " + lastCode.ToStr().Trim() + " · " + diagId + ").") }
    else if maxRawTotal > 0 then
        return { ok: false, error: BestCine_MaskTokens("Servidor retornou " + maxRawTotal.ToStr().Trim() + " fontes sem URL HTTP direta (HTTP " + lastCode.ToStr().Trim() + " · " + diagId + ").") }
    end if
    return { ok: false, error: BestCine_MaskTokens("Sem fontes cadastradas no servidor (HTTP " + lastCode.ToStr().Trim() + " · " + diagId + ").") }
end function

function parseStreamsList(body as String, mediaType = "movie" as String, baseUrl = "" as String, token = "" as String, statsOut = invalid as Dynamic) as Object
    out = []
    if body = invalid or body = "" then return out
    data = ParseJson(body)
    if type(data) <> "roAssociativeArray" then return out

    rawList = []
    if type(data.streams) = "roArray" then
        rawList = data.streams
    else if type(data.sources) = "roArray" then
        rawList = data.sources
    else if data.url <> invalid or data.streamUrl <> invalid then
        rawList.Push(data)
    end if

    if type(statsOut) = "roAssociativeArray" then
        statsOut.totalRaw = rawList.Count()
        statsOut.p2pCount = 0
    end if

    cleanBase = baseUrl
    if cleanBase = invalid then cleanBase = ""
    cleanBase = cleanBase.Trim()
    while Right(cleanBase, 1) = "/"
        cleanBase = Left(cleanBase, Len(cleanBase) - 1)
    end while

    crAttempts = 0
    for each st in rawList
        if type(st) = "roAssociativeArray" then
            u = getStrField(st, ["url", "streamUrl", "externalUrl", "src"])
            if u = "" and type(st.stream) = "roAssociativeArray" then
                u = getStrField(st.stream, ["url", "streamUrl", "src"])
            end if

            hdrs = []
            hasUA = false
            fileHint = ""
            if type(st.behaviorHints) = "roAssociativeArray" then
                fileHint = getStrField(st.behaviorHints, ["filename"])
                if type(st.behaviorHints.proxyHeaders) = "roAssociativeArray" and type(st.behaviorHints.proxyHeaders.request) = "roAssociativeArray" then
                    reqHdrs = st.behaviorHints.proxyHeaders.request
                    for each hk in reqHdrs
                        hv = reqHdrs[hk]
                        if type(hv) = "roString" or type(hv) = "String" then
                            hdrs.Push(hk + ": " + hv)
                            if LCase(hk) = "user-agent" then hasUA = true
                        end if
                    end for
                end if
                ' Resolve APK clientResolve indirect stream links (up to 3 per response to stay fast)
                if u = "" and st.behaviorHints.clientResolve <> invalid and crAttempts < 3 then
                    crAttempts = crAttempts + 1
                    u = resolveClientResolveUrl(st.behaviorHints.clientResolve, hdrs, cleanBase, token)
                end if
            end if
            if u = "" and st.clientResolve <> invalid and crAttempts < 3 then
                crAttempts = crAttempts + 1
                u = resolveClientResolveUrl(st.clientResolve, hdrs, cleanBase, token)
            end if

            if Left(u, 2) = "//" then
                u = "https:" + u
            else if Left(u, 1) = "/" and cleanBase <> "" then
                u = cleanBase + u
            end if

            if u <> "" and (Left(LCase(u), 7) = "http://" or Left(LCase(u), 8) = "https://") then
                rawTitle = getStrField(st, ["title", "description"])
                rawName = getStrField(st, ["name"])
                sName = rawTitle
                if sName = "" then
                    sName = rawName
                else if rawName <> "" and Instr(1, LCase(sName), LCase(rawName)) = 0 then
                    sName = rawName + " · " + sName
                end if
                if sName = "" then sName = "Fonte " + (out.Count() + 1).ToStr().Trim()
                sName = stripNonLatin1(sName.Replace(Chr(10), " · ").Replace(Chr(13), ""))
                if sName = "" then sName = "Fonte " + (out.Count() + 1).ToStr().Trim()

                if not hasUA and mediaType <> "tv" then
                    hdrs.Push("User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0 Safari/537.36")
                end if

                fmt = detectStreamFormatEx(u, sName, fileHint, mediaType)
                probeList = buildStreamProbeFormats(u, sName, fileHint, fmt, mediaType)
                out.Push({
                    name: sName,
                    url: u,
                    format: fmt,
                    probeFormats: probeList,
                    fileHint: fileHint,
                    headers: hdrs,
                    rokuScore: 0
                })
            else
                if type(statsOut) = "roAssociativeArray" and getStrField(st, ["infoHash"]) <> "" then
                    statsOut.p2pCount = statsOut.p2pCount + 1
                end if
            end if
        end if
    end for
    return out
end function

function buildStreamProbeFormats(u as String, hintName as String, fileName as String, primaryFmt as String, mediaType as String) as Object
    out = [primaryFmt]
    if mediaType = "tv" then
        if primaryFmt <> "hls" then out.Push("hls")
        if primaryFmt <> "mp4" then out.Push("mp4")
        return out
    end if

    uLow = LCase(u)
    fLow = LCase(fileName)
    ' For VOD streams, allow probing alternative container formats if Roku rejects the first guess at 0s
    cands = ["hls", "mp4", "mkv"]
    if Instr(1, uLow, ".mpd") > 0 or Instr(1, fLow, ".mpd") > 0 then
        cands = ["dash", "hls", "mp4"]
    else if Instr(1, uLow, ".m3u8") > 0 or Instr(1, uLow, "m3u8") > 0 then
        cands = ["hls", "mp4"]
    else if primaryFmt = "mp4" then
        cands = ["mp4", "hls", "mkv"]
    else if primaryFmt = "mkv" then
        cands = ["mkv", "mp4", "hls"]
    end if
    for each c in cands
        dupF = false
        for each ex in out
            if ex = c then dupF = true
        end for
        if not dupF then out.Push(c)
    end for
    return out
end function

function detectStreamFormat(u as String) as String
    return detectStreamFormatEx(u, "", "", "tv")
end function

function detectStreamFormatEx(u as String, hintName as String, fileName as String, mediaType as String) as String
    uLow = LCase(u)
    fLow = LCase(fileName)
    hLow = LCase(hintName)
    if Instr(1, uLow, ".mpd") > 0 or Instr(1, fLow, ".mpd") > 0 then return "dash"
    if Instr(1, uLow, ".m3u8") > 0 or Instr(1, uLow, "/hls") > 0 or Instr(1, uLow, "m3u8") > 0 or Instr(1, fLow, ".m3u8") > 0 then return "hls"
    if Instr(1, uLow, ".mp4") > 0 or Instr(1, fLow, ".mp4") > 0 then return "mp4"
    if Instr(1, uLow, ".mkv") > 0 or Instr(1, fLow, ".mkv") > 0 then return "mkv"
    if mediaType <> "tv" then
        if Instr(1, hLow, ".mkv") > 0 or Instr(1, hLow, "mkv") > 0 then return "mkv"
        if Instr(1, hLow, ".mp4") > 0 or Instr(1, hLow, "mp4") > 0 then return "mp4"
        if Instr(1, hLow, "hls") > 0 or Instr(1, hLow, "m3u8") > 0 then return "hls"
        ' Extensionless VOD proxy/debrid links are usually MP4 or HLS; start with mp4 and auto-probe hls/mkv on 0s failure
        return "mp4"
    end if
    return "hls"
end function

function scoreStreamForRoku(st as Object, filterMode as String) as Integer
    sc = 0
    txt = LCase(st.name + " " + st.fileHint + " " + st.url)
    fmt = LCase(st.format)

    if fmt = "hls" then
        sc = sc + 45
    else if fmt = "mp4" then
        sc = sc + 38
    else if fmt = "dash" then
        sc = sc + 20
    else if fmt = "mkv" then
        sc = sc - 25
    end if

    if Instr(1, txt, "remux") > 0 then sc = sc - 60
    if Instr(1, txt, "truehd") > 0 or Instr(1, txt, "dts-hd") > 0 or Instr(1, txt, "dts ") > 0 or Instr(1, txt, ".dts.") > 0 then sc = sc - 45
    if Instr(1, txt, "bluray") > 0 or Instr(1, txt, "blu-ray") > 0 or Instr(1, txt, "bdrip") > 0 then sc = sc - 15
    if Instr(1, txt, "web-dl") > 0 or Instr(1, txt, "webdl") > 0 or Instr(1, txt, "webrip") > 0 then sc = sc + 20
    if Instr(1, txt, "x264") > 0 or Instr(1, txt, "h264") > 0 or Instr(1, txt, "h.264") > 0 or Instr(1, txt, "avc") > 0 or Instr(1, txt, "aac") > 0 then sc = sc + 15

    is4k = (Instr(1, txt, "2160p") > 0 or Instr(1, txt, " 4k") > 0 or Instr(1, txt, ".4k") > 0 or Instr(1, txt, "[4k") > 0 or Instr(1, txt, "uhd") > 0)
    is1080 = (Instr(1, txt, "1080p") > 0 or Instr(1, txt, "fhd") > 0)
    is720 = (Instr(1, txt, "720p") > 0)
    isDv = (Instr(1, txt, "dolby vision") > 0 or Instr(1, txt, "dovi") > 0 or Instr(1, txt, ".dv.") > 0 or Instr(1, txt, " dv ") > 0)

    isDub = (Instr(1, txt, "dublad") > 0 or Instr(1, txt, "dub ") > 0 or Instr(1, txt, " dub") > 0 or Instr(1, txt, "dual") > 0 or Instr(1, txt, "pt-br") > 0 or Instr(1, txt, "ptbr") > 0 or Instr(1, txt, "portug") > 0 or Instr(1, txt, "nacional") > 0 or Instr(1, txt, "[br]") > 0)
    isLeg = (Instr(1, txt, "legendad") > 0 or Instr(1, txt, " leg ") > 0 or Instr(1, txt, "leg.") > 0 or Instr(1, txt, "subbed") > 0 or Instr(1, txt, "original") > 0)

    if is1080 then sc = sc + 18
    if is720 then sc = sc + 10
    if isDv and filterMode <> "4k" then sc = sc - 20

    if filterMode = "dublado" then
        if isDub then sc = sc + 90
        if isLeg and not isDub then sc = sc - 30
    else if filterMode = "legendado" then
        if isLeg then sc = sc + 90
        if isDub and not isLeg and Instr(1, txt, "dual") = 0 then sc = sc - 30
    else if filterMode = "1080p" then
        if is1080 then sc = sc + 70
        if is720 then sc = sc + 25
        if is4k then sc = sc - 50
    else if filterMode = "4k" then
        if is4k then sc = sc + 85
        if Instr(1, txt, "hdr") > 0 or isDv then sc = sc + 20
    else
        if isDub then sc = sc + 22
        if is4k then sc = sc - 5
    end if

    return sc
end function

sub sortStreamsForRoku(arr as Object, filterMode as String)
    n = arr.Count()
    if n <= 1 then return
    for i = 0 to n - 1
        arr[i].rokuScore = scoreStreamForRoku(arr[i], filterMode)
    end for
    for i = 0 to n - 2
        for j = 0 to n - 2 - i
            if arr[j].rokuScore < arr[j + 1].rokuScore then
                tmp = arr[j]
                arr[j] = arr[j + 1]
                arr[j + 1] = tmp
            end if
        end for
    end for
end sub

function getStrField(obj as Object, keys as Object) as String
    if type(obj) <> "roAssociativeArray" then return ""
    for each k in keys
        if obj.DoesExist(k) and obj[k] <> invalid then
            t = type(obj[k])
            if t = "roString" or t = "String" then
                v = obj[k].Trim()
                if v <> "" then return v
            else if t = "roInt" or t = "Integer" or t = "roLongInteger" then
                return obj[k].ToStr().Trim()
            end if
        end if
    end for
    return ""
end function

function parseM3uPlaylist(raw as String) as Object
    items = []
    lines = raw.Split(Chr(10))
    curTitle = ""
    curGroup = "Lista M3U"
    curLogo = "pkg:/images/fallback_channel.png"

    for each line in lines
        l = line.Trim()
        if Left(l, 7) = "#EXTINF" then
            curTitle = ""
            curGroup = "Lista M3U"
            curLogo = "pkg:/images/fallback_channel.png"
            commaPos = Instr(1, l, ",")
            if commaPos > 0 then curTitle = Mid(l, commaPos + 1).Trim()
            grpPos = Instr(1, l, "group-title=")
            if grpPos > 0 then
                subG = Mid(l, grpPos + 13)
                qEnd = Instr(1, subG, Chr(34))
                if qEnd > 1 then curGroup = Left(subG, qEnd - 1)
            end if
            logoPos = Instr(1, l, "tvg-logo=")
            if logoPos > 0 then
                subL = Mid(l, logoPos + 10)
                qEnd2 = Instr(1, subL, Chr(34))
                if qEnd2 > 1 then curLogo = Left(subL, qEnd2 - 1)
            end if
        else if l <> "" and Left(l, 1) <> "#" then
            if curTitle = "" then curTitle = "Canal " + (items.Count() + 1).ToStr().Trim()
            items.Push({
                id: "m3u_" + (items.Count() + 1).ToStr().Trim(),
                tmdbId: "",
                title: curTitle,
                category: curGroup,
                subtitle: curGroup,
                mediaType: "tv",
                poster: curLogo,
                backdrop: "pkg:/images/login_fundo.jpg",
                streamUrl: l,
                streamFormat: detectStreamFormat(l),
                description: curGroup,
                isLive: true,
                needsResolve: false
            })
            curTitle = ""
        end if
    end for
    return items
end function


' ============================================================================
' v1.1.27 ENHANCEMENTS: SANITIZER, EXTRA TV ADD-ONS, DETAILS, INTRODB & SUBS
' ============================================================================
function stripNonLatin1(raw as String) as String
    if raw = invalid or raw = "" then return ""
    out = ""
    prevSpace = false
    n = Len(raw)
    for i = 1 to n
        ch = Mid(raw, i, 1)
        code = Asc(ch)
        if (code >= 32 and code <= 126) or (code >= 160 and code <= 255) then
            if ch = " " then
                if not prevSpace then
                    out = out + " "
                    prevSpace = true
                end if
            else
                out = out + ch
                prevSpace = false
            end if
        else if code = 8212 or code = 8211 then
            out = out + "-"
            prevSpace = false
        else if code = 183 or code = 8226 then
            out = out + "·"
            prevSpace = false
        end if
    end for
    return out.Trim()
end function

function urlEscapeStr(rawStr as String) as String
    if rawStr = invalid or rawStr = "" then return ""
    ut = CreateObject("roUrlTransfer")
    return ut.Escape(rawStr)
end function

function fetchExtraTvAddonChannels(providerName as String, manifestUrl as String) as Object
    out = []
    if manifestUrl = invalid or manifestUrl.Trim() = "" then return out

    cleanUrl = manifestUrl.Trim()
    if Left(LCase(cleanUrl), 7) <> "http://" and Left(LCase(cleanUrl), 8) <> "https://" then
        cleanUrl = "https://" + cleanUrl
    end if
    while Right(cleanUrl, 1) = "/"
        cleanUrl = Left(cleanUrl, Len(cleanUrl) - 1)
    end while

    addonBase = cleanUrl
    if Len(addonBase) > 14 and Right(LCase(addonBase), 14) = "/manifest.json" then
        addonBase = Left(addonBase, Len(addonBase) - 14)
    else
        cleanUrl = addonBase + "/manifest.json"
    end if
    while Right(addonBase, 1) = "/"
        addonBase = Left(addonBase, Len(addonBase) - 1)
    end while

    manResp = httpGetSigned(cleanUrl, "", 9000)
    if manResp.code < 200 or manResp.code >= 300 or manResp.body = "" then return out
    manData = ParseJson(manResp.body)
    if type(manData) <> "roAssociativeArray" or type(manData.catalogs) <> "roArray" then return out

    pName = stripNonLatin1(providerName)
    if pName = "" then pName = stripNonLatin1(getStrField(manData, ["name"]))
    if pName = "" then pName = "TV Extra"

    tvType = ""
    tvCatId = ""
    for each cat in manData.catalogs
        if type(cat) = "roAssociativeArray" then
            ct = LCase(getStrField(cat, ["type"]))
            cid = getStrField(cat, ["id"])
            if (ct = "tv" or ct = "channel" or ct = "channels") and cid <> "" then
                tvType = ct
                tvCatId = cid
                exit for
            end if
        end if
    end for
    if tvCatId = "" then return out

    catUrl = addonBase + "/catalog/" + tvType + "/" + urlEscapeStr(tvCatId) + ".json"
    catResp = httpGetSigned(catUrl, "", 11000)
    if catResp.code < 200 or catResp.code >= 300 or catResp.body = "" then return out

    metas = extractMetasArray(ParseJson(catResp.body))
    if metas = invalid then return out

    lim = 120
    if metas.Count() < lim then lim = metas.Count()
    for i = 0 to lim - 1
        raw = metas[i]
        if type(raw) = "roAssociativeArray" then
            cid = getStrField(raw, ["id", "channel_id"])
            cname = stripNonLatin1(getStrField(raw, ["name", "title"]))
            if cname <> "" then
                if cid = "" then cid = cname
                logo = getStrField(raw, ["logo", "poster"])
                if logo = "" then logo = "pkg:/images/fallback_channel.png"
                directUrl = getStrField(raw, ["url", "streamUrl"])
                sUrl = directUrl
                needsRes = false
                if sUrl = "" then
                    sUrl = addonBase + "/stream/" + tvType + "/" + urlEscapeStr(cid) + ".json"
                    needsRes = true
                end if
                desc = cleanGenericTvDesc(stripNonLatin1(getStrField(raw, ["description"])), cname, pName)
                out.Push({
                    id: pName + ":" + cid,
                    tmdbId: "",
                    title: cname,
                    category: pName,
                    subtitle: pName,
                    mediaType: "tv",
                    poster: logo,
                    backdrop: "pkg:/images/login_fundo.jpg",
                    streamUrl: sUrl,
                    streamFormat: detectStreamFormat(sUrl),
                    description: desc,
                    isLive: true,
                    needsResolve: needsRes
                })
            end if
        end if
    end for
    return out
end function

function doLoadDetails(base as String, token as String, mediaType as String, mediaId as String, tmdbId as String, titleHint = "" as String) as Object
    acctBase = base
    if token <> "" then acctBase = base + "/" + token

    mType = normalizeCatalogType(mediaType)
    tmdbKind = "movie"
    if mType = "series" then tmdbKind = "tv"

    tid = tmdbId
    if (tid = invalid or tid = "") and mediaId <> invalid and Left(mediaId, 5) = "tmdb:" then
        parts = Mid(mediaId, 6).Split(":")
        if parts.Count() > 0 then tid = parts[0]
    end if

    imdbKnown = ""
    if mediaId <> invalid and Left(mediaId, 2) = "tt" then
        parts = mediaId.Split(":")
        if parts.Count() > 0 then imdbKnown = parts[0]
    end if

    if tid = "" and imdbKnown <> "" then
        fResp = tmdbGet("/find/" + imdbKnown + "?language=pt-BR&external_source=imdb_id")
        if fResp.code >= 200 and fResp.code < 300 and fResp.body <> "" then
            fData = ParseJson(fResp.body)
            if type(fData) = "roAssociativeArray" then
                arrKey = "movie_results"
                if mType = "series" then arrKey = "tv_results"
                if type(fData[arrKey]) = "roArray" and fData[arrKey].Count() > 0 then
                    tid = getStrField(fData[arrKey][0], ["id"])
                end if
            end if
        end if
    end if

    if tid = "" and titleHint <> invalid and titleHint.Trim() <> "" and Left(LCase(titleHint.Trim()), 2) <> "tt" then
        cleanQ = titleHint.Trim()
        pIdx = Instr(1, cleanQ, "(")
        if pIdx > 2 then cleanQ = Left(cleanQ, pIdx - 1).Trim()
        sResp = tmdbGet("/search/" + tmdbKind + "?language=pt-BR&query=" + urlEscapeStr(cleanQ))
        if sResp.code >= 200 and sResp.code < 300 and sResp.body <> "" then
            sData = ParseJson(sResp.body)
            if type(sData) = "roAssociativeArray" and type(sData.results) = "roArray" and sData.results.Count() > 0 then
                tid = getStrField(sData.results[0], ["id"])
            end if
        end if
    end if

    res = {
        ok: false,
        tmdbId: tid,
        imdbId: imdbKnown,
        title: "",
        poster: "",
        backdrop: "",
        runtimeStr: "",
        genresStr: "",
        ratingStr: "",
        yearStr: "",
        castStr: "",
        directorStr: "",
        overview: "",
        similar: []
    }
    if tid = "" then return res

    dResp = tmdbGet("/" + tmdbKind + "/" + tid + "?language=pt-BR&append_to_response=credits,similar,recommendations,external_ids")
    if dResp.code < 200 or dResp.code >= 300 or dResp.body = "" then return res
    d = ParseJson(dResp.body)
    if type(d) <> "roAssociativeArray" then return res

    res.ok = true
    res.title = stripNonLatin1(getStrField(d, ["title", "name"]))
    pp = getStrField(d, ["poster_path"])
    if pp <> "" then res.poster = "https://image.tmdb.org/t/p/w342" + pp
    bp = getStrField(d, ["backdrop_path"])
    if bp <> "" then res.backdrop = "https://image.tmdb.org/t/p/w780" + bp
    if type(d.external_ids) = "roAssociativeArray" then
        im = getStrField(d.external_ids, ["imdb_id"])
        if im <> "" then res.imdbId = im
    end if

    ov = stripNonLatin1(getStrField(d, ["overview"]))
    if ov <> "" then res.overview = ov

    rel = getStrField(d, ["release_date", "first_air_date"])
    if Len(rel) >= 4 then res.yearStr = Left(rel, 4)

    if d.vote_average <> invalid then
        va = Val(d.vote_average.ToStr())
        if va > 0 then
            res.ratingStr = Left(Str(Int(va * 10 + 0.5) / 10.0).Trim(), 3)
        end if
    end if

    if mType = "movie" then
        if d.runtime <> invalid then
            rt = Int(Val(d.runtime.ToStr()))
            if rt > 0 then
                hrs = Int(rt / 60)
                mins = rt mod 60
                if hrs > 0 then
                    res.runtimeStr = hrs.ToStr().Trim() + "h " + mins.ToStr().Trim() + "min"
                else
                    res.runtimeStr = mins.ToStr().Trim() + " min"
                end if
            end if
        end if
    else
        ns = 0
        if d.number_of_seasons <> invalid then ns = Int(Val(d.number_of_seasons.ToStr()))
        if ns = 1 then
            res.runtimeStr = "1 temporada"
        else if ns > 1 then
            res.runtimeStr = ns.ToStr().Trim() + " temporadas"
        end if
    end if

    gList = []
    if type(d.genres) = "roArray" then
        for each g in d.genres
            if type(g) = "roAssociativeArray" and gList.Count() < 3 then
                gn = stripNonLatin1(getStrField(g, ["name"]))
                if gn <> "" then gList.Push(gn)
            end if
        end for
    end if
    gStr = ""
    for i = 0 to gList.Count() - 1
        if i > 0 then gStr = gStr + " · "
        gStr = gStr + gList[i]
    end for
    res.genresStr = gStr

    if type(d.credits) = "roAssociativeArray" then
        if type(d.credits.cast) = "roArray" then
            castArr = []
            for each act in d.credits.cast
                if type(act) = "roAssociativeArray" and castArr.Count() < 6 then
                    an = stripNonLatin1(getStrField(act, ["name"]))
                    if an <> "" then castArr.Push(an)
                end if
            end for
            cStr = ""
            for i = 0 to castArr.Count() - 1
                if i > 0 then cStr = cStr + ", "
                cStr = cStr + castArr[i]
            end for
            res.castStr = cStr
        end if
        if type(d.credits.crew) = "roArray" then
            for each cr in d.credits.crew
                if type(cr) = "roAssociativeArray" and LCase(getStrField(cr, ["job"])) = "director" then
                    res.directorStr = stripNonLatin1(getStrField(cr, ["name"]))
                    exit for
                end if
            end for
        end if
    end if
    if res.directorStr = "" and type(d.created_by) = "roArray" and d.created_by.Count() > 0 then
        res.directorStr = stripNonLatin1(getStrField(d.created_by[0], ["name"]))
    end if

    simRaw = invalid
    if type(d.recommendations) = "roAssociativeArray" and type(d.recommendations.results) = "roArray" and d.recommendations.results.Count() > 0 then
        simRaw = d.recommendations.results
    else if type(d.similar) = "roAssociativeArray" and type(d.similar.results) = "roArray" then
        simRaw = d.similar.results
    end if
    if simRaw <> invalid then
        limS = 12
        if simRaw.Count() < limS then limS = simRaw.Count()
        for i = 0 to limS - 1
            si = normalizeTmdbItem(simRaw[i], mType, "Similar", acctBase)
            if si <> invalid then res.similar.Push(si)
        end for
    end if

    return res
end function

function doLoadPlayerExtras(mediaType as String, mediaId as String, tmdbId as String) as Object
    out = {
        ok: true,
        imdbId: "",
        introStart: -1,
        introEnd: -1,
        outroStart: -1,
        subtitles: []
    }
    if mediaType = "tv" then return out

    imdbId = ""
    sNum = 0
    eNum = 0
    tid = tmdbId

    if mediaId <> invalid and mediaId <> "" then
        parts = mediaId.Split(":")
        if Left(mediaId, 2) = "tt" then
            imdbId = parts[0]
            if parts.Count() >= 3 then
                sNum = Int(Val(parts[1]))
                eNum = Int(Val(parts[2]))
            end if
        else if Left(mediaId, 5) = "tmdb:" then
            if parts.Count() >= 2 and tid = "" then tid = parts[1]
            if parts.Count() >= 4 then
                sNum = Int(Val(parts[2]))
                eNum = Int(Val(parts[3]))
            end if
        end if
    end if

    if imdbId = "" and tid <> "" then
        tmdbKind = "movie"
        if mediaType = "series" then tmdbKind = "tv"
        extResp = tmdbGet("/" + tmdbKind + "/" + tid + "/external_ids")
        if extResp.code >= 200 and extResp.code < 300 and extResp.body <> "" then
            extData = ParseJson(extResp.body)
            imdbId = getStrField(extData, ["imdb_id"])
        end if
    end if
    out.imdbId = imdbId

    if imdbId <> "" then
        introUrl = ""
        if mediaType = "series" and sNum > 0 and eNum > 0 then
            introUrl = "https://api.introdb.app/segments?imdb_id=" + imdbId + "&season=" + sNum.ToStr().Trim() + "&episode=" + eNum.ToStr().Trim()
        else if mediaType = "movie" then
            introUrl = "https://api.introdb.app/segments?imdb_id=" + imdbId + "&is_movie=true"
        end if

        if introUrl <> "" then
            iResp = httpGetSigned(introUrl, "", 6000)
            if iResp.code >= 200 and iResp.code < 300 and iResp.body <> "" then
                iData = ParseJson(iResp.body)
                parseIntroSegments(iData, out)
            end if
        end if

        if out.introEnd <= 0 then
            tUrl = "https://api.theintrodb.org/v4/media?imdb_id=" + imdbId
            if mediaType = "series" and sNum > 0 and eNum > 0 then
                tUrl = tUrl + "&season=" + sNum.ToStr().Trim() + "&episode=" + eNum.ToStr().Trim()
            end if
            tResp = httpGetSigned(tUrl, "", 6000)
            if tResp.code >= 200 and tResp.code < 300 and tResp.body <> "" then
                tData = ParseJson(tResp.body)
                parseIntroSegments(tData, out)
            end if
        end if
    end if

    if imdbId <> "" then
        subId = imdbId
        subType = "movie"
        if mediaType = "series" and sNum > 0 and eNum > 0 then
            subType = "series"
            subId = imdbId + ":" + sNum.ToStr().Trim() + ":" + eNum.ToStr().Trim()
        end if
        subUrl = "https://opensubtitles-v3.strem.io/subtitles/" + subType + "/" + urlEscapeStr(subId) + ".json"
        sResp = httpGetSigned(subUrl, "", 8000)
        if sResp.code >= 200 and sResp.code < 300 and sResp.body <> "" then
            sData = ParseJson(sResp.body)
            if type(sData) = "roAssociativeArray" and type(sData.subtitles) = "roArray" then
                ptSubs = []
                enSubs = []
                esSubs = []
                for each sb in sData.subtitles
                    if type(sb) = "roAssociativeArray" then
                        su = getStrField(sb, ["url"])
                        sl = LCase(getStrField(sb, ["lang", "language"]))
                        if su <> "" and Left(LCase(su), 4) = "http" then
                            if sl = "por" or sl = "pob" or sl = "pt" or sl = "pt-br" or sl = "pt-pt" then
                                if ptSubs.Count() < 4 then
                                    ptSubs.Push({ Language: "por", Description: "Português #" + (ptSubs.Count() + 1).ToStr().Trim(), TrackName: su })
                                end if
                            else if sl = "eng" or sl = "en" then
                                if enSubs.Count() < 2 then
                                    enSubs.Push({ Language: "eng", Description: "Inglês #" + (enSubs.Count() + 1).ToStr().Trim(), TrackName: su })
                                end if
                            else if sl = "spa" or sl = "es" then
                                if esSubs.Count() < 1 then
                                    esSubs.Push({ Language: "spa", Description: "Espanhol #1", TrackName: su })
                                end if
                            end if
                        end if
                    end if
                end for
                for each tr in ptSubs : out.subtitles.Push(tr) : end for
                for each tr in enSubs : out.subtitles.Push(tr) : end for
                for each tr in esSubs : out.subtitles.Push(tr) : end for
            end if
        end if
    end if

    return out
end function

sub parseIntroSegments(data as Dynamic, out as Object)
    if data = invalid then return
    segs = invalid
    if type(data) = "roArray" then
        segs = data
    else if type(data) = "roAssociativeArray" then
        if type(data.segments) = "roArray" then
            segs = data.segments
        else if type(data.intro) = "roAssociativeArray" then
            s0 = extractSecVal(data.intro, ["start_sec", "start", "start_ms"])
            e0 = extractSecVal(data.intro, ["end_sec", "end", "end_ms"])
            if e0 > s0 and e0 > 5 then
                out.introStart = s0
                out.introEnd = e0
            end if
        end if
        if type(data.outro) = "roAssociativeArray" then
            os0 = extractSecVal(data.outro, ["start_sec", "start", "start_ms"])
            if os0 > 60 then out.outroStart = os0
        end if
    end if

    if type(segs) = "roArray" then
        for each sg in segs
            if type(sg) = "roAssociativeArray" then
                kind = LCase(getStrField(sg, ["type", "kind", "label"]))
                startSecVal = extractSecVal(sg, ["start_sec", "start", "startTime", "start_ms"])
                endSecVal = extractSecVal(sg, ["end_sec", "end", "endTime", "end_ms"])
                if kind = "intro" or kind = "op" or kind = "opening" then
                    if endSecVal > startSecVal and endSecVal > 5 and out.introEnd <= 0 then
                        out.introStart = startSecVal
                        out.introEnd = endSecVal
                    end if
                else if kind = "outro" or kind = "ed" or kind = "credits" then
                    if startSecVal > 60 and out.outroStart <= 0 then
                        out.outroStart = startSecVal
                    end if
                end if
            end if
        end for
    end if
end sub

function extractSecVal(obj as Object, keys as Object) as Integer
    for each k in keys
        if obj.DoesExist(k) and obj[k] <> invalid then
            v = Val(obj[k].ToStr())
            if Instr(1, k, "_ms") > 0 and v > 1000 then
                v = v / 1000.0
            end if
            return Int(v)
        end if
    end for
    return -1
end function


' ============================================================================
' v1.1.28: CLEAN TV DESC, REAL BROADCASTERS (FUTEBOLNATV + ESPN) & SPORTS SORT
' ============================================================================
function isGenericTvCategory(grpRaw as String) as Boolean
    if grpRaw = invalid then return true
    g = LCase(grpRaw.Trim())
    if g = "" then return true
    if Instr(1, g, "canais |") > 0 or Instr(1, g, "canais|") > 0 then return false
    if g = "outros" or g = "outro" or g = "geral" or g = "gerais" or g = "sem categoria" or g = "sem grupo" then return true
    if g = "tv" or g = "canais" or g = "ao vivo" or g = "tv ao vivo" or g = "live" or g = "live tv" then return true
    if g = "undefined" or g = "null" or g = "none" or g = "n/a" or g = "todos" or g = "all" then return true
    if g = "diversos" or g = "variados" or g = "outros canais" or g = "canais diversos" or g = "canais gerais" or g = "canais ao vivo" then return true
    if g = "lista m3u" or g = "m3u" or g = "iptv" or g = "fonte extra" or g = "tv extra" or g = "geral / outros" then return true
    return false
end function

function cleanGenericTvDesc(rawDesc as String, chName as String, grpName as String) as String
    if rawDesc = invalid or rawDesc.Trim() = "" then return grpName
    dLow = LCase(rawDesc.Trim())
    if dLow = LCase(chName) or dLow = LCase(grpName) then return grpName
    if Left(dLow, 13) = "canal ao vivo" or Left(dLow, 12) = "assista ao v" or Left(dLow, 10) = "tv ao vivo" or Left(dLow, 11) = "transmissao" or Left(dLow, 11) = "transmissão" or dLow = "ao vivo" or dLow = "live tv" or dLow = "live channel" or dLow = "canal 24h" then
        return grpName
    end if
    return rawDesc.Trim()
end function

function normalizeSearchKey(rawTxt as String) as String
    if rawTxt = invalid or rawTxt = "" then return ""
    s = LCase(rawTxt.Trim())
    s = s.Replace("á", "a").Replace("à", "a").Replace("â", "a").Replace("ã", "a").Replace("ä", "a")
    s = s.Replace("é", "e").Replace("è", "e").Replace("ê", "e").Replace("ë", "e")
    s = s.Replace("í", "i").Replace("ì", "i").Replace("î", "i").Replace("ï", "i")
    s = s.Replace("ó", "o").Replace("ò", "o").Replace("ô", "o").Replace("õ", "o").Replace("ö", "o")
    s = s.Replace("ú", "u").Replace("ù", "u").Replace("û", "u").Replace("ü", "u")
    s = s.Replace("ç", "c").Replace("ñ", "n")
    out = ""
    prevSp = false
    n = Len(s)
    for i = 1 to n
        ch = Mid(s, i, 1)
        cNum = Asc(ch)
        isAlnum = (cNum >= 97 and cNum <= 122) or (cNum >= 48 and cNum <= 57)
        if isAlnum then
            out = out + ch
            prevSp = false
        else
            if not prevSp then
                out = out + " "
                prevSp = true
            end if
        end if
    end for
    return out.Trim()
end function

function normalizeClubAliases(normTxt as String) as String
    if normTxt = invalid or normTxt = "" then return ""
    s = " " + normTxt + " "
    s = s.Replace(" athletico paranaense ", " athletico ")
    s = s.Replace(" athletico pr ", " athletico ")
    s = s.Replace(" atletico pr ", " athletico ")
    s = s.Replace(" atletico paranaense ", " athletico ")
    s = s.Replace(" atletico mineiro ", " atletico mg ")
    s = s.Replace(" atletico goianiense ", " atletico go ")
    s = s.Replace(" red bull bragantino ", " bragantino ")
    s = s.Replace(" rb bragantino ", " bragantino ")
    s = s.Replace(" vasco da gama ", " vasco ")
    s = s.Replace(" botafogo rj ", " botafogo ")
    s = s.Replace(" botafogo sp ", " botafogosp ")
    s = s.Replace(" america mineiro ", " america mg ")
    s = s.Replace(" sport recife ", " sport ")
    s = s.Replace(" operario pr ", " operario ")
    s = s.Replace(" operario ferroviario ", " operario ")
    s = s.Replace(" sao paulo ", " saopaulo ")
    s = s.Replace(" manchester united ", " manutd ")
    s = s.Replace(" man united ", " manutd ")
    s = s.Replace(" manchester city ", " mancity ")
    s = s.Replace(" man city ", " mancity ")
    s = s.Replace(" real madrid ", " realmadrid ")
    s = s.Replace(" atletico de madrid ", " atleticomadrid ")
    s = s.Replace(" atletico madrid ", " atleticomadrid ")
    s = s.Replace(" paris saint germain ", " psg ")
    s = s.Replace(" bayern munich ", " bayern ")
    s = s.Replace(" bayern de munique ", " bayern ")
    s = s.Replace(" inter de milao ", " intermilao ")
    s = s.Replace(" internazionale ", " intermilao ")
    s = s.Replace(" ac milan ", " milan ")
    return s.Trim()
end function

function decodeBasicHtmlEntities(rawTxt as String) as String
    if rawTxt = invalid or rawTxt = "" then return ""
    s = rawTxt
    s = s.Replace("&amp;", "&").Replace("&nbsp;", " ").Replace("&#39;", "'").Replace("&#x27;", "'").Replace("&quot;", Chr(34))
    s = s.Replace("&aacute;", "á").Replace("&atilde;", "ã").Replace("&acirc;", "â").Replace("&agrave;", "à")
    s = s.Replace("&eacute;", "é").Replace("&ecirc;", "ê").Replace("&iacute;", "í")
    s = s.Replace("&oacute;", "ó").Replace("&otilde;", "õ").Replace("&ocirc;", "ô")
    s = s.Replace("&uacute;", "ú").Replace("&ccedil;", "ç")
    s = s.Replace("&Aacute;", "Á").Replace("&Atilde;", "Ã").Replace("&Acirc;", "Â")
    s = s.Replace("&Eacute;", "É").Replace("&Ecirc;", "Ê").Replace("&Iacute;", "Í")
    s = s.Replace("&Oacute;", "Ó").Replace("&Otilde;", "Õ").Replace("&Uacute;", "Ú").Replace("&Ccedil;", "Ç")
    return stripNonLatin1(s)
end function

function stripHtmlTags(rawHtml as String) as String
    if rawHtml = invalid or rawHtml = "" then return ""
    out = ""
    inTag = false
    n = Len(rawHtml)
    for i = 1 to n
        ch = Mid(rawHtml, i, 1)
        if ch = "<" then
            inTag = true
        else if ch = ">" then
            inTag = false
            out = out + " "
        else if not inTag then
            out = out + ch
        end if
    end for
    return decodeBasicHtmlEntities(out)
end function

function extractHtmlAttr(tagHeader as String, attrName as String) as String
    needle = attrName + "=" + Chr(34)
    p = Instr(1, tagHeader, needle)
    if p <= 0 then return ""
    tail = Mid(tagHeader, p + Len(needle))
    qEnd = Instr(1, tail, Chr(34))
    if qEnd <= 1 then return ""
    return Left(tail, qEnd - 1).Trim()
end function

function fetchFutebolNaTvMap(todayYmd as String) as Object
    entries = []
    http = createHttp("https://www.futebolnatv.com.br/")
    http.AddHeader("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
    port = CreateObject("roMessagePort")
    http.SetMessagePort(port)
    body = ""
    if http.AsyncGetToString() then
        msg = wait(8500, port)
        if type(msg) = "roUrlEvent" and msg.GetResponseCode() >= 200 and msg.GetResponseCode() < 300 then
            body = msg.GetString()
        else
            http.AsyncCancel()
        end if
    end if
    if body = "" then return entries

    ' Scan <article class="match ... </article> using Instr (fast, zero-copy memory safe on Roku!)
    artNeedle = "<article class=" + Chr(34) + "match"
    curCursor = 1
    totalLen = Len(body)

    while curCursor < totalLen and entries.Count() < 260
        artStart = Instr(curCursor, body, artNeedle)
        if artStart <= 0 then exit while
        artEnd = Instr(artStart + 20, body, "</article>")
        if artEnd <= 0 then
            blk = Mid(body, artStart, 4000)
            curCursor = totalLen
        else
            blk = Mid(body, artStart, artEnd - artStart)
            curCursor = artEnd + 10
        end if

        ' Extract data-ts and data-status from opening <article ...> tag
        openTagEnd = Instr(1, blk, ">")
        openTag = ""
        if openTagEnd > 1 then openTag = Left(blk, openTagEnd)
        dataTsStr = extractHtmlAttr(openTag, "data-ts")
        dataStatus = LCase(extractHtmlAttr(openTag, "data-status"))
        tsSec = 0
        if dataTsStr <> "" then tsSec = Int(Val(dataTsStr))

        ' Check date & time in Brasilia (UTC-3)
        brtYmd = todayYmd
        brtHhmm = ""
        if tsSec > 1000000000 then
            dtB = CreateObject("roDateTime")
            dtB.FromSeconds(tsSec - 10800)
            brtYmd = formatDateYMD(dtB)
            brtHhmm = formatTwoDigits(dtB.GetHours()) + ":" + formatTwoDigits(dtB.GetMinutes())
        end if

        ' Determine live / finished / upcoming state
        blkUp = UCase(blk)
        stCode = "pre"
        if dataStatus = "live" or dataStatus = "in" or Instr(1, blkUp, "AO VIVO") > 0 or Instr(1, blkUp, ">INT<") > 0 or Instr(1, blkUp, "INTERVALO") > 0 then
            stCode = "in"
        else if dataStatus = "finished" or dataStatus = "post" or dataStatus = "ft" or Instr(1, blkUp, ">FIM<") > 0 or Instr(1, blkUp, "ENCERRADO") > 0 then
            stCode = "post"
        end if

        ' Extract FULL m-teams block (NEVER cut at first </div> - cut ONLY at m-channels!)
        teamsTxt = ""
        tIdx = Instr(1, blk, "class=" + Chr(34) + "m-teams")
        if tIdx > 0 then
            afterT = Mid(blk, tIdx)
            gtIdx = Instr(1, afterT, ">")
            if gtIdx > 0 then
                innerT = Mid(afterT, gtIdx + 1)
                chMark = Instr(1, innerT, "class=" + Chr(34) + "m-channels")
                if chMark > 0 then innerT = Left(innerT, chMark - 1)
                teamsTxt = stripHtmlTags(innerT)
            end if
        end if

        ' Extract ALL channels inside m-channels (both <span>...</span> and alt/title fallback!)
        chList = []
        cIdx = Instr(1, blk, "class=" + Chr(34) + "m-channels")
        if cIdx > 0 then
            chBlock = Mid(blk, cIdx)
            spCursor = 1
            chBlkLen = Len(chBlock)
            while spCursor < chBlkLen and chList.Count() < 8
                spStart = Instr(spCursor, chBlock, "<span")
                if spStart <= 0 then exit while
                gt2 = Instr(spStart + 5, chBlock, ">")
                if gt2 <= 0 then exit while
                spEnd = Instr(gt2 + 1, chBlock, "</span>")
                if spEnd <= 0 then exit while
                chRaw = Mid(chBlock, gt2 + 1, spEnd - gt2 - 1)
                chClean = stripHtmlTags(chRaw)
                spCursor = spEnd + 7
                if Len(chClean) >= 2 then
                    dupC = false
                    for each exC in chList
                        if LCase(exC) = LCase(chClean) then dupC = true
                    end for
                    if not dupC then chList.Push(chClean)
                end if
            end while
        end if

        if teamsTxt <> "" then
            tNorm = normalizeClubAliases(normalizeSearchKey(teamsTxt))
            entries.Push({
                teamsRaw: teamsTxt,
                teamsNorm: tNorm,
                channels: chList,
                statusCode: stCode,
                ymd: brtYmd,
                hhmm: brtHhmm,
                epochSec: tsSec,
                matchedToEspn: false
            })
        end if
    end while
    return entries
end function

function extractTeamCoreTokens(teamRaw as String) as Object
    norm = normalizeClubAliases(normalizeSearchKey(teamRaw))
    tokens = []
    if norm = "" then return tokens
    skipWords = { fc: 1, sc: 1, ec: 1, ac: 1, cf: 1, cd: 1, ca: 1, cr: 1, se: 1, club: 1, clube: 1, esportivo: 1, esporte: 1, futebol: 1, de: 1, do: 1, da: 1, dos: 1, das: 1, del: 1, el: 1, la: 1, los: 1, real: 1, sporting: 1, united: 1, city: 1, santa: 1, santo: 1, porto: 1, vila: 1 }
    rawWords = norm.Split(" ")
    for each w in rawWords
        if Len(w) >= 4 and not skipWords.DoesExist(w) then
            tokens.Push(w)
        end if
    end for
    if tokens.Count() = 0 then
        for each w2 in rawWords
            if Len(w2) >= 3 then tokens.Push(w2)
        end for
    end if
    return tokens
end function

function findFutebolNaTvChannels(homeName as String, awayName as String, evName as String, fnMap as Object) as Object
    out = []
    if type(fnMap) <> "roArray" or fnMap.Count() = 0 then return out

    hToks = extractTeamCoreTokens(homeName)
    aToks = extractTeamCoreTokens(awayName)
    if hToks.Count() = 0 and aToks.Count() = 0 then return out

    bestScore = 0
    bestRow = invalid

    for each row in fnMap
        tn = " " + row.teamsNorm + " "
        hHit = false
        for each ht in hToks
            if Instr(1, tn, ht) > 0 then
                hHit = true
                exit for
            end if
        end for
        aHit = false
        for each at in aToks
            if Instr(1, tn, at) > 0 then
                aHit = true
                exit for
            end if
        end for

        score = 0
        if hHit and aHit then
            score = 3
        else if (hHit or aHit) and (hToks.Count() = 0 or aToks.Count() = 0) then
            score = 2
        end if

        if score > bestScore then
            bestScore = score
            bestRow = row
            if score = 3 then exit for
        end if
    end for

    if bestScore >= 2 and bestRow <> invalid then
        bestRow.matchedToEspn = true
        for each c in bestRow.channels : out.Push(c) : end for
    end if
    return out
end function

function extractEspnBroadcasts(compObj as Object) as Object
    out = []
    if type(compObj) <> "roAssociativeArray" then return out

    if type(compObj.geoBroadcasts) = "roArray" then
        for each gb in compObj.geoBroadcasts
            if type(gb) = "roAssociativeArray" and type(gb.media) = "roAssociativeArray" then
                nm = stripNonLatin1(getStrField(gb.media, ["shortName", "name"]))
                if nm <> "" and out.Count() < 6 then
                    dupG = false
                    for each ex in out
                        if LCase(ex) = LCase(nm) then dupG = true
                    end for
                    if not dupG then out.Push(nm)
                end if
            end if
        end for
    end if

    if type(compObj.broadcasts) = "roArray" then
        for each b in compObj.broadcasts
            if type(b) = "roAssociativeArray" then
                if type(b.names) = "roArray" then
                    for each bn in b.names
                        if (type(bn) = "roString" or type(bn) = "String") and out.Count() < 6 then
                            nm = stripNonLatin1(bn)
                            if nm <> "" then
                                dupB = false
                                for each ex in out
                                    if LCase(ex) = LCase(nm) then dupB = true
                                end for
                                if not dupB then out.Push(nm)
                            end if
                        end if
                    end for
                else if type(b.media) = "roAssociativeArray" then
                    nm = stripNonLatin1(getStrField(b.media, ["shortName", "name"]))
                    if nm <> "" and out.Count() < 6 then
                        dupB2 = false
                        for each ex in out
                            if LCase(ex) = LCase(nm) then dupB2 = true
                        end for
                        if not dupB2 then out.Push(nm)
                    end if
                end if
            end if
        end for
    end if

    return out
end function

function mergeBroadcastLists(primaryList as Object, secondaryList as Object) as Object
    out = []
    if type(primaryList) = "roArray" then
        for each p in primaryList
            if p <> "" and out.Count() < 6 then
                dupP = false
                for each ex in out
                    if LCase(ex) = LCase(p) then dupP = true
                end for
                if not dupP then out.Push(p)
            end if
        end for
    end if
    if type(secondaryList) = "roArray" then
        for each s in secondaryList
            if s <> "" and out.Count() < 6 then
                dupS = false
                for each ex in out
                    if LCase(ex) = LCase(s) then dupS = true
                end for
                if not dupS then out.Push(s)
            end if
        end for
    end if
    return out
end function

function joinBroadcastNames(bList as Object, maxItems = 3 as Integer) as String
    if type(bList) <> "roArray" or bList.Count() = 0 then return ""
    lim = bList.Count()
    if lim > maxItems then lim = maxItems
    res = ""
    for i = 0 to lim - 1
        if i > 0 then res = res + ", "
        res = res + bList[i]
    end for
    return res
end function

function formatTwoDigits(numVal as Integer) as String
    s = numVal.ToStr().Trim()
    if Len(s) = 1 then return "0" + s
    return s
end function

function formatDateYMD(dtObj as Object) as String
    return dtObj.GetYear().ToStr().Trim() + "-" + formatTwoDigits(dtObj.GetMonth()) + "-" + formatTwoDigits(dtObj.GetDayOfMonth())
end function

function formatDateDMY(dtObj as Object) as String
    return formatTwoDigits(dtObj.GetDayOfMonth()) + "/" + formatTwoDigits(dtObj.GetMonth())
end function

function parseEspnIsoToBrt(isoRaw as String) as Dynamic
    if isoRaw = invalid or isoRaw.Trim() = "" then return invalid
    cleanIso = isoRaw.Trim()
    if Len(cleanIso) = 17 and Right(cleanIso, 1) = "Z" then
        cleanIso = Left(cleanIso, 16) + ":00Z"
    else if Len(cleanIso) = 16 then
        cleanIso = cleanIso + ":00Z"
    end if

    dtUtc = CreateObject("roDateTime")
    dtUtc.FromISO8601String(cleanIso)
    secUtc = dtUtc.AsSeconds()
    if secUtc <= 0 then return invalid

    dtBrt = CreateObject("roDateTime")
    dtBrt.FromSeconds(secUtc - 10800)
    return {
        ymd: formatDateYMD(dtBrt),
        dmy: formatDateDMY(dtBrt),
        hhmm: formatTwoDigits(dtBrt.GetHours()) + ":" + formatTwoDigits(dtBrt.GetMinutes()),
        epochSec: secUtc
    }
end function

function translateF1SessionPt(rawName as String) as String
    low = LCase(rawName.Trim())
    if Instr(1, low, "sprint shootout") > 0 or Instr(1, low, "sprint qualifying") > 0 or low = "sq" then
        return "Classificação Sprint"
    else if Instr(1, low, "sprint") > 0 then
        return "Corrida Sprint"
    else if Instr(1, low, "practice 1") > 0 or low = "fp1" then
        return "Treino Livre 1"
    else if Instr(1, low, "practice 2") > 0 or low = "fp2" then
        return "Treino Livre 2"
    else if Instr(1, low, "practice 3") > 0 or low = "fp3" then
        return "Treino Livre 3"
    else if Instr(1, low, "practice") > 0 then
        return "Treino Livre"
    else if Instr(1, low, "qualifying") > 0 or low = "qual" then
        return "Classificação"
    else if Instr(1, low, "race") > 0 then
        return "Corrida"
    end if
    return stripNonLatin1(rawName)
end function

function translateEspnStatusPt(rawDetail as String, stateCode as String) as String
    low = LCase(rawDetail.Trim())
    if stateCode = "post" or Instr(1, low, "ft") = 1 or Instr(1, low, "final") > 0 then
        return "Encerrado"
    else if Instr(1, low, "halftime") > 0 or low = "ht" then
        return "Intervalo"
    else if Instr(1, low, "postponed") > 0 then
        return "Adiado"
    else if Instr(1, low, "canceled") > 0 or Instr(1, low, "cancelled") > 0 then
        return "Cancelado"
    else if stateCode = "in" then
        if rawDetail <> "" then return "AO VIVO · " + stripNonLatin1(rawDetail)
        return "AO VIVO"
    end if
    return stripNonLatin1(rawDetail)
end function

function getSportPosterUri(sportKey as String) as String
    if sportKey = "futebol" then return "pkg:/images/sport_futebol.png"
    if sportKey = "nba" then return "pkg:/images/sport_nba.png"
    if sportKey = "ufc" then return "pkg:/images/sport_ufc.png"
    if sportKey = "f1" then return "pkg:/images/sport_f1.png"
    if sportKey = "tenis" then return "pkg:/images/sport_tenis.png"
    if sportKey = "nfl" then return "pkg:/images/sport_nfl.png"
    return "pkg:/images/sport_futebol.png"
end function

function doLoadSportsToday() as Object
    dtNow = CreateObject("roDateTime")
    dtBrtNow = CreateObject("roDateTime")
    dtBrtNow.FromSeconds(dtNow.AsSeconds() - 10800)
    todayYmd = formatDateYMD(dtBrtNow)
    todayDmy = formatDateDMY(dtBrtNow)

    ' Fetch real Brazilian football schedule & broadcasters from FutebolnaTV (same source as BestCine APK v1.1.19!)
    fnMap = fetchFutebolNaTvMap(todayYmd)

    feeds = [
        { sportKey: "futebol", sportLabel: "Futebol", league: "Brasileirão A", url: "https://site.api.espn.com/apis/site/v2/sports/soccer/bra.1/scoreboard" },
        { sportKey: "futebol", sportLabel: "Futebol", league: "Brasileirão B", url: "https://site.api.espn.com/apis/site/v2/sports/soccer/bra.2/scoreboard" },
        { sportKey: "futebol", sportLabel: "Futebol", league: "Libertadores", url: "https://site.api.espn.com/apis/site/v2/sports/soccer/conmebol.libertadores/scoreboard" },
        { sportKey: "futebol", sportLabel: "Futebol", league: "Champions", url: "https://site.api.espn.com/apis/site/v2/sports/soccer/uefa.champions/scoreboard" },
        { sportKey: "futebol", sportLabel: "Futebol", league: "Premier League", url: "https://site.api.espn.com/apis/site/v2/sports/soccer/eng.1/scoreboard" },
        { sportKey: "futebol", sportLabel: "Futebol", league: "La Liga", url: "https://site.api.espn.com/apis/site/v2/sports/soccer/esp.1/scoreboard" },
        { sportKey: "futebol", sportLabel: "Futebol", league: "Serie A", url: "https://site.api.espn.com/apis/site/v2/sports/soccer/ita.1/scoreboard" },
        { sportKey: "nba", sportLabel: "NBA", league: "NBA", url: "https://site.api.espn.com/apis/site/v2/sports/basketball/nba/scoreboard" },
        { sportKey: "nba", sportLabel: "NBA", league: "WNBA", url: "https://site.api.espn.com/apis/site/v2/sports/basketball/wnba/scoreboard" },
        { sportKey: "ufc", sportLabel: "UFC / MMA", league: "UFC", url: "https://site.api.espn.com/apis/site/v2/sports/mma/ufc/scoreboard" },
        { sportKey: "f1", sportLabel: "Fórmula 1", league: "Fórmula 1", url: "https://site.api.espn.com/apis/site/v2/sports/racing/f1/scoreboard" },
        { sportKey: "tenis", sportLabel: "Tênis", league: "ATP", url: "https://site.api.espn.com/apis/site/v2/sports/tennis/atp/scoreboard" },
        { sportKey: "tenis", sportLabel: "Tênis", league: "WTA", url: "https://site.api.espn.com/apis/site/v2/sports/tennis/wta/scoreboard" },
        { sportKey: "nfl", sportLabel: "Futebol Am.", league: "NFL", url: "https://site.api.espn.com/apis/site/v2/sports/football/nfl/scoreboard" }
    ]

    eventsOut = []
    okCount = 0
    failCount = 0
    lastErrMsg = ""

    for each feed in feeds
        resp = httpGetSigned(feed.url, "", 6500)
        if resp.code >= 200 and resp.code < 300 and resp.body <> "" then
            okCount = okCount + 1
            parsed = ParseJson(resp.body)
            if type(parsed) = "roAssociativeArray" and type(parsed.events) = "roArray" then
                parseEspnEventsInto(parsed.events, feed, todayYmd, fnMap, eventsOut)
            end if
        else
            failCount = failCount + 1
            if lastErrMsg = "" then
                rTxt = ""
                if resp.reason <> invalid then rTxt = resp.reason
                lastErrMsg = BestCine_ClassifyHttpError(resp.code, rTxt)
            end if
        end if
    end for

    ' Also add any today/live FutebolnaTV match NOT already in ESPN (e.g. Copa do Brasil, Estaduais, Sul-Americana)
    fnExtraCount = 0
    for each fnRow in fnMap
        if not fnRow.matchedToEspn and fnRow.channels.Count() > 0 and fnExtraCount < 140 and eventsOut.Count() < 260 then
            if fnRow.statusCode = "in" or fnRow.ymd = todayYmd then
                isLiveFn = (fnRow.statusCode = "in")
                bStr = joinBroadcastNames(fnRow.channels, 3)
                subFn = "Futebol"
                if isLiveFn then
                    subFn = "AO VIVO · Futebol"
                else if fnRow.statusCode = "post" then
                    subFn = "Encerrado · Futebol"
                else if fnRow.hhmm <> "" then
                    subFn = fnRow.hhmm + " BRT · Futebol"
                end if
                if fnRow.channels.Count() > 0 then subFn = subFn + " · " + fnRow.channels[0]
                eventsOut.Push({
                    id: "sport:fntv:" + fnExtraCount.ToStr().Trim(),
                    title: fnRow.teamsRaw,
                    subtitle: subFn,
                    category: "Futebol",
                    sportKey: "futebol",
                    sportLabel: "Futebol",
                    league: "Futebol",
                    mediaType: "sport",
                    poster: "pkg:/images/sport_futebol.png",
                    backdrop: "pkg:/images/login_fundo.jpg",
                    description: fnRow.teamsRaw + " (" + subFn + ")",
                    isLive: isLiveFn,
                    statusCode: fnRow.statusCode,
                    broadcastChannels: fnRow.channels,
                    broadcastStr: bStr,
                    sortEpoch: fnRow.epochSec
                })
                fnExtraCount = fnExtraCount + 1
                okCount = okCount + 1
            end if
        end if
    end for

    ' STRICT 3-TIER ORDERING:
    '   1. AO VIVO (top)
    '   2. A ACONTECER HOJE (upper list, soonest first)
    '   3. FINALIZADOS / ENCERRADOS (always at the bottom!)
    sortedLive = []
    sortedUpcoming = []
    sortedFinished = []
    for each evItem in eventsOut
        stCode = ""
        if evItem.statusCode <> invalid then stCode = evItem.statusCode
        if evItem.isLive = true or stCode = "in" then
            sortedLive.Push(evItem)
        else if stCode = "post" then
            sortedFinished.Push(evItem)
        else
            sortedUpcoming.Push(evItem)
        end if
    end for
    sortSportsByTime(sortedLive)
    sortSportsByTime(sortedUpcoming)
    sortSportsByTime(sortedFinished)

    finalList = []
    for each lv in sortedLive : finalList.Push(lv) : end for
    for each up in sortedUpcoming : finalList.Push(up) : end for
    for each fn in sortedFinished : finalList.Push(fn) : end for

    counts = {
        todos: finalList.Count(),
        futebol: 0,
        nba: 0,
        ufc: 0,
        f1: 0,
        tenis: 0,
        nfl: 0
    }
    for each itemEv in finalList
        sk = itemEv.sportKey
        if counts.DoesExist(sk) then
            counts[sk] = counts[sk] + 1
        end if
    end for

    errOut = ""
    if okCount = 0 and failCount > 0 then
        errOut = BestCine_MaskTokens("Falha ao carregar agenda esportiva: " + lastErrMsg)
    end if

    return {
        ok: (okCount > 0),
        todayDmy: todayDmy,
        events: finalList,
        counts: counts,
        errorMsg: errOut
    }
end function

sub sortSportsByTime(arr as Object)
    n = arr.Count()
    if n <= 1 then return
    for i = 0 to n - 2
        for j = 0 to n - 2 - i
            tA = 0
            tB = 0
            if arr[j].sortEpoch <> invalid then tA = arr[j].sortEpoch
            if arr[j + 1].sortEpoch <> invalid then tB = arr[j + 1].sortEpoch
            if tA > tB then
                tmp = arr[j]
                arr[j] = arr[j + 1]
                arr[j + 1] = tmp
            end if
        end for
    end for
end sub

sub parseEspnEventsInto(rawEvents as Object, feed as Object, todayYmd as String, fnMap as Object, outList as Object)
    sportKey = feed.sportKey
    posterUri = getSportPosterUri(sportKey)

    for each ev in rawEvents
        if type(ev) = "roAssociativeArray" then
            evId = getStrField(ev, ["id"])
            evName = stripNonLatin1(getStrField(ev, ["name", "shortName"]))

            ' 1. Formula 1: iterate each session inside ev.competitions and ev.groupings (Practice, Qualifying, Sprint, Race)
            if sportKey = "f1" then
                f1Comps = []
                if type(ev.competitions) = "roArray" then
                    for each fc1 in ev.competitions : f1Comps.Push(fc1) : end for
                end if
                if f1Comps.Count() = 0 and type(ev.groupings) = "roArray" then
                    for each fg in ev.groupings
                        if type(fg) = "roAssociativeArray" and type(fg.competitions) = "roArray" then
                            for each fc2 in fg.competitions : f1Comps.Push(fc2) : end for
                        end if
                    end for
                end if
                if f1Comps.Count() > 0 then
                    for each comp in f1Comps
                        if type(comp) = "roAssociativeArray" then
                            cDate = getStrField(comp, ["date"])
                            if cDate = "" then cDate = getStrField(ev, ["date"])
                            brt = parseEspnIsoToBrt(cDate)
                            stState = "pre"
                            stDetail = ""
                            if type(comp.status) = "roAssociativeArray" and type(comp.status.type) = "roAssociativeArray" then
                                s2 = LCase(getStrField(comp.status.type, ["state"]))
                                if s2 <> "" then stState = s2
                                stDetail = getStrField(comp.status.type, ["shortDetail", "description"])
                            end if
                            isLiveEv = (stState = "in")
                            if isLiveEv or (brt <> invalid and brt.ymd = todayYmd) then
                                sessRaw = ""
                                if type(comp.type) = "roAssociativeArray" then
                                    sessRaw = getStrField(comp.type, ["text", "abbreviation"])
                                end if
                                sessPt = translateF1SessionPt(sessRaw)
                                if sessPt = "" then sessPt = "Sessão F1"
                                bChs = extractEspnBroadcasts(comp)
                                bStr = joinBroadcastNames(bChs, 3)
                                cardTitle = sessPt + " · " + evName
                                subLine = "Fórmula 1"
                                if isLiveEv then
                                    subLine = "AO VIVO · Fórmula 1"
                                else if stState = "post" then
                                    subLine = "Encerrado · Fórmula 1"
                                else if brt <> invalid then
                                    subLine = brt.hhmm + " BRT · Fórmula 1"
                                end if
                                if bChs.Count() > 0 then subLine = subLine + " · " + bChs[0]
                                epSec = 0
                                if brt <> invalid then epSec = brt.epochSec
                                outList.Push({
                                    id: "sport:f1:" + evId + ":" + sessPt,
                                    title: cardTitle,
                                    subtitle: subLine,
                                    category: "Fórmula 1",
                                    sportKey: "f1",
                                    sportLabel: "Fórmula 1",
                                    league: "Fórmula 1",
                                    mediaType: "sport",
                                    poster: posterUri,
                                    backdrop: "pkg:/images/login_fundo.jpg",
                                    description: cardTitle + " (" + subLine + ")",
                                    isLive: isLiveEv,
                                    statusCode: stState,
                                    broadcastChannels: bChs,
                                    broadcastStr: bStr,
                                    sortEpoch: epSec
                                })
                            end if
                        end if
                    end for
                end if

            ' 2. Tennis (ATP / WTA)
            else if sportKey = "tenis" then
                tComps = []
                if type(ev.groupings) = "roArray" then
                    for each grp in ev.groupings
                        if type(grp) = "roAssociativeArray" and type(grp.competitions) = "roArray" then
                            for each tc in grp.competitions
                                if tComps.Count() < 32 then tComps.Push(tc)
                            end for
                        end if
                    end for
                else if type(ev.competitions) = "roArray" then
                    for each tc in ev.competitions
                        if tComps.Count() < 32 then tComps.Push(tc)
                    end for
                end if
                for each comp in tComps
                    if type(comp) = "roAssociativeArray" then
                        cDate = getStrField(comp, ["date"])
                        if cDate = "" then cDate = getStrField(ev, ["date"])
                        brt = parseEspnIsoToBrt(cDate)
                        stState = "pre"
                        stDetail = ""
                        if type(comp.status) = "roAssociativeArray" and type(comp.status.type) = "roAssociativeArray" then
                            s2 = LCase(getStrField(comp.status.type, ["state"]))
                            if s2 <> "" then stState = s2
                            stDetail = getStrField(comp.status.type, ["shortDetail", "description"])
                        end if
                        isLiveEv = (stState = "in")
                        if isLiveEv or (brt <> invalid and brt.ymd = todayYmd) then
                            bChs = extractEspnBroadcasts(comp)
                            bStr = joinBroadcastNames(bChs, 3)
                            matchTitle = buildAthletesMatchTitle(comp, evName)
                            subLine = feed.league
                            if isLiveEv then
                                subLine = translateEspnStatusPt(stDetail, stState) + " · " + feed.league
                            else if stState = "post" then
                                subLine = "Encerrado · " + feed.league
                            else if brt <> invalid then
                                subLine = brt.hhmm + " BRT · " + feed.league
                            end if
                            if bChs.Count() > 0 then subLine = subLine + " · " + bChs[0]
                            epSec = 0
                            if brt <> invalid then epSec = brt.epochSec
                            outList.Push({
                                id: "sport:tenis:" + evId + ":" + outList.Count().ToStr().Trim(),
                                title: matchTitle,
                                subtitle: subLine,
                                category: "Tênis",
                                sportKey: "tenis",
                                sportLabel: "Tênis",
                                league: feed.league,
                                mediaType: "sport",
                                poster: posterUri,
                                backdrop: "pkg:/images/login_fundo.jpg",
                                description: evName + " · " + matchTitle,
                                isLive: isLiveEv,
                                statusCode: stState,
                                broadcastChannels: bChs,
                                broadcastStr: bStr,
                                sortEpoch: epSec
                            })
                        end if
                    end if
                end for

            ' 3. UFC / MMA
            else if sportKey = "ufc" then
                evDate = getStrField(ev, ["date"])
                brt = parseEspnIsoToBrt(evDate)
                stState = "pre"
                stDetail = ""
                if type(ev.status) = "roAssociativeArray" and type(ev.status.type) = "roAssociativeArray" then
                    s2 = LCase(getStrField(ev.status.type, ["state"]))
                    if s2 <> "" then stState = s2
                    stDetail = getStrField(ev.status.type, ["shortDetail", "description"])
                end if
                isLiveEv = (stState = "in")
                if isLiveEv or (brt <> invalid and brt.ymd = todayYmd) then
                    addedFights = 0
                    if type(ev.competitions) = "roArray" and ev.competitions.Count() > 0 then
                        totalF = ev.competitions.Count()
                        idxF = totalF - 1
                        while idxF >= 0 and addedFights < 5
                            fComp = ev.competitions[idxF]
                            if type(fComp) = "roAssociativeArray" then
                                fState = stState
                                fDetail = stDetail
                                if type(fComp.status) = "roAssociativeArray" and type(fComp.status.type) = "roAssociativeArray" then
                                    fs2 = LCase(getStrField(fComp.status.type, ["state"]))
                                    if fs2 <> "" then fState = fs2
                                    fd2 = getStrField(fComp.status.type, ["shortDetail", "description"])
                                    if fd2 <> "" then fDetail = fd2
                                end if
                                fLive = (fState = "in")
                                bChs = extractEspnBroadcasts(fComp)
                                bStr = joinBroadcastNames(bChs, 3)
                                fTitle = buildAthletesMatchTitle(fComp, evName)
                                fSub = "UFC / MMA"
                                if fLive then
                                    fSub = "AO VIVO · UFC"
                                else if fState = "post" then
                                    fSub = "Encerrado · UFC"
                                else if brt <> invalid then
                                    fSub = brt.hhmm + " BRT · UFC"
                                end if
                                if bChs.Count() > 0 then fSub = fSub + " · " + bChs[0]
                                epSec = 0
                                if brt <> invalid then epSec = brt.epochSec
                                outList.Push({
                                    id: "sport:ufc:" + evId + ":" + idxF.ToStr().Trim(),
                                    title: fTitle,
                                    subtitle: fSub,
                                    category: "UFC / MMA",
                                    sportKey: "ufc",
                                    sportLabel: "UFC / MMA",
                                    league: "UFC",
                                    mediaType: "sport",
                                    poster: posterUri,
                                    backdrop: "pkg:/images/login_fundo.jpg",
                                    description: evName + " · " + fTitle,
                                    isLive: fLive,
                                    statusCode: fState,
                                    broadcastChannels: bChs,
                                    broadcastStr: bStr,
                                    sortEpoch: epSec
                                })
                                addedFights = addedFights + 1
                            end if
                            idxF = idxF - 1
                        end while
                    end if
                    if addedFights = 0 then
                        subU = "UFC / MMA"
                        if isLiveEv then
                            subU = "AO VIVO · UFC"
                        else if stState = "post" then
                            subU = "Encerrado · UFC"
                        else if brt <> invalid then
                            subU = brt.hhmm + " BRT · UFC"
                        end if
                        epSec = 0
                        if brt <> invalid then epSec = brt.epochSec
                        outList.Push({
                            id: "sport:ufc:" + evId,
                            title: evName,
                            subtitle: subU,
                            category: "UFC / MMA",
                            sportKey: "ufc",
                            sportLabel: "UFC / MMA",
                            league: "UFC",
                            mediaType: "sport",
                            poster: posterUri,
                            backdrop: "pkg:/images/login_fundo.jpg",
                            description: evName,
                            isLive: isLiveEv,
                            statusCode: stState,
                            broadcastChannels: [],
                            broadcastStr: "",
                            sortEpoch: epSec
                        })
                    end if
                end if

            ' 4. Standard Team Sports (Futebol, NBA, WNBA, NFL)
            else
                evDate = getStrField(ev, ["date"])
                brt = parseEspnIsoToBrt(evDate)
                stState = "pre"
                stDetail = ""
                if type(ev.status) = "roAssociativeArray" and type(ev.status.type) = "roAssociativeArray" then
                    s2 = LCase(getStrField(ev.status.type, ["state"]))
                    if s2 <> "" then stState = s2
                    stDetail = getStrField(ev.status.type, ["shortDetail", "description"])
                end if
                isLiveEv = (stState = "in")

                if isLiveEv or (brt <> invalid and brt.ymd = todayYmd) then
                    homeName = ""
                    awayName = ""
                    homeScore = ""
                    awayScore = ""
                    espnBChs = []
                    if type(ev.competitions) = "roArray" and ev.competitions.Count() > 0 then
                        comp0 = ev.competitions[0]
                        espnBChs = extractEspnBroadcasts(comp0)
                        if type(comp0) = "roAssociativeArray" and type(comp0.competitors) = "roArray" then
                            for each tm in comp0.competitors
                                if type(tm) = "roAssociativeArray" then
                                    ha = LCase(getStrField(tm, ["homeAway"]))
                                    tName = ""
                                    if type(tm.team) = "roAssociativeArray" then
                                        tName = stripNonLatin1(getStrField(tm.team, ["shortDisplayName", "displayName", "abbreviation"]))
                                    end if
                                    sc = getStrField(tm, ["score"])
                                    if ha = "home" then
                                        homeName = tName
                                        homeScore = sc
                                    else
                                        awayName = tName
                                        awayScore = sc
                                    end if
                                end if
                            end for
                        end if
                    end if

                    ' Merge FutebolnaTV (real Brazilian broadcasters) + ESPN broadcasts
                    bChs = espnBChs
                    if sportKey = "futebol" then
                        fnChs = findFutebolNaTvChannels(homeName, awayName, evName, fnMap)
                        bChs = mergeBroadcastLists(fnChs, espnBChs)
                    end if
                    bStr = joinBroadcastNames(bChs, 3)

                    cardTitle = evName
                    if homeName <> "" and awayName <> "" then
                        if isLiveEv or stState = "post" then
                            if homeScore <> "" and awayScore <> "" then
                                cardTitle = homeName + " " + homeScore + " x " + awayScore + " " + awayName
                            else
                                cardTitle = homeName + " x " + awayName
                            end if
                        else
                            cardTitle = homeName + " x " + awayName
                        end if
                    end if

                    subLine = feed.league
                    if isLiveEv then
                        subLine = translateEspnStatusPt(stDetail, stState) + " · " + feed.league
                    else if stState = "post" then
                        subLine = "Encerrado · " + feed.league
                    else if brt <> invalid then
                        subLine = brt.hhmm + " BRT · " + feed.league
                    end if
                    if bChs.Count() > 0 then subLine = subLine + " · " + bChs[0]

                    epSec = 0
                    if brt <> invalid then epSec = brt.epochSec

                    outList.Push({
                        id: "sport:" + sportKey + ":" + evId,
                        title: cardTitle,
                        subtitle: subLine,
                        category: feed.sportLabel,
                        sportKey: sportKey,
                        sportLabel: feed.sportLabel,
                        league: feed.league,
                        mediaType: "sport",
                        poster: posterUri,
                        backdrop: "pkg:/images/login_fundo.jpg",
                        description: cardTitle + " · " + feed.league + " (" + subLine + ")",
                        isLive: isLiveEv,
                        statusCode: stState,
                        broadcastChannels: bChs,
                        broadcastStr: bStr,
                        sortEpoch: epSec
                    })
                end if
            end if
        end if
    end for
end sub

function buildAthletesMatchTitle(compObj as Object, fallbackTitle as String) as String
    if type(compObj) <> "roAssociativeArray" or type(compObj.competitors) <> "roArray" then
        return fallbackTitle
    end if
    names = []
    for each cp in compObj.competitors
        if type(cp) = "roAssociativeArray" then
            nm = ""
            if type(cp.athlete) = "roAssociativeArray" then
                nm = stripNonLatin1(getStrField(cp.athlete, ["shortName", "displayName"]))
            else if type(cp.team) = "roAssociativeArray" then
                nm = stripNonLatin1(getStrField(cp.team, ["shortDisplayName", "displayName"]))
            end if
            if nm <> "" then names.Push(nm)
        end if
    end for
    if names.Count() >= 2 then
        return names[0] + " vs " + names[1]
    end if
    return fallbackTitle
end function
