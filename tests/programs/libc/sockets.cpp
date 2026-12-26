#include <arpa/inet.h>
#include <errno.h>
#include <fcntl.h>
#include <netdb.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <poll.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/select.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/uio.h>
#include <sys/un.h>
#include <sys/wait.h>
#include <unistd.h>

static void say(const char *what, long done)
{
    if (done < 0)
        printf("%s: %s\n", what, strerror(errno));
    else
        printf("%s: %ld\n", what, done);
}

static sockaddr_in local(int port)
{
    sockaddr_in at = {};
    at.sin_family = AF_INET;
    at.sin_port = htons(port);
    at.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
    return at;
}

static void tcp()
{
    int server = socket(AF_INET, SOCK_STREAM, 0), one = 1;
    setsockopt(server, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);
    sockaddr_in at = local(0);
    say("bind", bind(server, (sockaddr *)&at, sizeof at));
    say("listen", listen(server, 4));
    socklen_t n = sizeof at;
    getsockname(server, (sockaddr *)&at, &n);
    printf("named %d %s %d\n", at.sin_port != 0, inet_ntoa(at.sin_addr), (int)n);
    pid_t child = fork();
    if (!child) {
        int fd = socket(AF_INET, SOCK_STREAM, 0);
        if (connect(fd, (sockaddr *)&at, sizeof at))
            _exit(1);
        FILE *f = fdopen(fd, "r+");
        fprintf(f, "GET /%s\n", "hello");
        fflush(f);
        char line[64];
        while (fgets(line, sizeof line, f))
            printf("child: %s", line);
        fflush(stdout);
        _exit(7);
    }
    sockaddr_in from;
    n = sizeof from;
    int fd = accept(server, (sockaddr *)&from, &n);
    printf("from %s %d\n", inet_ntoa(from.sin_addr), from.sin_port != 0);
    char text[64] = {};
    long got = read(fd, text, sizeof text - 1);
    printf("server: %ld %s", got, text);
    const char *answer = "one\ntwo\n";
    write(fd, answer, strlen(answer));
    int done = shutdown(fd, SHUT_WR);
    int status;
    waitpid(child, &status, 0);
    printf("shutdown %d left %d\n", done, WEXITSTATUS(status));
    say("end", read(fd, text, sizeof text));
    close(fd);
    close(server);
    fd = socket(AF_INET, SOCK_STREAM, 0);
    say("refused", connect(fd, (sockaddr *)&at, sizeof at));
    close(fd);
}

static void waiting()
{
    int server = socket(AF_INET, SOCK_STREAM | SOCK_NONBLOCK, 0);
    sockaddr_in at = local(0);
    bind(server, (sockaddr *)&at, sizeof at);
    listen(server, 1);
    socklen_t n = sizeof at;
    getsockname(server, (sockaddr *)&at, &n);
    say("nobody", accept(server, 0, 0));
    int other = socket(AF_INET, SOCK_STREAM, 0);
    say("taken", bind(other, (sockaddr *)&at, sizeof at));
    close(other);
    int fd = socket(AF_INET, SOCK_STREAM | SOCK_NONBLOCK, 0);
    say("under way", connect(fd, (sockaddr *)&at, sizeof at));
    pollfd all[2] = { { server, POLLIN, 0 }, { fd, POLLIN | POLLOUT, 0 } };
    int ready = poll(all, 2, 1000);
    printf("poll %d %x %x\n", ready, all[0].revents, all[1].revents);
    int error = -1;
    n = sizeof error;
    getsockopt(fd, SOL_SOCKET, SO_ERROR, &error, &n);
    printf("error %d\n", error);
    int end = accept4(server, 0, 0, SOCK_CLOEXEC);
    say("nothing yet", recv(fd, &error, 4, 0));
    printf("cloexec %d\n", fcntl(end, F_GETFD));
    timeval limit = { 0, 20000 };
    setsockopt(end, SOL_SOCKET, SO_RCVTIMEO, &limit, sizeof limit);
    say("too late", recv(end, &error, 4, 0));
    char text[8];
    send(fd, "abcdef", 6, 0);
    say("peek", recv(end, text, 3, MSG_PEEK));
    say("whole", recv(end, text, 6, MSG_WAITALL));
    printf("%.6s\n", text);
    close(fd);
    all[0] = { end, POLLIN | POLLRDHUP, 0 };
    printf("poll %d", poll(all, 1, 0));
    printf(" %x\n", all[0].revents);
    signal(SIGPIPE, SIG_IGN);
    send(end, "x", 1, 0);
    usleep(10000);
    say("broken", send(end, "x", 1, MSG_NOSIGNAL));
    int kind, listens;
    n = sizeof kind;
    getsockopt(server, SOL_SOCKET, SO_TYPE, &kind, &n);
    getsockopt(server, SOL_SOCKET, SO_ACCEPTCONN, &listens, &n);
    printf("kind %d listens %d\n", kind, listens);
    setsockopt(server, IPPROTO_TCP, TCP_NODELAY, &kind, sizeof kind);
    getsockopt(server, IPPROTO_TCP, TCP_NODELAY, &kind, &n);
    printf("no delay %d\n", kind != 0);
    close(end);
    close(server);
}

static void udp()
{
    int a = socket(AF_INET, SOCK_DGRAM, 0), b = socket(AF_INET, SOCK_DGRAM, 0);
    sockaddr_in at = local(0), from;
    bind(a, (sockaddr *)&at, sizeof at);
    socklen_t n = sizeof at;
    getsockname(a, (sockaddr *)&at, &n);
    say("sendto", sendto(b, "ping!", 5, 0, (sockaddr *)&at, sizeof at));
    say("empty", sendto(b, "", 0, 0, (sockaddr *)&at, sizeof at));
    char text[16] = {};
    n = sizeof from;
    say("cut", recvfrom(a, text, 3, MSG_TRUNC, (sockaddr *)&from, &n));
    printf("%s from %s\n", text, inet_ntoa(from.sin_addr));
    say("empty", recv(a, text, 16, 0));
    say("none", recv(a, text, 16, MSG_DONTWAIT));
    say("reply", sendto(a, "pong", 4, 0, (sockaddr *)&from, n));
    say("got", read(b, text, 16));
    say("unconnected", send(b, "x", 1, 0));
    say("connect", connect(b, (sockaddr *)&at, sizeof at));
    say("send", send(b, "xyz", 3, 0));
    say("got", recv(a, text, 16, 0));
    close(a);
    send(b, "x", 1, 0);
    say("gone", send(b, "x", 1, 0));
    close(b);
}

static void unixes()
{
    int ends[2];
    say("pair", socketpair(AF_UNIX, SOCK_STREAM, 0, ends));
    int pipes[2];
    pipe(pipes);
    char byte = 'F', text[32] = {};
    iovec part = { &byte, 1 };
    alignas(cmsghdr) char control[CMSG_SPACE(sizeof(int))] = {};
    msghdr message = {};
    message.msg_iov = &part;
    message.msg_iovlen = 1;
    message.msg_control = control;
    message.msg_controllen = sizeof control;
    cmsghdr *c = CMSG_FIRSTHDR(&message);
    c->cmsg_level = SOL_SOCKET;
    c->cmsg_type = SCM_RIGHTS;
    c->cmsg_len = CMSG_LEN(sizeof(int));
    memcpy(CMSG_DATA(c), &pipes[1], sizeof(int));
    say("sendmsg", sendmsg(ends[0], &message, 0));
    close(pipes[1]);
    memset(control, 0, sizeof control);
    message.msg_controllen = sizeof control;
    say("recvmsg", recvmsg(ends[1], &message, 0));
    int passed = -1;
    c = CMSG_FIRSTHDR(&message);
    if (c)
        memcpy(&passed, CMSG_DATA(c), sizeof(int));
    printf("rights %d %c\n", c && c->cmsg_type == SCM_RIGHTS, byte);
    write(passed, "through", 7);
    close(passed);
    say("pipe", read(pipes[0], text, sizeof text));
    say("closed", read(pipes[0], text, sizeof text));
    ucred who;
    socklen_t n = sizeof who;
    getsockopt(ends[0], SOL_SOCKET, SO_PEERCRED, &who, &n);
    printf("peer %d\n", who.pid == getpid());
    struct stat s;
    fstat(ends[0], &s);
    printf("socket %d\n", S_ISSOCK(s.st_mode));
    say("seek", lseek(ends[0], 0, SEEK_SET));
    close(ends[0]);
    say("end", read(ends[1], text, 1));
    close(ends[1]);

    sockaddr_un at = {};
    at.sun_family = AF_UNIX;
    snprintf(at.sun_path, sizeof at.sun_path, "/tmp/lasm-socket-%d", (int)getpid());
    int server = socket(AF_UNIX, SOCK_STREAM, 0);
    say("bind", bind(server, (sockaddr *)&at, sizeof at));
    stat(at.sun_path, &s);
    printf("file %d\n", S_ISSOCK(s.st_mode));
    int early = socket(AF_UNIX, SOCK_STREAM, 0);
    say("too early", connect(early, (sockaddr *)&at, sizeof at));
    listen(server, 5);
    say("connect", connect(early, (sockaddr *)&at, sizeof at));
    int fd = accept(server, 0, 0);
    write(early, "over a file", 11);
    fd_set set;
    FD_ZERO(&set);
    FD_SET(fd, &set);
    say("select", select(fd + 1, &set, 0, 0, 0));
    say("read", read(fd, text, sizeof text));
    int again = socket(AF_UNIX, SOCK_STREAM, 0);
    say("in use", bind(again, (sockaddr *)&at, sizeof at));
    unlink(at.sun_path);
    say("unlinked", connect(again, (sockaddr *)&at, sizeof at));
    say("packets", socketpair(AF_UNIX, SOCK_SEQPACKET, 0, ends));
    send(ends[0], "first", 5, 0);
    send(ends[0], "second", 6, 0);
    say("one", recv(ends[1], text, sizeof text, 0));
    say("two", recv(ends[1], text, sizeof text, 0));
}

static void much()
{
    int ends[2];
    socketpair(AF_UNIX, SOCK_STREAM, 0, ends);
    pid_t child = fork();
    if (!child) {
        close(ends[0]);
        char block[5000];
        for (int i = 0; i < sizeof block; i++)
            block[i] = i * 7;
        for (int i = 0; i < 100; i++)
            if (write(ends[1], block, sizeof block) != sizeof block)
                _exit(1);
        _exit(0);
    }
    close(ends[1]);
    long total = 0, wrong = 0, n;
    unsigned char block[4096];
    while ((n = read(ends[0], block, sizeof block)) > 0)
        for (int i = 0; i < n; i++, total++)
            wrong += block[i] != (unsigned char)(total % 5000 * 7);
    printf("much %ld wrong %ld\n", total, wrong);
    waitpid(child, 0, 0);
}

static void names()
{
    const char *v4[] = { "1.2.3.4", "1.2.3", "01.2.3.4", "256.1.1.1", "1.2.3.4x", "0.0.0.0" };
    for (const char *s : v4) {
        in_addr a = {}, b = {};
        int p = inet_pton(AF_INET, s, &a), q = inet_aton(s, &b);
        printf("%s %d %08x %d %08x\n", s, p, ntohl(a.s_addr), q, ntohl(b.s_addr));
    }
    const char *v6[] = { "::", "::1", "1::", "2001:db8::ff00:42:8329", "::ffff:1.2.3.4", "1:2:3:4:5:6:7:8",
                         "1:0:0:2:0:0:0:3", "1:2:3:4:5:6:7", "1::2::3", ":1", "1:", "12345::", "::1.2.3.4", "1:2:3:4:5:6:7::", "fe80::1%lo" };
    for (const char *s : v6) {
        in6_addr a;
        char text[INET6_ADDRSTRLEN] = "-";
        int ok = inet_pton(AF_INET6, s, &a);
        if (ok == 1)
            inet_ntop(AF_INET6, &a, text, sizeof text);
        printf("%s %d %s\n", s, ok, text);
    }
    char little[4];
    in_addr a = { htonl(0x7F000001) };
    say("room", inet_ntop(AF_INET, &a, little, 4) ? 0 : -1);
    addrinfo hints = {}, *found = 0;
    hints.ai_socktype = SOCK_STREAM;
    hints.ai_family = AF_INET;
    int bad = getaddrinfo("localhost", "80", &hints, &found);
    printf("info %d\n", bad);
    for (addrinfo *i = found; i; i = i->ai_next) {
        char host[64], service[32];
        bad = getnameinfo(i->ai_addr, i->ai_addrlen, host, sizeof host, service, sizeof service, NI_NUMERICHOST | NI_NUMERICSERV);
        printf("%d %d %d %s %s %d\n", i->ai_family, i->ai_socktype, i->ai_protocol, host, service, bad);
    }
    freeaddrinfo(found);
    hints.ai_family = 0;
    hints.ai_socktype = 0;
    hints.ai_flags = AI_NUMERICHOST;
    printf("%s\n", gai_strerror(getaddrinfo("example", "80", &hints, &found)));
    printf("%d\n", getaddrinfo("10.1.2.3", "1234", &hints, &found));
    for (addrinfo *i = found; i; i = i->ai_next)
        printf("%d %d %d %d\n", i->ai_family, i->ai_socktype, i->ai_protocol, (int)i->ai_addrlen);
    freeaddrinfo(found);
    hints.ai_flags = AI_PASSIVE;
    hints.ai_socktype = SOCK_STREAM;
    getaddrinfo(0, "8080", &hints, &found);
    for (addrinfo *i = found; i; i = i->ai_next)
        printf("%d %d\n", i->ai_family, ntohs(((sockaddr_in *)i->ai_addr)->sin_port));
    freeaddrinfo(found);
    printf("%s\n", gai_strerror(getaddrinfo(0, 0, &hints, &found)));
    hostent *h = gethostbyname("127.0.0.1");
    printf("%s %d %d\n", h->h_name, h->h_addrtype, h->h_length);
}

int main()
{
    setvbuf(stdout, 0, _IOLBF, 0);
    tcp();
    waiting();
    udp();
    unixes();
    much();
    names();
    int fd = open("/dev/null", O_RDWR);
    say("no socket", listen(fd, 1));
    say("family", socket(77, SOCK_STREAM, 0));
    say("protocol", socket(AF_INET, SOCK_STREAM, IPPROTO_UDP));
    int far = socket(AF_INET, SOCK_STREAM, 0);
    say("bad number", connect(99, 0, 0));
    close(far);
}
