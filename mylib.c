long sys_write(int fd, const char *buf, unsigned long count)
{
    long ret;
    asm volatile(
        "syscall"
        : "=a"(ret)
        : "a"(1), "D"(fd), "S"(buf), "d"(count)
        : "rcx", "r11", "memory");
    return ret;
}

// Our custom print function

void my_print(const char *str)
{
    unsigned long len = 0;
    while (str[len])
        len++;
    sys_write(1, str, len);
}