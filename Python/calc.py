##### ARITHMETIC #####

def ADD(x, y):
    return x + y

def SUB(x, y):
    return x - y

def MUL(x, y):
    return x * y

def DIV(x, y):
    return x / y

def MOD(x, y):
    inc = x
    while inc >= y:
        inc = inc - y
    return inc

def EXP(x, y):
    result = 1
    for _ in range(0,y):
        result = result * x
    return result

##### BOOLEAN #####

def AND(x,y):
    return x and y

def OR(x,y):
    return x or y
    
def NOT(x):
    return not x
    
def NAND(x,y):
    return not (x and y)

def XOR(x,y):
    return (x and not y) or (not x and y)

def NOR(x,y):
    return not x and not y

def XNOR(x,y):
    return (x and y) or (not x and not y)

##### CONVERSIONS #####

def BIN_TO_DEC(x):
    val = 1
    stringval = str(x)
    leng = len(stringval) - 1

    result = 0

    while (leng >= 0):
        if stringval[leng] == "1":
            result = result + val
        val = val + val
        leng -= 1

    return result

def DEC_TO_BIN(x):
    if x <= 0:
        return 0
    
    result = ""
    val = x
    
    while val > 0:
        if val % 2 == 1:
            result = "1" + result
        else:
            result = "0" + result
        val = val // 2

    return int(result)  

def DEC_TO_HEX(x):
    result = "0x"
    inc = 1

    while (x >= 16**inc):
        inc = inc + 1

    while (inc > 0):
        val = x // (16**(inc-1))

        if val > 9:
            if val == 10:
                result = result + "A"
            elif val == 11:
                result = result + "B"
            elif val == 12:
                result = result + "C"
            elif val == 13:
                result = result + "D" 
            elif val == 14:
                result = result + "E"
            elif val == 15:
                result = result + "F"
        else:
            result = result + str(val)

        x = x - ((16**(inc-1))*val)
        inc = inc - 1
    return result

print(EXP(7, 2))