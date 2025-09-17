FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def is_happy(n):\n\
    memory = set()\n\
    while n != 1 and n not in memory:\n\
        memory.add(n)\n\
        sum_val = 0\n\
        temp = n\n\
        while temp > 0:\n\
            digit = temp % 10\n\
            sum_val += digit**2\n\
            temp //= 10\n\
        n = sum_val\n\
    return n == 1\n\
\n\
print(is_happy(19))\n\
print(is_happy(2))\n\
"]