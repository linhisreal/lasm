// exit: 0
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/epoll.h>
#include <sys/eventfd.h>
#include <sys/mman.h>
#include <sys/select.h>
#include <sys/sendfile.h>
#include <sys/socket.h>
#include <sys/timerfd.h>
#include <sys/uio.h>
#include <sys/wait.h>
#include <unistd.h>

static void say(const char *what, long done)
{
    printf("%s: %ld%s%s\n", what, done, done < 0 ? " " : "", done < 0 ? strerror(errno) : "");
}

static int watch(int ep, int how, int fd, uint32_t events, uint64_t data)
{
    epoll_event e = {};
    e.events = events;
    e.data.u64 = data;
    return epoll_ctl(ep, how, fd, &e);
}

static void ready(const char *what, int ep, int most, int time)
{
    epoll_event all[8];
    int n = epoll_wait(ep, all, most, time);
    printf("%s: %d", what, n);
    for (int i = 0; i < n; i++)
        printf(" %llx=%x", (unsigned long long)all[i].data.u64, all[i].events);
    puts("");
}

static void counters()
{
    int fd = eventfd(3, EFD_NONBLOCK | EFD_CLOEXEC);
    eventfd_t v = 0;
    say("read", eventfd_read(fd, &v));
    printf("value %llu\n", (unsigned long long)v);
    say("empty", eventfd_read(fd, &v));
    eventfd_write(fd, 0xFFFFFFFFull);
    eventfd_write(fd, 0x100000001ull);
    eventfd_read(fd, &v);
    printf("sum %llx\n", (unsigned long long)v);
    say("most", eventfd_write(fd, 0xFFFFFFFFFFFFFFFEull));
    say("one more", eventfd_write(fd, 1));
    say("invalid", eventfd_write(fd, 0xFFFFFFFFFFFFFFFFull));
    say("short", read(fd, &v, 4));
    printf("cloexec %d\n", fcntl(fd, F_GETFD));
    close(fd);
    fd = eventfd(2, EFD_SEMAPHORE | EFD_NONBLOCK);
    for (int i = 0; i < 3; i++) {
        v = 0;
        int r = eventfd_read(fd, &v);
        printf("semaphore %d %llu\n", r, (unsigned long long)v);
    }
    close(fd);
    say("bad flags", eventfd(0, 0x10));
}

static void polls()
{
    int ep = epoll_create1(EPOLL_CLOEXEC), a[2], b[2];
    pipe(a);
    pipe(b);
    say("add", watch(ep, EPOLL_CTL_ADD, a[0], EPOLLIN, 0x1234567800000001ull));
    say("again", watch(ep, EPOLL_CTL_ADD, a[0], EPOLLIN, 1));
    say("second", watch(ep, EPOLL_CTL_ADD, b[0], EPOLLIN, 2));
    say("not there", watch(ep, EPOLL_CTL_MOD, a[1], EPOLLIN, 1));
    say("itself", watch(ep, EPOLL_CTL_ADD, ep, EPOLLIN, 1));
    say("closed", watch(ep, EPOLL_CTL_ADD, 99, EPOLLIN, 1));
    int file = memfd_create("file", 0);
    say("a file", watch(ep, EPOLL_CTL_ADD, file, EPOLLIN, 1));
    say("not a poll", watch(a[0], EPOLL_CTL_ADD, b[0], EPOLLIN, 1));
    ready("nothing", ep, 8, 0);
    write(b[1], "b", 1);
    write(a[1], "a", 1);
    ready("both in order", ep, 8, 0);
    ready("one at a time", ep, 1, 0);
    ready("the other", ep, 1, 0);
    ready("the first again", ep, 1, 0);
    char c;
    read(a[0], &c, 1);
    ready("one left", ep, 8, 0);

    watch(ep, EPOLL_CTL_MOD, b[0], EPOLLIN | EPOLLET, 2);
    ready("edge", ep, 8, 0);
    ready("no new edge", ep, 8, 0);
    write(b[1], "c", 1);
    ready("new edge", ep, 8, 0);
    ready("told", ep, 8, 0);
    watch(ep, EPOLL_CTL_MOD, b[0], EPOLLIN | EPOLLONESHOT, 3);
    ready("once", ep, 8, 0);
    ready("not twice", ep, 8, 0);
    watch(ep, EPOLL_CTL_MOD, b[0], EPOLLIN | EPOLLONESHOT, 4);
    ready("set again", ep, 8, 0);
    say("remove", epoll_ctl(ep, EPOLL_CTL_DEL, b[0], 0));

    watch(ep, EPOLL_CTL_ADD, a[1], EPOLLOUT | EPOLLET, 5);
    ready("writable", ep, 8, 0);
    fcntl(a[1], F_SETFL, O_NONBLOCK);
    static char block[4096];
    int n = 0;
    while (write(a[1], block, sizeof block) > 0)
        n++;
    printf("blocks %d\n", n);
    watch(ep, EPOLL_CTL_DEL, a[0], 0, 0);
    ready("full", ep, 8, 0);
    while (n--)
        read(a[0], block, sizeof block);
    ready("room again", ep, 8, 0);
    close(a[0]);
    ready("nobody reads", ep, 8, 0);
    close(a[1]);
    ready("closed ones go", ep, 8, 0);

    int outer = epoll_create(1);
    watch(ep, EPOLL_CTL_ADD, b[0], EPOLLIN | EPOLLRDHUP, 6);
    say("nested", watch(outer, EPOLL_CTL_ADD, ep, EPOLLIN, 7));
    say("a loop", watch(ep, EPOLL_CTL_ADD, outer, EPOLLIN, 8));
    ready("through two", outer, 8, 0);
    int copy = dup(b[0]);
    close(b[0]);
    ready("still open", ep, 8, 0);
    close(copy);
    ready("gone", ep, 8, 0);
    say("no room", epoll_wait(ep, 0, 0, 0));
    say("negative", epoll_create(-1));
    close(outer);
    close(ep);
    close(b[1]);
    close(file);
}

static void sockets()
{
    int s[2], ep = epoll_create1(0);
    socketpair(AF_UNIX, SOCK_STREAM | SOCK_NONBLOCK, 0, s);
    watch(ep, EPOLL_CTL_ADD, s[0], EPOLLIN | EPOLLOUT | EPOLLRDHUP | EPOLLET, 1);
    ready("fresh", ep, 8, 0);
    write(s[1], "hello", 5);
    ready("arrived", ep, 8, 0);
    shutdown(s[1], SHUT_WR);
    ready("half closed", ep, 8, 0);
    close(s[1]);
    ready("closed", ep, 8, 0);
    close(s[0]);
    close(ep);
}

static void times()
{
    int fd = timerfd_create(CLOCK_MONOTONIC, TFD_NONBLOCK), ep = epoll_create1(0);
    itimerspec t = {}, old;
    uint64_t n = 0;
    say("not set", read(fd, &n, 8));
    t.it_value.tv_nsec = 30000000;
    t.it_interval.tv_nsec = 20000000;
    say("set", timerfd_settime(fd, 0, &t, 0));
    timerfd_gettime(fd, &old);
    printf("left %d every %ld\n", old.it_value.tv_nsec > 0, old.it_interval.tv_nsec);
    watch(ep, EPOLL_CTL_ADD, fd, EPOLLIN, 9);
    ready("not yet", ep, 8, 0);
    ready("timer", ep, 8, -1);
    printf("read %ld", (long)read(fd, &n, 8));
    printf(" %d\n", n >= 1);
    usleep(70000);
    read(fd, &n, 8);
    printf("missed %d\n", n >= 3);
    t = {};
    timerfd_settime(fd, 0, &t, &old);
    printf("was every %ld\n", old.it_interval.tv_nsec);
    ready("off", ep, 8, 30);
    fcntl(fd, F_SETFL, 0);
    timespec now;
    clock_gettime(CLOCK_MONOTONIC, &now);
    t.it_value = now;
    t.it_value.tv_nsec += 20000000;
    if (t.it_value.tv_nsec >= 1000000000)
        t.it_value.tv_sec++, t.it_value.tv_nsec -= 1000000000;
    timerfd_settime(fd, TFD_TIMER_ABSTIME, &t, 0);
    n = 0;
    printf("waited %ld", (long)read(fd, &n, 8));
    printf(" %llu\n", (unsigned long long)n);
    int real = timerfd_create(CLOCK_REALTIME, 0);
    clock_gettime(CLOCK_REALTIME, &now);
    t.it_value = now;
    timerfd_settime(real, TFD_TIMER_ABSTIME, &t, 0);
    printf("past %ld\n", (long)read(real, &n, 8));
    say("bad clock", timerfd_create(3, 0));
    t.it_value.tv_nsec = 1000000000;
    say("bad time", timerfd_settime(real, 0, &t, 0));
    say("no timer", timerfd_gettime(ep, &old));
    say("write", write(real, &n, 8));
    timespec most = { 0, 1000000 };
    epoll_event e;
    say("pwait2", epoll_pwait2(ep, &e, 1, &most, 0));
    close(real);
    close(fd);
    close(ep);
}

static int wake;
static void *other(void *)
{
    usleep(10000);
    eventfd_write(wake, 7);
    return 0;
}
static int caught;
static void handler(int) { caught++; }
static void waits()
{
    wake = eventfd(0, 0);
    int ep = epoll_create1(0);
    watch(ep, EPOLL_CTL_ADD, wake, EPOLLIN, 10);
    pthread_t t;
    pthread_create(&t, 0, other, 0);
    ready("a thread", ep, 8, -1);
    pthread_join(t, 0);
    eventfd_t v;
    eventfd_read(wake, &v);
    fflush(stdout);
    if (!fork()) {
        eventfd_write(wake, 11);
        _exit(0);
    }
    ready("a process", ep, 8, -1);
    wait(0);
    eventfd_read(wake, &v);
    printf("from it %llu\n", (unsigned long long)v);
    struct sigaction s = {};
    s.sa_handler = handler;
    sigaction(SIGALRM, &s, 0);
    ualarm(10000, 0);
    ready("a signal", ep, 8, -1);
    printf("caught %d %s\n", caught, strerror(errno));
    close(wake);
    close(ep);
}

static void copies()
{
    char text[64] = {};
    int from = memfd_create("from", MFD_CLOEXEC | MFD_ALLOW_SEALING), to = memfd_create("to", 0), p[2];
    pipe(p);
    write(from, "0123456789abcdef", 16);
    off_t at = 4;
    say("sendfile", sendfile(to, from, &at, 6));
    printf("offset %ld, own %ld\n", (long)at, (long)lseek(from, 0, SEEK_CUR));
    lseek(from, 12, SEEK_SET);
    say("its own", sendfile(p[1], from, 0, 100));
    printf("own %ld\n", (long)lseek(from, 0, SEEK_CUR));
    say("from a pipe", sendfile(to, p[0], 0, 4));
    int q[2];
    pipe(q);
    say("tee", tee(p[0], q[1], 100, 0));
    loff_t place = 1;
    say("splice", splice(p[0], 0, to, &place, 100, 0));
    say("no pipe", splice(from, 0, to, 0, 10, 0));
    say("pipe offset", splice(q[0], &place, to, 0, 10, 0));
    say("splice none", splice(p[0], 0, to, 0, 10, SPLICE_F_NONBLOCK));
    printf("read %ld", (long)pread(to, text, 63, 0));
    printf(" %s\n", text);
    loff_t a = 0, b = 6;
    say("range", copy_file_range(from, &a, to, &b, 3, 0));
    printf("offsets %ld %ld\n", (long)a, (long)b);
    memset(text, 0, sizeof text);
    pread(to, text, 63, 0);
    puts(text);
    iovec parts[2] = { { text, 2 }, { text + 4, 3 } };
    say("vmsplice", vmsplice(p[1], parts, 2, 0));
    char back[64] = {};
    read(p[0], back, 63);
    puts(back);
    say("seals", fcntl(from, F_GET_SEALS));
    say("seal", fcntl(from, F_ADD_SEALS, F_SEAL_GROW | F_SEAL_SHRINK));
    say("grow", ftruncate(from, 100));
    say("shrink", ftruncate(from, 1));
    say("same", pwrite(from, "Z", 1, 0));
    say("sealed", fcntl(to, F_ADD_SEALS, F_SEAL_WRITE));
    fd_set in, out;
    FD_ZERO(&in);
    FD_ZERO(&out);
    FD_SET(q[0], &in);
    FD_SET(p[0], &in);
    FD_SET(p[1], &out);
    say("select", select(64, &in, &out, 0, 0));
    printf("%d %d %d\n", !!FD_ISSET(q[0], &in), !!FD_ISSET(p[0], &in), !!FD_ISSET(p[1], &out));
}

int main()
{
    counters();
    polls();
    sockets();
    times();
    waits();
    copies();
}
