' ============================================================================
' BestCine TV v1.1.23 - Session Registry, Remote GitHub Config & HMAC Signing
' ============================================================================

function BestCine_GetAppVersion() as String
    return "v1.1.23"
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

function BestCine_GetClientVersion() as String
    cfg = BestCine_GetRemoteConfig()
    if cfg.client_version <> invalid and type(cfg.client_version) = "roString" and cfg.client_version.Trim() <> "" then
        return cfg.client_version.Trim()
    end if
    return "1.1.17"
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
        newFavs.Push({
            id: item.id,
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
