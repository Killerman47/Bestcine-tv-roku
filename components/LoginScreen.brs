sub init()
    m.qrMatrixGroup = m.top.findNode("qrMatrixGroup")
    m.displayCodeLbl = m.top.findNode("displayCodeLbl")
    m.verifyUrlLbl = m.top.findNode("verifyUrlLbl")
    m.statusLbl = m.top.findNode("statusLbl")
    m.statusDot = m.top.findNode("statusDot")
    m.serverHintLbl = m.top.findNode("serverHintLbl")

    m.btnRefreshBg = m.top.findNode("btnRefreshBg")
    m.btnRefreshTxt = m.top.findNode("btnRefreshTxt")
    m.btnManualBg = m.top.findNode("btnManualBg")
    m.btnManualTxt = m.top.findNode("btnManualTxt")
    m.btnServerBg = m.top.findNode("btnServerBg")
    m.btnServerTxt = m.top.findNode("btnServerTxt")

    m.pollTimer = m.top.findNode("pollTimer")
    m.pollTimer.ObserveField("fire", "onPollTimer")

    m.focusedBtn = 0
    m.deviceCode = ""
    m.isPolling = false
    updateButtonFocus()

    m.top.ObserveField("visible", "onVisibleChanged")
    if m.top.visible then
        startQrSession()
    end if
end sub

sub onVisibleChanged()
    if m.top.visible then
        startQrSession()
    else
        m.pollTimer.control = "stop"
        m.isPolling = false
    end if
end sub

sub updateButtonFocus()
    bgs = [m.btnRefreshBg, m.btnManualBg, m.btnServerBg]
    txts = [m.btnRefreshTxt, m.btnManualTxt, m.btnServerTxt]
    for i = 0 to 2
        if i = m.focusedBtn then
            bgs[i].color = "#1D63FF"
            txts[i].color = "#FFFFFF"
        else
            bgs[i].color = "#131F42"
            txts[i].color = "#B4C2E0"
        end if
    end for
end sub

sub startQrSession()
    m.pollTimer.control = "stop"
    m.isPolling = false
    m.deviceCode = ""

    base = BestCine_GetBaseUrl()
    m.serverHintLbl.text = "Servidor ativo: " + base
    m.verifyUrlLbl.text = "Ou acesse no navegador: " + base + "/tv"
    m.displayCodeLbl.text = "GERANDO..."
    m.statusLbl.text = "Gerando QR Code do BestCine, aguarde..."
    m.statusDot.color = "#1D63FF"

    renderQrCode(base + "/tv")

    m.initTask = CreateObject("roSGNode", "ApiTask")
    m.initTask.baseUrl = base
    m.initTask.action = "init_qr"
    m.initTask.ObserveField("result", "onInitQrResult")
    m.initTask.control = "RUN"
end sub

sub onInitQrResult()
    res = m.initTask.result
    if res = invalid then return

    if res.ok = true then
        m.deviceCode = res.device_code
        m.displayCodeLbl.text = res.display_code
        m.verifyUrlLbl.text = "Ou acesse: " + res.verify_url
        m.statusLbl.text = "Aguardando autorização no celular..."
        m.statusDot.color = "#22C55E"

        renderQrCode(res.verify_url)

        m.isPolling = true
        m.pollTimer.control = "start"
    else
        m.displayCodeLbl.text = "ERRO"
        m.statusLbl.text = res.error
        m.statusDot.color = "#EF4444"
    end if
end sub

sub onPollTimer()
    if not m.isPolling or m.deviceCode = "" then return

    m.pollTask = CreateObject("roSGNode", "ApiTask")
    m.pollTask.baseUrl = BestCine_GetBaseUrl()
    m.pollTask.deviceCode = m.deviceCode
    m.pollTask.action = "poll_qr"
    m.pollTask.ObserveField("result", "onPollResult")
    m.pollTask.control = "RUN"
end sub

sub onPollResult()
    res = m.pollTask.result
    if res = invalid then return

    if res.status = "approved" then
        m.isPolling = false
        m.pollTimer.control = "stop"
        m.statusDot.color = "#22C55E"
        m.statusLbl.text = "Autorizado! Carregando catálogos BestCine..."
        m.top.loginSuccess = res.session
    else if res.status = "expired" or res.status = "banned" or res.status = "error" then
        m.isPolling = false
        m.pollTimer.control = "stop"
        m.statusDot.color = "#EF4444"
        m.statusLbl.text = res.error
    end if
end sub

sub renderQrCode(urlText as String)
    while m.qrMatrixGroup.GetChildCount() > 0
        m.qrMatrixGroup.RemoveChildIndex(0)
    end while

    qr = BestCine_BuildQrMatrix(urlText)
    if qr = invalid then return

    sz = qr.size
    mods = qr.modules
    px = Int(380 / sz)
    offset = Int((380 - (px * sz)) / 2)

    for r = 0 to sz - 1
        row = mods[r]
        for c = 0 to sz - 1
            if row[c] = 1 then
                rect = CreateObject("roSGNode", "Rectangle")
                rect.width = px
                rect.height = px
                rect.color = "#080F22"
                rect.translation = [offset + c * px, offset + r * px]
                m.qrMatrixGroup.AppendChild(rect)
            end if
        end for
    end for
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false

    if key = "left" then
        if m.focusedBtn > 0 then
            m.focusedBtn = m.focusedBtn - 1
            updateButtonFocus()
        end if
        return true
    else if key = "right" then
        if m.focusedBtn < 2 then
            m.focusedBtn = m.focusedBtn + 1
            updateButtonFocus()
        end if
        return true
    else if key = "OK" then
        if m.focusedBtn = 0 then
            startQrSession()
        else if m.focusedBtn = 1 then
            m.top.requestManualToken = true
        else if m.focusedBtn = 2 then
            m.top.requestServerEdit = true
        end if
        return true
    end if

    return false
end function
