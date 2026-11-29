' ============================================================================
' BestCine TV - Native Pure-BrightScript QR Code Generator (Versions 1 to 4)
' ============================================================================

function BestCine_BuildQrMatrix(text as String) as Object
    bytes = []
    ba = CreateObject("roByteArray")
    ba.FromAsciiString(text)
    for i = 0 to ba.Count() - 1
        bytes.Push(ba[i])
    end for

    n = bytes.Count()
    version = 0
    dataCap = 0
    eccLen = 0
    if n <= 17 then
        version = 1
        dataCap = 19
        eccLen = 7
    else if n <= 32 then
        version = 2
        dataCap = 34
        eccLen = 10
    else if n <= 53 then
        version = 3
        dataCap = 55
        eccLen = 15
    else if n <= 78 then
        version = 4
        dataCap = 80
        eccLen = 20
    else
        return invalid
    end if

    size = 17 + version * 4

    bits = []
    BestCine_PushBits(bits, 4, 4)
    BestCine_PushBits(bits, n, 8)
    for each b in bytes
        BestCine_PushBits(bits, b, 8)
    end for

    maxBits = dataCap * 8
    termLen = 4
    if maxBits - bits.Count() < 4 then termLen = maxBits - bits.Count()
    for i = 1 to termLen
        bits.Push(0)
    end for
    while (bits.Count() mod 8) <> 0
        bits.Push(0)
    end while

    dataCodewords = []
    for i = 0 to bits.Count() - 1 step 8
        cw = 0
        for j = 0 to 7
            cw = (cw * 2) + bits[i + j]
        end for
        dataCodewords.Push(cw)
    end for

    padBytes = [236, 17]
    padIdx = 0
    while dataCodewords.Count() < dataCap
        dataCodewords.Push(padBytes[padIdx])
        padIdx = 1 - padIdx
    end while

    eccCodewords = BestCine_RsEncode(dataCodewords, eccLen)
    allCodewords = []
    for each cw in dataCodewords
        allCodewords.Push(cw)
    end for
    for each cw in eccCodewords
        allCodewords.Push(cw)
    end for

    grid = []
    isFunc = []
    for r = 0 to size - 1
        row = []
        frow = []
        for c = 0 to size - 1
            row.Push(0)
            frow.Push(false)
        end for
        grid.Push(row)
        isFunc.Push(frow)
    end for

    BestCine_PlaceFinder(grid, isFunc, size, 0, 0)
    BestCine_PlaceFinder(grid, isFunc, size, 0, size - 7)
    BestCine_PlaceFinder(grid, isFunc, size, size - 7, 0)

    if version >= 2 then
        ac = size - 7
        for dr = -2 to 2
            for dc = -2 to 2
                rr = ac + dr
                cc = ac + dc
                isFunc[rr][cc] = true
                if Abs(dr) = 2 or Abs(dc) = 2 or (dr = 0 and dc = 0) then
                    grid[rr][cc] = 1
                else
                    grid[rr][cc] = 0
                end if
            end for
        end for
    end if

    for i = 8 to size - 9
        bitVal = 0
        if (i mod 2) = 0 then bitVal = 1
        if not isFunc[6][i] then
            grid[6][i] = bitVal
            isFunc[6][i] = true
        end if
        if not isFunc[i][6] then
            grid[i][6] = bitVal
            isFunc[i][6] = true
        end if
    end for

    grid[size - 8][8] = 1
    isFunc[size - 8][8] = true
    for i = 0 to 8
        if i <> 6 then
            isFunc[8][i] = true
            isFunc[i][8] = true
        end if
    end for
    for i = 0 to 7
        isFunc[8][size - 1 - i] = true
        if i < 7 then isFunc[size - 1 - i][8] = true
    end for

    totalBits = allCodewords.Count() * 8
    bitIdx = 0
    col = size - 1
    upward = true
    while col > 0
        if col = 6 then col = col - 1
        for stepIdx = 0 to size - 1
            r = stepIdx
            if upward then r = size - 1 - stepIdx
            for dx = 0 to 1
                c = col - dx
                if not isFunc[r][c] then
                    bVal = 0
                    if bitIdx < totalBits then
                        cw = allCodewords[Int(bitIdx / 8)]
                        shift = 7 - (bitIdx mod 8)
                        bVal = (Int(cw / (2 ^ shift))) mod 2
                        bitIdx = bitIdx + 1
                    end if
                    if ((r + c) mod 2) = 0 then
                        bVal = 1 - bVal
                    end if
                    grid[r][c] = bVal
                end if
            end for
        end for
        upward = not upward
        col = col - 2
    end while

    fmtBits = [1, 1, 1, 0, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0]
    for i = 0 to 5
        grid[8][i] = fmtBits[i]
    end for
    grid[8][7] = fmtBits[6]
    grid[8][8] = fmtBits[7]
    grid[7][8] = fmtBits[8]
    for i = 0 to 5
        grid[5 - i][8] = fmtBits[9 + i]
    end for

    for i = 0 to 6
        grid[size - 1 - i][8] = fmtBits[i]
    end for
    for i = 0 to 7
        grid[8][size - 8 + i] = fmtBits[7 + i]
    end for

    return { size: size, modules: grid }
end function

sub BestCine_PushBits(bits as Object, val as Integer, count as Integer)
    for i = count - 1 to 0 step -1
        b = (Int(val / (2 ^ i))) mod 2
        bits.Push(b)
    end for
end sub

sub BestCine_PlaceFinder(grid as Object, isFunc as Object, size as Integer, topR as Integer, leftC as Integer)
    for dr = -1 to 7
        for dc = -1 to 7
            r = topR + dr
            c = leftC + dc
            if r >= 0 and r < size and c >= 0 and c < size then
                isFunc[r][c] = true
                if dr >= 0 and dr <= 6 and dc >= 0 and dc <= 6 then
                    if dr = 0 or dr = 6 or dc = 0 or dc = 6 or (dr >= 2 and dr <= 4 and dc >= 2 and dc <= 4) then
                        grid[r][c] = 1
                    else
                        grid[r][c] = 0
                    end if
                else
                    grid[r][c] = 0
                end if
            end if
        end for
    end for
end sub

function BestCine_RsEncode(data as Object, nsym as Integer) as Object
    gfExp = CreateObject("roArray", 512, false)
    gfLog = CreateObject("roArray", 256, false)
    for i = 0 to 511 : gfExp[i] = 0 : end for
    for i = 0 to 255 : gfLog[i] = 0 : end for

    x = 1
    for i = 0 to 254
        gfExp[i] = x
        gfLog[x] = i
        x = x * 2
        if x >= 256 then
            x = BestCine_BitXor(x, 285)
        end if
    end for
    for i = 255 to 511
        gfExp[i] = gfExp[i - 255]
    end for

    gen = [1]
    for i = 0 to nsym - 1
        nextGen = CreateObject("roArray", gen.Count() + 1, false)
        for k = 0 to gen.Count() : nextGen[k] = 0 : end for
        factor = gfExp[i]
        for j = 0 to gen.Count() - 1
            nextGen[j] = BestCine_BitXor(nextGen[j], gen[j])
            prod = 0
            if gen[j] <> 0 and factor <> 0 then
                prod = gfExp[gfLog[gen[j]] + gfLog[factor]]
            end if
            nextGen[j + 1] = BestCine_BitXor(nextGen[j + 1], prod)
        end for
        gen = nextGen
    end for

    remArr = CreateObject("roArray", data.Count() + nsym, false)
    for i = 0 to data.Count() - 1 : remArr[i] = data[i] : end for
    for i = data.Count() to data.Count() + nsym - 1 : remArr[i] = 0 : end for

    for i = 0 to data.Count() - 1
        coef = remArr[i]
        if coef <> 0 then
            for j = 1 to gen.Count() - 1
                prod = 0
                if gen[j] <> 0 then
                    prod = gfExp[gfLog[gen[j]] + gfLog[coef]]
                end if
                remArr[i + j] = BestCine_BitXor(remArr[i + j], prod)
            end for
        end if
    end for

    out = []
    for i = data.Count() to data.Count() + nsym - 1
        out.Push(remArr[i])
    end for
    return out
end function

function BestCine_BitXor(a as Integer, b as Integer) as Integer
    res = 0
    bitVal = 1
    aa = a
    bb = b
    while aa > 0 or bb > 0
        ba = aa mod 2
        bb2 = bb mod 2
        if ba <> bb2 then res = res + bitVal
        aa = Int(aa / 2)
        bb = Int(bb / 2)
        bitVal = bitVal * 2
    end while
    return res
end function
