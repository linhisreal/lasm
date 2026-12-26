#include <arpa/inet.h>
#include <errno.h>
#include <fcntl.h>
#include <netdb.h>
#include <poll.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/epoll.h>
#include <sys/socket.h>
#include <sys/wait.h>
#include <unistd.h>

static int reach(const char *name, const char *port)
{
    struct addrinfo hints = { .ai_socktype = SOCK_STREAM }, *found;
    int bad = getaddrinfo(name, port, &hints, &found);
    if (bad) {
        printf("%s: %s\n", name, gai_strerror(bad));
        return -1;
    }
    int fd = socket(found->ai_family, found->ai_socktype, found->ai_protocol);
    if (connect(fd, found->ai_addr, found->ai_addrlen)) {
        printf("%s: %s\n", name, strerror(errno));
        close(fd);
        fd = -1;
    }
    freeaddrinfo(found);
    return fd;
}
static void show(int fd)
{
    char some[100];
    for (long n; (n = read(fd, some, sizeof some)) > 0;)
        fwrite(some, 1, n, stdout);
    close(fd);
}

int main(void)
{
    setvbuf(stdout, 0, _IONBF, 0);
    int fd = reach("echo.test", "7");
    char text[100], name[100];
    send(fd, "hello", 5, 0);
    printf("%.*s\n", (int)recv(fd, text, 100, 0), text);
    struct sockaddr_in at;
    socklen_t size = sizeof at;
    getpeername(fd, (void *)&at, &size);
    getnameinfo((void *)&at, size, name, sizeof name, text, sizeof text, NI_NUMERICSERV);
    printf("%s %s %s\n", name, text, inet_ntoa(at.sin_addr));
    printf("again %d\n", recv(fd, text, 100, MSG_DONTWAIT) < 0 && errno == EAGAIN);
    struct pollfd p = { fd, POLLIN | POLLOUT };
    int ready = poll(&p, 1, 0);
    printf("poll %d %x\n", ready, p.revents);
    send(fd, "one", 3, 0);
    p.events = POLLIN;
    ready = poll(&p, 1, 2000);
    printf("poll %d %x\n", ready, p.revents);
    printf("%.*s\n", (int)recv(fd, text, 100, 0), text);
    int epoll = epoll_create1(0);
    struct epoll_event e = { EPOLLIN | EPOLLET, { .fd = fd } };
    epoll_ctl(epoll, EPOLL_CTL_ADD, fd, &e);
    if (!fork()) {
        send(fd, "from a child", 12, 0);
        _exit(0);
    }
    wait(0);
    printf("epoll %d\n", epoll_wait(epoll, &e, 1, 2000));
    printf("%.*s\n", (int)recv(fd, text, 100, 0), text);
    send(fd, "bye", 3, 0);
    show(fd);
    puts("");

    fd = reach("web.test", "80");
    dprintf(fd, "GET /a?b HTTP/1.1\r\nHost: web.test\r\nX-One: 1\r\nUser-Agent: me\r\n\r\nPOST /c HTTP/1.1\r\nHost: web.test\r\nContent-Length: 5\r\n\r\nab");
    dprintf(fd, "cdePUT /d HTTP/1.1\r\nHost: web.test\r\nTransfer-Encoding: chunked\r\n\r\n3\r\nxyz\r\n2\r\n12\r\n0\r\n\r\n");
    dprintf(fd, "HEAD /broken HTTP/1.1\r\nHost: web.test\r\nConnection: close\r\n\r\n");
    show(fd);
    fd = reach("10.1.2.3", "443");
    dprintf(fd, "GET / HTTP/1.0\n\n");
    show(fd);
    fd = reach("web.test", "8080");
    dprintf(fd, "\x16\x03\x01");
    show(fd);
    reach("closed.test", "80");
    struct hostent *h = gethostbyname("WEB.test");
    printf("%s %s\n", h->h_name, inet_ntoa(*(struct in_addr *)h->h_addr));
}
