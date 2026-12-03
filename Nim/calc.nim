import std/strutils
import std/math

##### ARITHMETIC #####

proc ADD(x: int, y: int): int =
    return x + y

proc SUB(x: int, y: int): int =
    return x - y

proc MUL(x: int, y: int): int =
    return x * y

proc DIV(x: int, y: int): float64 =
    return float64(x / y)

proc MOD(x: int, y: int): int =
    var incval = x
    while incval >= y:
        incval = incval - y
    return incval

proc EXP(x: int, y: int): int =
    result = 1
    for _ in 1..y:
        result = result * x
    return result

##### BOOLEAN #####

proc AND(x: bool, y: bool): bool =
    return x and y

proc OR(x: bool, y: bool): bool =
    return x or y
    
proc NOT(x: bool): bool =
    return not x
    
proc NAND(x: bool, y: bool): bool =
    return not (x and y)

proc XOR(x: bool, y: bool): bool =
    return (x and not y) or (not x and y)

proc NOR(x: bool, y: bool): bool =
    return not x and not y

proc XNOR(x: bool, y: bool): bool =
    return (x and y) or (not x and not y)

##### CONVERSIONS #####

proc BIN_TO_DEC(x: int): int =
    var val = 1
    var stringval = $x
    var leng = len(stringval) - 1

    result = 0

    while (leng >= 0):
        if stringval[leng] == '1':
            result = result + val
        val = val + val
        leng -= 1

    return result

proc DEC_TO_BIN(x: int): int =
    if x <= 0:
        return 0
    
    var res = ""
    var val = x
    
    while val > 0:
        if val mod 2 == 1:
            res = "1" & res
        else:
            res = "0" & res
        val = int(val / 2)

    return parseInt(res)

proc DEC_TO_HEX(x: int): string = 
    result = "0x"
    var incval = 1
    var subval = x

    while (subval >= 16 ^ incval):
        incval = incval + 1

    while (incval > 0):
        var val = int(subval / (int(16) ^ (incval - 1)))

        if val > 9:
            if val == 10:
                result = result & "A"
            elif val == 11:
                result = result & "B"
            elif val == 12:
                result = result & "C"
            elif val == 13:
                result = result & "D" 
            elif val == 14:
                result = result & "E"
            elif val == 15:
                result = result & "F"
        else:
            result = result & $val

        subval = subval - ((16 ^ (incval - 1)) * val)
        incval = incval - 1
    return result

echo DEC_TO_HEX(258)