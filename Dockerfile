FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
    check = set()\n\
    while n != 1:\n\
        if n in check:\n\
            return False\n\
        check.add(n)\n\
        sum_val = 0\n\
        temp_n = n\n\
        while temp_n > 0:\n\
            last = temp_n % 10\n\
            sum_val += last ** 2\n\
            temp_n //= 10\n\
        n = sum_val\n\
    return True\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\
"]