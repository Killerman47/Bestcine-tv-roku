' ============================================================================
' BestCine TV v1.1.17 - Session Registry & Exact HMAC-SHA256 Request Signing
' ============================================================================

function BestCine_GetBaseUrl() as String
    sec = CreateObject("roRegistrySection", "BestCineAuth")
    if sec.Exists("base_url") then
        u = sec.Read("base_url").Trim()
        if u <> "" then return u
    end if
    return "https://bestcine.dpdns.org"
end function

sub BestCine_SaveBaseUrl(url as String)
    clean = url.Trim()
    if clean = "" then clean = "https://bestcine.dpdns.org"
    while Right(clean, 1) = "/"
        clean = Left(clean, Len(clean) - 1)
    end while
    sec = CreateObject("roRegistrySection", "BestCineAuth")
    sec.Write("base_url", clean)
    sec.Flush()
end sub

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

' Exact signing routine reverse-engineered from BestCineTV Android libmain.so:
' Signs any URL containing "/bestcine-tv/" or "/bestcine-vod/" and a token segment ("/bc_..." or "/<token>/...").
' Message format: "<token>|<path_from_token_without_query>|<unix_ts>"
sub BestCine_SignUrlIfNeeded(urlTransfer as Object, fullUrl as String, fallbackToken as String)
    if Instr(1, fullUrl, "/bestcine-tv/") = 0 and Instr(1, fullUrl, "/bestcine-vod/") = 0 then
        return
    end if

    ' Locate "/bc_" first (exact match to official client), otherwise "/<fallbackToken>/"
    segPos = Instr(1, fullUrl, "/bc_")
    if segPos = 0 and fallbackToken <> "" then
        segPos = Instr(1, fullUrl, "/" + fallbackToken + "/")
    end if
    if segPos = 0 then return

    pathFromToken = Mid(fullUrl, segPos)
    ' Strip query string if present (strchr(..., '?'))
    qPos = Instr(1, pathFromToken, "?")
    if qPos > 0 then
        pathFromToken = Left(pathFromToken, qPos - 1)
    end if

    ' Extract token between leading "/" and next "/"
    afterSlash = Mid(pathFromToken, 2)
    nextSlash = Instr(1, afterSlash, "/")
    if nextSlash <= 1 then return
    tok = Left(afterSlash, nextSlash - 1)

    dt = CreateObject("roDateTime")
    ts = dt.AsSeconds().ToStr().Trim()

    urlTransfer.AddHeader("X-BestCine-Client", "BestCine-TV/1.1.17")
    urlTransfer.AddHeader("X-BestCine-Ts", ts)

    hmac = CreateObject("roHMAC")
    keyBa = CreateObject("roByteArray")
    keyBa.FromAsciiString("5536ff631db93e9742a66b764c6fbe195e1b3ed02afd4420ae1432d7240cd164")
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

function BestCine_GetTmdbKey() as String
    return "01926d2187b6a5d861eefc750e9df3e3"
end function
