' ============================================================================
' BestCine TV v1.1.29 - Registry, Remote Config, Watch Progress, Add-ons & HMAC
' ============================================================================

function BestCine_GetAppVersion() as String
    return "v1.1.29"
end function

function BestCine_GetRemoteConfig() as Object
    sec = CreateObject("roRegistrySection", "BestCineRemote")
    if sec.Exists("config_json") then
        raw = sec.Read("config_json")
        parsed = ParseJson(raw)
        if type(parsed) = "roAssociativeArray" then return parsed
    end if
    return {}
end function

sub BestCine_SaveRemoteConfig(cfg as Object)
    if type(cfg) <> "roAssociativeArray" then return
    sec = CreateObject("roRegistrySection", "BestCineRemote")
    sec.Write("config_json", FormatJson(cfg))
    sec.Flush()
end sub

function BestCine_GetConfigUrl() as String
    sec = CreateObject("roRegistrySection", "BestCineRemote")
    if sec.Exists("config_url") then
        return sec.Read("config_url").Trim()
    end if
    return ""
end function

sub BestCine_SaveConfigUrl(url as String)
    sec = CreateObject("roRegistrySection", "BestCineRemote")
    sec.Write("config_url", url.Trim())
    sec.Flush()
end sub

function BestCine_GetBaseUrl() as String
    sec = CreateObject("roRegistrySection", "BestCineAuth")
    if sec.Exists("base_url") then
        u = sec.Read("base_url").Trim()
        if u <> "" then return u
    end if
    cfg = BestCine_GetRemoteConfig()
    if cfg.base_url <> invalid and type(cfg.base_url) = "roString" and cfg.base_url.Trim() <> "" then
        clean = cfg.base_url.Trim()
        while Right(clean, 1) = "/"
            clean = Left(clean, Len(clean) - 1)
        end while
        return clean
    end if
    return "https://bestcine.dpdns.org"
end function

sub BestCine_SaveBaseUrl(url as String)
    clean = url.Trim()
    while Right(clean, 1) = "/"
        clean = Left(clean, Len(clean) - 1)
    end while
    sec = CreateObject("roRegistrySection", "BestCineAuth")
    if clean = "" then
        sec.Delete("base_url")
    else
        sec.Write("base_url", clean)
    end if
    sec.Flush()
end sub

' Updated to official APK v1.1.20 client_version
function BestCine_GetClientVersion() as String
    cfg = BestCine_GetRemoteConfig()
    if cfg.client_version <> invalid and type(cfg.client_version) = "roString" and cfg.client_version.Trim() <> "" then
        return cfg.client_version.Trim()
    end if
    return "1.1.20"
end function

function BestCine_GetHmacKey() as String
    cfg = BestCine_GetRemoteConfig()
    if cfg.hmac_key <> invalid and type(cfg.hmac_key) = "roString" and cfg.hmac_key.Trim() <> "" then
        return cfg.hmac_key.Trim()
    end if
    return "5536ff631db93e9742a66b764c6fbe195e1b3ed02afd4420ae1432d7240cd164"
end function

function BestCine_GetTmdbKey() as String
    cfg = BestCine_GetRemoteConfig()
    if cfg.tmdb_key <> invalid and type(cfg.tmdb_key) = "roString" and cfg.tmdb_key.Trim() <> "" then
        return cfg.tmdb_key.Trim()
    end if
    return "01926d2187b6a5d861eefc750e9df3e3"
end function

function BestCine_LoadSession() as Object
    sec = CreateObject("roRegistrySection", "BestCineAuth")
    if not sec.Exists("token_instalacao") then return invalid
    tok = sec.Read("token_instalacao").Trim()
    if tok = "" then return invalid

    sess = {
        token: tok,
        usuario: "Conta BestCine",
        email: "",
        avatar: "",
        vencimento: "",
        plano: "BestCine"
    }
    if sec.Exists("usuario") and sec.Read("usuario") <> "" then sess.usuario = sec.Read("usuario")
    if sec.Exists("email") then sess.email = sec.Read("email")
    if sec.Exists("avatar") then sess.avatar = sec.Read("avatar")
    if sec.Exists("vencimento") then sess.vencimento = sec.Read("vencimento")
    if sec.Exists("plano") and sec.Read("plano") <> "" then sess.plano = sec.Read("plano")
    return sess
end function

sub BestCine_SaveSession(sess as Object)
    sec = CreateObject("roRegistrySection", "BestCineAuth")
    if sess.token <> invalid then sec.Write("token_instalacao", sess.token)
    if sess.usuario <> invalid then sec.Write("usuario", sess.usuario)
    if sess.email <> invalid then sec.Write("email", sess.email)
    if sess.avatar <> invalid then sec.Write("avatar", sess.avatar)
    if sess.vencimento <> invalid then sec.Write("vencimento", sess.vencimento)
    if sess.plano <> invalid then sec.Write("plano", sess.plano)
    sec.Flush()
end sub

sub BestCine_ClearSession()
    sec = CreateObject("roRegistrySection", "BestCineAuth")
    sec.Delete("token_instalacao")
    sec.Delete("usuario")
    sec.Delete("email")
    sec.Delete("avatar")
    sec.Delete("vencimento")
    sec.Delete("plano")
    sec.Flush()
end sub

sub BestCine_SignUrlIfNeeded(urlTransfer as Object, fullUrl as String, fallbackToken as String)
    if Instr(1, fullUrl, "/bestcine-tv/") = 0 and Instr(1, fullUrl, "/bestcine-vod/") = 0 then
        return
    end if

    segPos = Instr(1, fullUrl, "/bc_")
    if segPos = 0 and fallbackToken <> "" then
        segPos = Instr(1, fullUrl, "/" + fallbackToken + "/")
    end if
    if segPos = 0 then return

    pathFromToken = Mid(fullUrl, segPos)
    qPos = Instr(1, pathFromToken, "?")
    if qPos > 0 then
        pathFromToken = Left(pathFromToken, qPos - 1)
    end if

    afterSlash = Mid(pathFromToken, 2)
    nextSlash = Instr(1, afterSlash, "/")
    if nextSlash <= 1 then return
    tok = Left(afterSlash, nextSlash - 1)

    dt = CreateObject("roDateTime")
    adjSec = dt.AsSeconds() + BestCine_GetClockOffset()
    ts = adjSec.ToStr().Trim()

    urlTransfer.AddHeader("X-BestCine-Client", "BestCine-TV/" + BestCine_GetClientVersion())
    urlTransfer.AddHeader("X-BestCine-Ts", ts)

    hmac = CreateObject("roHMAC")
    keyBa = CreateObject("roByteArray")
    keyBa.FromAsciiString(BestCine_GetHmacKey())
    if hmac.Setup("sha256", keyBa) = 0 then
        msgStr = tok + "|" + pathFromToken + "|" + ts
        msgBa = CreateObject("roByteArray")
        msgBa.FromAsciiString(msgStr)
        sigBa = hmac.Process(msgBa)
        if sigBa <> invalid then
            urlTransfer.AddHeader("X-BestCine-Sig", LCase(sigBa.ToHexString()))
        end if
    end if
end sub

' ============================================================================
' FAVORITES (MINHA BIBLIOTECA)
' ============================================================================
function BestCine_LoadFavorites() as Object
    sec = CreateObject("roRegistrySection", "BestCineLibrary")
    if not sec.Exists("favorites") then return []
    raw = sec.Read("favorites")
    parsed = ParseJson(raw)
    if type(parsed) = "roArray" then return parsed
    return []
end function

sub BestCine_ToggleFavorite(item as Object)
    favs = BestCine_LoadFavorites()
    newFavs = []
    found = false
    for each f in favs
        if f.id = item.id then
            found = true
        else
            newFavs.Push(f)
        end if
    end for
    if not found then
        tid = ""
        if item.tmdbId <> invalid then tid = item.tmdbId
        newFavs.Push({
            id: item.id,
            tmdbId: tid,
            title: item.title,
            category: item.category,
            subtitle: item.subtitle,
            mediaType: item.mediaType,
            poster: item.poster,
            backdrop: item.backdrop,
            streamUrl: item.streamUrl,
            streamFormat: item.streamFormat,
            description: item.description,
            isLive: item.isLive,
            needsResolve: item.needsResolve
        })
    end if
    sec = CreateObject("roRegistrySection", "BestCineLibrary")
    sec.Write("favorites", FormatJson(newFavs))
    sec.Flush()
end sub

function BestCine_IsFavorite(itemId as String) as Boolean
    favs = BestCine_LoadFavorites()
    for each f in favs
        if f.id = itemId then return true
    end for
    return false
end function

' ============================================================================
' WATCH PROGRESS ("CONTINUAR ASSISTINDO")
' ============================================================================
function BestCine_FormatTimeMMSS(secVal as Integer) as String
    if secVal < 0 then secVal = 0
    hrs = Int(secVal / 3600)
    remSec = secVal mod 3600
    mins = Int(remSec / 60)
    secs = remSec mod 60
    mStr = mins.ToStr().Trim()
    if Len(mStr) = 1 then mStr = "0" + mStr
    sStr = secs.ToStr().Trim()
    if Len(sStr) = 1 then sStr = "0" + sStr
    if hrs > 0 then
        return hrs.ToStr().Trim() + ":" + mStr + ":" + sStr
    end if
    return mStr + ":" + sStr
end function

function BestCine_LoadProgressList() as Object
    sec = CreateObject("roRegistrySection", "BestCineProgress")
    if not sec.Exists("watch_list") then return []
    raw = sec.Read("watch_list")
    parsed = ParseJson(raw)
    if type(parsed) = "roArray" then return parsed
    return []
end function

function BestCine_GetItemProgress(itemId as String) as Integer
    if itemId = invalid or itemId = "" then return 0
    list = BestCine_LoadProgressList()
    for each p in list
        if type(p) = "roAssociativeArray" and p.id = itemId then
            if p.position <> invalid then return Int(p.position)
        end if
    end for
    return 0
end function

sub BestCine_RemoveProgress(itemId as String)
    if itemId = invalid or itemId = "" then return
    list = BestCine_LoadProgressList()
    out = []
    for each p in list
        if type(p) = "roAssociativeArray" and p.id <> itemId then
            out.Push(p)
        end if
    end for
    sec = CreateObject("roRegistrySection", "BestCineProgress")
    sec.Write("watch_list", FormatJson(out))
    sec.Flush()
end sub

sub BestCine_SaveProgress(item as Object, posSec as Integer, durSec as Integer)
    if item = invalid or item.isLive = true then return
    if item.id = invalid or item.id = "" then return
    if posSec < 15 then return

    ' If finished (>92% watched), clear from Continuar Assistindo
    if durSec > 60 and (posSec * 100) / durSec >= 92 then
        BestCine_RemoveProgress(item.id)
        return
    end if

    list = BestCine_LoadProgressList()
    out = []

    tid = ""
    if item.tmdbId <> invalid then tid = item.tmdbId
    pUrl = "pkg:/images/fallback_poster.png"
    if item.poster <> invalid and item.poster <> "" then pUrl = item.poster
    bUrl = "pkg:/images/login_fundo.jpg"
    if item.backdrop <> invalid and item.backdrop <> "" then bUrl = item.backdrop
    descTxt = ""
    if item.description <> invalid then descTxt = Left(item.description, 140)
    mType = "movie"
    if item.mediaType <> invalid and item.mediaType <> "" then mType = item.mediaType

    subLbl = "Continuar de " + BestCine_FormatTimeMMSS(posSec)
    if durSec > 60 then
        pct = Int((posSec * 100) / durSec)
        subLbl = subLbl + " (" + pct.ToStr().Trim() + "%)"
    end if

    entry = {
        id: item.id,
        tmdbId: tid,
        title: item.title,
        category: "Continuar Assistindo",
        subtitle: subLbl,
        mediaType: mType,
        poster: pUrl,
        backdrop: bUrl,
        streamUrl: item.streamUrl,
        streamFormat: "hls",
        description: descTxt,
        isLive: false,
        needsResolve: true,
        position: posSec,
        duration: durSec
    }
    out.Push(entry)

    ' Keep up to 12 most recent items (registry safe size)
    for each old in list
        if type(old) = "roAssociativeArray" and old.id <> item.id and out.Count() < 12 then
            out.Push(old)
        end if
    end for

    sec = CreateObject("roRegistrySection", "BestCineProgress")
    sec.Write("watch_list", FormatJson(out))
    sec.Flush()
end sub

' ============================================================================
' EXTRA TV ADD-ONS (MANIFEST.JSON PROVIDERS FROM APK CURATION)
' ============================================================================
function BestCine_LoadExtraTvAddons() as Object
    sec = CreateObject("roRegistrySection", "BestCineLibrary")
    if not sec.Exists("extra_tv_addons") then return []
    raw = sec.Read("extra_tv_addons")
    parsed = ParseJson(raw)
    if type(parsed) = "roArray" then return parsed
    return []
end function

sub BestCine_SaveExtraTvAddons(list as Object)
    if type(list) <> "roArray" then return
    sec = CreateObject("roRegistrySection", "BestCineLibrary")
    sec.Write("extra_tv_addons", FormatJson(list))
    sec.Flush()
end sub

function BestCine_HasExtraTvAddon(url as String) as Boolean
    clean = LCase(url.Trim())
    list = BestCine_LoadExtraTvAddons()
    for each a in list
        if type(a) = "roAssociativeArray" and a.url <> invalid and LCase(a.url.Trim()) = clean then
            return true
        end if
    end for
    return false
end function

sub BestCine_ToggleExtraTvAddon(name as String, url as String)
    clean = url.Trim()
    if clean = "" then return
    list = BestCine_LoadExtraTvAddons()
    out = []
    found = false
    for each a in list
        if type(a) = "roAssociativeArray" and a.url <> invalid and LCase(a.url.Trim()) = LCase(clean) then
            found = true
        else
            out.Push(a)
        end if
    end for
    if not found then
        out.Push({ name: name.Trim(), url: clean })
    end if
    BestCine_SaveExtraTvAddons(out)
end sub


' ============================================================================
' RECENT SEARCHES (BUSCAS RECENTES)
' ============================================================================
function BestCine_LoadRecentSearches() as Object
    sec = CreateObject("roRegistrySection", "BestCineLibrary")
    if not sec.Exists("recent_searches") then return []
    raw = sec.Read("recent_searches")
    parsed = ParseJson(raw)
    if type(parsed) = "roArray" then return parsed
    return []
end function

sub BestCine_AddRecentSearch(termStr as String)
    clean = termStr.Trim()
    if Len(clean) < 2 then return
    list = BestCine_LoadRecentSearches()
    out = [clean]
    for each oldTerm in list
        if type(oldTerm) = "roString" or type(oldTerm) = "String" then
            if LCase(oldTerm.Trim()) <> LCase(clean) and out.Count() < 8 then
                out.Push(oldTerm.Trim())
            end if
        end if
    end for
    sec = CreateObject("roRegistrySection", "BestCineLibrary")
    sec.Write("recent_searches", FormatJson(out))
    sec.Flush()
end sub

sub BestCine_RemoveRecentSearch(termStr as String)
    clean = LCase(termStr.Trim())
    list = BestCine_LoadRecentSearches()
    out = []
    for each oldTerm in list
        if (type(oldTerm) = "roString" or type(oldTerm) = "String") and LCase(oldTerm.Trim()) <> clean then
            out.Push(oldTerm.Trim())
        end if
    end for
    sec = CreateObject("roRegistrySection", "BestCineLibrary")
    sec.Write("recent_searches", FormatJson(out))
    sec.Flush()
end sub

sub BestCine_ClearRecentSearches()
    sec = CreateObject("roRegistrySection", "BestCineLibrary")
    sec.Write("recent_searches", "[]")
    sec.Flush()
end sub

' ============================================================================
' SAFE DIAGNOSTICS (TOKEN REDACTION & FRIENDLY NETWORK ERROR CLASSIFICATION)
' ============================================================================
function BestCine_MaskTokens(rawTxt as String) as String
    if rawTxt = invalid or rawTxt = "" then return ""
    out = rawTxt
    guard = 0
    while guard < 6
        guard = guard + 1
        bcIdx = Instr(1, out, "bc_")
        if bcIdx <= 0 then exit while
        endIdx = bcIdx + 3
        totalLen = Len(out)
        while endIdx <= totalLen
            ch = Mid(out, endIdx, 1)
            cNum = Asc(ch)
            isTokChar = (cNum >= 48 and cNum <= 57) or (cNum >= 65 and cNum <= 90) or (cNum >= 97 and cNum <= 122) or ch = "_" or ch = "-"
            if not isTokChar then exit while
            endIdx = endIdx + 1
        end while
        if endIdx - bcIdx <= 6 then exit while
        prefixPart = Left(out, bcIdx - 1)
        suffixPart = Mid(out, endIdx)
        out = prefixPart + "bc_***" + suffixPart
    end while
    return out
end function

function BestCine_ClassifyHttpError(httpCode as Integer, reasonTxt as String) as String
    rLow = ""
    if reasonTxt <> invalid then rLow = LCase(reasonTxt.Trim())
    if httpCode >= 200 and httpCode < 300 then return ""
    if httpCode = 401 or httpCode = 403 then
        return "Sessão expirada ou acesso recusado (HTTP " + httpCode.ToStr().Trim() + ")"
    else if httpCode = 404 then
        return "Serviço ou rota não encontrada (HTTP 404)"
    else if httpCode = 429 then
        return "Limite de requisições excedido (HTTP 429)"
    else if httpCode >= 500 then
        return "Servidor temporariamente indisponível (HTTP " + httpCode.ToStr().Trim() + ")"
    else if httpCode = -28 or Instr(1, rLow, "timeout") > 0 or Instr(1, rLow, "timed out") > 0 then
        return "Tempo esgotado (timeout de conexão)"
    else if httpCode = -6 or Instr(1, rLow, "resolve") > 0 or Instr(1, rLow, "dns") > 0 or Instr(1, rLow, "host") > 0 then
        return "Erro de DNS ou sem acesso à internet"
    else if httpCode = -60 or httpCode = -51 or httpCode = -35 or Instr(1, rLow, "ssl") > 0 or Instr(1, rLow, "cert") > 0 or Instr(1, rLow, "tls") > 0 then
        return "Erro de certificado SSL/TLS"
    else if httpCode = -7 or Instr(1, rLow, "connect") > 0 then
        return "Não foi possível conectar ao servidor (erro de rede)"
    else if httpCode <= 0 then
        if reasonTxt <> invalid and reasonTxt.Trim() <> "" then
            return "Erro de rede: " + Left(BestCine_MaskTokens(reasonTxt.Trim()), 70)
        end if
        return "Sem resposta do servidor (verifique a conexão Wi-Fi)"
    end if
    return "Erro HTTP " + httpCode.ToStr().Trim()
end function

' ============================================================================
' CHANGELOG CARDS (REMOTE CONFIG OR BUILT-IN FALLBACK)
' ============================================================================
function BestCine_ParseVersionParts(verStr as String) as Object
    out = [0, 0, 0]
    if verStr = invalid or verStr.Trim() = "" then return out
    s = LCase(verStr.Trim())
    if Left(s, 1) = "v" then s = Mid(s, 2)
    dashIdx = Instr(1, s, "-")
    if dashIdx > 1 then s = Left(s, dashIdx - 1)
    parts = s.Split(".")
    lim = parts.Count()
    if lim > 3 then lim = 3
    for i = 0 to lim - 1
        out[i] = Int(Val(parts[i].Trim()))
    end for
    return out
end function

function BestCine_IsVersionNewer(remoteVer as String, currentVer as String) as Boolean
    if remoteVer = invalid or remoteVer.Trim() = "" then return false
    rParts = BestCine_ParseVersionParts(remoteVer)
    cParts = BestCine_ParseVersionParts(currentVer)
    for i = 0 to 2
        if rParts[i] > cParts[i] then return true
        if rParts[i] < cParts[i] then return false
    end for
    return false
end function

function BestCine_GetChangelogCards(cfg as Dynamic) as Object
    if type(cfg) = "roAssociativeArray" and type(cfg.changelog) = "roArray" and cfg.changelog.Count() > 0 then
        validCards = []
        for each card in cfg.changelog
            if type(card) = "roAssociativeArray" and card.version <> invalid and type(card.items) = "roArray" then
                validCards.Push(card)
            end if
        end for
        if validCards.Count() > 0 then
            topVer = validCards[0].version.ToStr()
            if not BestCine_IsVersionNewer(BestCine_GetAppVersion(), topVer) then
                return validCards
            end if
        end if
    end if

    return [
        {
            version: "v1.1.29",
            title: "Player Estável, Nova Estrutura de Séries & Filtros Rápidos",
            items: [
                "Novo player com barra real de carregamento, sondagem automática de formato (MP4/HLS/MKV) e troca inteligente apenas quando o buffer trava.",
                "Estrutura de Séries refeita com catálogos oficiais do BestCine (Destaques, Doramas, Animes, Crunchyroll, Discovery), barra de Temporadas ilimitadas e prévia de episódios.",
                "Filtros rápidos persistentes de fontes (Automático Roku, Dublado, Legendado, 1080p ou 4K) em Ajustes e na Ficha Técnica.",
                "Calibração automática de relógio via cabeçalho HTTP Date (evita erro 403), cliente BestCine-TV/1.1.20 e Jogos de Hoje ampliado para até 260 eventos.",
                "Aviso: algumas séries utilizam fontes via Torrent/P2P, método não suportado pelo sistema da Roku TV (o player agora informa esse motivo no OSD)."
            ]
        },
        {
            version: "v1.1.28",
            title: "Jogos de Hoje, Guia TV Organizado & Novidades",
            items: [
                "Aba Jogos de Hoje com Futebol, NBA, UFC / MMA, Fórmula 1, Tênis e NFL, ordenação inteligente e canais reais via FutebolnaTV e ESPN.",
                "Guia TV priorizando categorias Canais | do BestCine, removendo abas genéricas e mantendo fontes extras no final da régua.",
                "Buscas Recentes salvas na aba Busca e novo modal de Novidades em cards."
            ]
        },
        {
            version: "v1.1.27",
            title: "Ficha Técnica, Continuar Assistindo & Player Pro",
            items: [
                "Ficha técnica completa com nota IMDb/TMDB, elenco, similares, Continuar Assistindo, Pular Abertura e legendas OpenSubtitles (*)."
            ]
        }
    ]
end function

' ============================================================================
' AUTOMATIC CLOCK CALIBRATION VIA HTTP DATE HEADER (APK 1.1.20)
' ============================================================================
function BestCine_GetClockOffset() as Integer
    sec = CreateObject("roRegistrySection", "BestCineClock")
    if sec.Exists("offset_sec") then
        return Int(Val(sec.Read("offset_sec").Trim()))
    end if
    return 0
end function

sub BestCine_SaveClockOffset(offsetVal as Integer)
    sec = CreateObject("roRegistrySection", "BestCineClock")
    curVal = 0
    if sec.Exists("offset_sec") then curVal = Int(Val(sec.Read("offset_sec").Trim()))
    if offsetVal = curVal then return
    if offsetVal = 0 then
        sec.Delete("offset_sec")
    else
        sec.Write("offset_sec", offsetVal.ToStr().Trim())
    end if
    sec.Flush()
end sub

function BestCine_ParseHttpDateEpoch(dateHdr as String) as Integer
    if dateHdr = invalid or dateHdr.Trim() = "" then return 0
    rawParts = dateHdr.Trim().Split(" ")
    parts = []
    for each rp in rawParts
        t = rp.Trim()
        if t <> "" then parts.Push(t)
    end for
    if parts.Count() < 5 then return 0

    dayStr = parts[1]
    if Len(dayStr) = 1 then dayStr = "0" + dayStr
    monRaw = LCase(Left(parts[2], 3))
    monNum = ""
    if monRaw = "jan" then
        monNum = "01"
    else if monRaw = "feb" then
        monNum = "02"
    else if monRaw = "mar" then
        monNum = "03"
    else if monRaw = "apr" then
        monNum = "04"
    else if monRaw = "may" then
        monNum = "05"
    else if monRaw = "jun" then
        monNum = "06"
    else if monRaw = "jul" then
        monNum = "07"
    else if monRaw = "aug" then
        monNum = "08"
    else if monRaw = "sep" then
        monNum = "09"
    else if monRaw = "oct" then
        monNum = "10"
    else if monRaw = "nov" then
        monNum = "11"
    else if monRaw = "dec" then
        monNum = "12"
    end if
    if monNum = "" then return 0

    yrStr = parts[3]
    hmsStr = parts[4]
    if Len(yrStr) <> 4 or Len(hmsStr) < 8 then return 0

    isoStr = yrStr + "-" + monNum + "-" + dayStr + "T" + Left(hmsStr, 8) + "Z"
    dtSrv = CreateObject("roDateTime")
    dtSrv.FromISO8601String(isoStr)
    return dtSrv.AsSeconds()
end function

function BestCine_CalibrateClockFromHeaders(hdrs as Dynamic) as Boolean
    if type(hdrs) <> "roAssociativeArray" then return false
    dateStr = ""
    for each hk in hdrs
        if LCase(hk) = "date" then
            hv = hdrs[hk]
            if type(hv) = "roString" or type(hv) = "String" then
                dateStr = hv.Trim()
                exit for
            end if
        end if
    end for
    if dateStr = "" then return false

    srvEpoch = BestCine_ParseHttpDateEpoch(dateStr)
    if srvEpoch < 1700000000 then return false

    dtLoc = CreateObject("roDateTime")
    locEpoch = dtLoc.AsSeconds()
    diffSec = srvEpoch - locEpoch
    absDiff = diffSec
    if absDiff < 0 then absDiff = -absDiff

    oldOff = BestCine_GetClockOffset()
    if absDiff >= 25 and absDiff < 315360000 then
        delta = diffSec - oldOff
        if delta < 0 then delta = -delta
        if delta >= 15 then
            BestCine_SaveClockOffset(diffSec)
            return true
        end if
    else if absDiff < 15 and oldOff <> 0 then
        BestCine_SaveClockOffset(0)
        return true
    end if
    return false
end function

' ============================================================================
' PERSISTENT QUICK SOURCE FILTERS (APK 1.1.20)
' ============================================================================
function BestCine_GetSourceFilter() as String
    sec = CreateObject("roRegistrySection", "BestCinePrefs")
    if sec.Exists("source_filter") then
        mVal = LCase(sec.Read("source_filter").Trim())
        if mVal = "auto" or mVal = "dublado" or mVal = "legendado" or mVal = "1080p" or mVal = "4k" then
            return mVal
        end if
    end if
    return "auto"
end function

sub BestCine_SaveSourceFilter(modeStr as String)
    clean = LCase(modeStr.Trim())
    if clean <> "auto" and clean <> "dublado" and clean <> "legendado" and clean <> "1080p" and clean <> "4k" then
        clean = "auto"
    end if
    sec = CreateObject("roRegistrySection", "BestCinePrefs")
    sec.Write("source_filter", clean)
    sec.Flush()
end sub

function BestCine_GetSourceFilterLabel(modeStr as String) as String
    mLow = LCase(modeStr.Trim())
    if mLow = "dublado" then return "Dublado / PT-BR"
    if mLow = "legendado" then return "Legendado"
    if mLow = "1080p" then return "Preferir 1080p"
    if mLow = "4k" then return "Preferir 4K"
    return "Automático (Roku)"
end function

function BestCine_CycleSourceFilter() as String
    curMode = BestCine_GetSourceFilter()
    nxtMode = "auto"
    if curMode = "auto" then
        nxtMode = "dublado"
    else if curMode = "dublado" then
        nxtMode = "legendado"
    else if curMode = "legendado" then
        nxtMode = "1080p"
    else if curMode = "1080p" then
        nxtMode = "4k"
    else
        nxtMode = "auto"
    end if
    BestCine_SaveSourceFilter(nxtMode)
    return nxtMode
end function
