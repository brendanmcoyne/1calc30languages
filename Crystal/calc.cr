##### ARITHMETIC #####

def add(x, y)
    return x + y
end

def sub(x, y)
    return x - y
end

def mul(x, y)
    return x * y
end

def div(x, y)
    return x / y
end

def mod(x, y)
    inc = x
    while inc > y 
        inc = inc - y
    end
    inc
end 

def exp(x, y)
    result = 1
    (1..y).each do |i|
        result = result * x
    end
    result
end

##### BOOLEAN #####

def and(x, y)
    x & y
end

def or(x, y)
    x | y
end

def nand(x, y)
    !(x & y)
end

def nor(x, y)
    !x & !y
end

def xor(x, y)
    (!x & y) | (x & !y)
end

def xnor(x, y)
    (!x & !y) | (x & y)
end

def not(x)
    !x
end

##### CONVERSIONS #####

def bin_to_dec(x)
    val = 1
    stringval = x.to_s
    leng = stringval.size
    result = 0

    while leng > 0
        if stringval[leng - 1] == '1'
            result = result + val
        else 
            result = result + 0
        end

        leng = leng - 1
        val = val * 2
    end

    result
end

def dec_to_bin(x)
    if x <= 0
        return 0
    end

    result = ""
    val = x

    while val > 0
        if val % 2 == 1
            result = '1' + result
        else 
            result = '0' + result
        end
        val = (val / 2).to_i
    end

    num = result.to_i
end

def dec_to_hex(x)
    result = "0x"
    inc = 1

    while x >= (16 ** inc)
        inc = inc + 1
    end

    while inc > 0
        val = (x / (16 ** (inc - 1))).to_i

        if val > 9
            if val == 10
                result = result + "A"
            elsif val == 11
                result = result + "B"
            elsif val == 12
                result = result + "C"
            elsif val == 13
                result = result + "D"
            elsif val == 14
                result = result + "E"
            elsif val == 15
                result = result + "F"
            end
        else
            result = result + val.to_s
        end

        x = x - ((16 ** (inc - 1)).to_i * val)
        inc = inc - 1;
    end
    result
end

puts dec_to_hex()