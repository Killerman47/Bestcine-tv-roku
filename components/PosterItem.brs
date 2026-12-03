sub init()
    m.focusBorder = m.top.findNode("focusBorder")
    m.cardBg = m.top.findNode("cardBg")
    m.artStage = m.top.findNode("artStage")
    m.posterImg = m.top.findNode("posterImg")
    m.titleLbl = m.top.findNode("titleLbl")
    m.subLbl = m.top.findNode("subLbl")
    m.liveBadge = m.top.findNode("liveBadge")
end sub

sub onSizeChanged()
    applyLayout()
end sub

sub applyLayout()
    w = m.top.width
    h = m.top.height
    if w <= 0 then w = 310
    if h <= 0 then h = 210

    m.focusBorder.width = w
    m.focusBorder.height = h
    m.cardBg.width = w - 6
    m.cardBg.height = h - 6

    artH = h - 58
    if artH < 90 then artH = 90
    m.artStage.width = w - 6
    m.artStage.height = artH

    isSportCard = false
    isLiveCard = true
    if m.top.itemContent <> invalid then
        if m.top.itemContent.HasField("mediaType") and m.top.itemContent.mediaType = "sport" then
            isSportCard = true
        end if
        if m.top.itemContent.live = false then
            isLiveCard = false
        end if
    end if

    if isSportCard then
        m.posterImg.translation = [3, 3]
        m.posterImg.width = w - 6
        m.posterImg.height = artH
        m.posterImg.loadWidth = 320
        m.posterImg.loadHeight = 180
        m.posterImg.loadDisplayMode = "scaleToZoom"
        m.posterImg.loadingBitmapUri = "pkg:/images/sport_futebol.png"
        m.posterImg.failedBitmapUri = "pkg:/images/sport_futebol.png"
    else if isLiveCard then
        m.posterImg.translation = [16, 12]
        m.posterImg.width = w - 32
        m.posterImg.height = artH - 18
        m.posterImg.loadWidth = 300
        m.posterImg.loadHeight = 160
        m.posterImg.loadDisplayMode = "scaleToFit"
        m.posterImg.loadingBitmapUri = "pkg:/images/fallback_channel.png"
        m.posterImg.failedBitmapUri = "pkg:/images/fallback_channel.png"
    else
        m.posterImg.translation = [3, 3]
        m.posterImg.width = w - 6
        m.posterImg.height = artH
        if h > w then
            m.posterImg.loadDisplayMode = "scaleToZoom"
        else
            m.posterImg.loadDisplayMode = "scaleToFit"
        end if
        m.posterImg.loadWidth = 240
        m.posterImg.loadHeight = 360
        m.posterImg.loadingBitmapUri = "pkg:/images/fallback_poster.png"
        m.posterImg.failedBitmapUri = "pkg:/images/fallback_poster.png"
    end if

    m.titleLbl.translation = [12, artH + 8]
    m.titleLbl.width = w - 24
    m.subLbl.translation = [12, artH + 33]
    m.subLbl.width = w - 24
end sub

sub onContentChanged()
    c = m.top.itemContent
    if c = invalid then return
    applyLayout()
    m.titleLbl.text = c.title
    if c.shortDescriptionLine1 <> invalid then
        m.subLbl.text = c.shortDescriptionLine1
    else
        m.subLbl.text = ""
    end if

    if c.live = true then
        m.liveBadge.visible = true
        if c.hdPosterUrl <> invalid and c.hdPosterUrl <> "" then
            m.posterImg.uri = c.hdPosterUrl
        else
            m.posterImg.uri = "pkg:/images/fallback_channel.png"
        end if
    else
        m.liveBadge.visible = false
        if c.hdPosterUrl <> invalid and c.hdPosterUrl <> "" then
            m.posterImg.uri = c.hdPosterUrl
        else
            m.posterImg.uri = "pkg:/images/fallback_poster.png"
        end if
    end if
end sub

sub onFocusChanged()
    m.focusBorder.opacity = m.top.focusPercent
end sub
