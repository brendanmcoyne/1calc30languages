// ARITHMETIC

def ADD(x, y) {
    return x + y
}

def SUB(x, y) {
    return x - y
}

def MUL(x, y) {
    return x * y
}

def DIV(x, y) {
    return x / y
}

def MOD(x, y) {
    inc = x;
    while (inc >= y) {
        inc = inc - y;
    }
    return inc
}

def EXP(x, y) {
    result = 1;
    for (int i = 0; i < y; i++) {
        result = result * x;
    }
    return result;
}

// BOOLEAN

def AND(x,y) {
    return x & y;
}

def OR(x,y) {
    return x | y;
}
    
def NOT(x) {
    return !x;
}
    
def NAND(x,y) {
    return !(x & y);
}

def XOR(x,y) {
    return (x & !y) | (!x & y);
}

def NOR(x,y) {
    return !x & !y;
}

def XNOR(x,y) {
    return (x & y) | (!x & !y);
}

// CONVERSIONS

def BIN_TO_DEC(x) {
    val = 1;
    stringval = x.toString();
    int leng = stringval.length();

    result = 0;

    while (leng > 0) {
        if (stringval.charAt(leng - 1) == "1") {
            result = result + val;
        } else {
            result = result + 0;
        }
        val = val * 2;
        leng = leng - 1;
    }
    return result;
}

def DEC_TO_BIN(x) {
    if (x <= 0) {
        return 0;
    }

    result = "";
    val = x;

    while (val > 0) {
        if (val % 2 == 1) {
            result = "1" + result;
        } else {
            result = "0" + result;
        }
        val = (val / 2).toInteger();
    }
    return result.toInteger();
}

def DEC_TO_HEX(x) {
    String result = "0x";
    int inc = 1;

    while (x >= (16 ** inc)) {
        inc = inc + 1;
    }

    while (inc > 0) {
        int val = x.intdiv(16 ** (inc - 1));

        if (val > 9) {
            if (val == 10) {
                result = result + "A";
            } else if (val == 11) {
                result = result + "B";
            } else if (val == 12) {
                result = result + "C";
            } else if (val == 13) {
                result = result + "D";
            } else if (val == 14) {
                result = result + "E";
            } else if (val == 15) {
                result = result + "F";
            }
        } else {
            result = result + val.toString();
        }

        x = x - ((16 ** (inc - 1)) * val).toInteger();
        inc = inc - 1;
    }

    return result;
}

println(DEC_TO_HEX(258))
