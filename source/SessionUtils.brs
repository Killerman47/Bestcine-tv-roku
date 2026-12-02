' ============================================================================
' BestCine TV v1.1.27 - Registry, Remote Config, Watch Progress, Add-ons & HMAC
' ============================================================================

function BestCine_GetAppVersion() as String
    return "v1.1.27"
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

' Updated to official APK v1.1.18 client_version
function BestCine_GetClientVersion() as String
    cfg = BestCine_GetRemoteConfig()
    if cfg.client_version <> invalid and type(cfg.client_version) = "roString" and cfg.client_version.Trim() <> "" then
        return cfg.client_version.Trim()
    end if
    return "1.1.18"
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
    ts = dt.AsSeconds().ToStr().Trim()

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
