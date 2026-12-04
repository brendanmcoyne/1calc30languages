// ARITHMETIC

let ADD (x: float) (y: float) =
    x + y

let SUB (x: float) (y: float) =
    x - y

let MUL (x: float) (y: float) =
    x * y

let DIV (x: float) (y: float) =
    x / y

let MOD (x: int32) (y: int32) =
    let mutable inc: int32 = x
    while inc >= y do
        inc <- inc - y
    inc

let EXP (x: int32) (y: int32) =
    let mutable result: int32 = 1
    for _ in 1 .. y do
        result <- result * x
    result

// BOOLEAN

let AND (x: bool) (y: bool) =
    x && y

let OR (x: bool) (y: bool) =
    x || y

let NOT (x: bool) =
    not x

let NAND (x: bool) (y: bool) =
    not (x && y)

let XOR (x: bool) (y: bool) =
    (not x && y) || (x && not y)

let NOR (x: bool) (y: bool) =
    not x && not y

let XNOR (x: bool) (y: bool) =
    x && y || (not x && not y)

// CONVERSIONS

let BIN_TO_DEC (x: int) = 
    let mutable incval: int32 = 1
    let stringval: string = string x
    let mutable leng: int32 = stringval.Length
    let mutable result: int32 = 0

    while leng > 0 do
        if stringval.[leng - 1] = '1' then
            result <- result + incval
        incval <- incval * 2
        leng <- leng - 1
    result

let DEC_TO_BIN (x: int) = 
    if x <= 0 then
        0
    else
    
    let mutable result: string = ""
    let mutable incval: int32 = x

    while incval > 0 do
        if incval % 2 = 1 then
            result <- "1" + result
        else
            result <- "0" + result
        incval <- incval / 2

    int result

let DEC_TO_HEX (x: int) = 
    let mutable mutx: int = x
    let mutable result: string = "0x"
    let mutable incval: int32 = 1

    while x >= pown 16 incval do
        incval <- incval + 1

    let mutable hexval: int32 = 0

    while incval > 0 do
        hexval <- mutx / pown 16 (incval - 1)

        if hexval > 9 then
            if hexval = 10 then
                result <- result + "A"
            elif hexval = 11 then
                result <- result + "B"
            elif hexval = 12 then
                result <- result + "C"
            elif hexval = 13 then
                result <- result + "D"
            elif hexval = 14 then
                result <- result + "E"
            elif hexval = 15 then
                result <- result + "F"
        else
            result <- result + (string hexval)

        mutx <- mutx - (pown 16 ( incval - 1) * hexval)
        incval <- incval - 1
    result

printfn "%s" (DEC_TO_HEX 258)