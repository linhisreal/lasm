// exit: 0
#include <errno.h>
#include <fcntl.h>
#include <sched.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/time.h>
#include <sys/types.h>
#include <sys/uio.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#define CALL(name, ...) syscall(__NR_##name, ##__VA_ARGS__)
static void say(const char *what, long got)
{
    if (got < 0)
        printf("%s: error %d\n", what, errno);
    else
        printf("%s: %ld\n", what, got);
}
#define TRY(name, ...) say(#name, CALL(name, ##__VA_ARGS__))
// 64-bit arguments are pairs in 32-bit programs, at even places on 32-bit ARM.
#if __SIZEOF_POINTER__ == 8
#define WIDE(v) (long)(v)
#define PAD
#else
#define WIDE(v) (long)(v), 0L
#define PAD 0,
#endif

static volatile int came;
static void note(int number) { came = number; }

static void people()
{
    unsigned a = 1, b = 2, c = 3;
#ifdef __arm__
    say("getresuid", CALL(getresuid32, &a, &b, &c));
#else
    TRY(getresuid, &a, &b, &c);
#endif
    printf("ids %d %d %d\n", a == getuid(), b == a, c == a);
    TRY(setreuid, -1, getuid());
    TRY(setresgid, -1, -1, getgid());
    TRY(setresuid, 0, 0, 0);
    TRY(setfsuid, -1);
    TRY(getgroups, 0, 0);
    TRY(setgroups, 0, 0);
    unsigned head[2] = { 0x20080522, 0 }, sets[6] = { 9, 9, 9, 9, 9, 9 };
    TRY(capget, head, sets);
    printf("caps %x %x\n", sets[0], sets[1]);
    head[0] = 5;
    TRY(capget, head, sets);
    printf("version %x\n", head[0]);
}

static void turns()
{
    TRY(getpriority, 0, 0);
    TRY(setpriority, 0, 0, 3);
    TRY(getpriority, 0, 0);
    TRY(setpriority, 0, 0, -5);
    TRY(setpriority, 7, 0, 0);
    struct sched_param p = { 9 };
    TRY(sched_getscheduler, 0);
    TRY(sched_getparam, 0, &p);
    printf("priority %d\n", p.sched_priority);
    TRY(sched_get_priority_max, 1);
    TRY(sched_get_priority_min, 2);
    TRY(sched_get_priority_max, 0);
    TRY(sched_get_priority_max, 77);
    p.sched_priority = 5;
    TRY(sched_setscheduler, 0, 0, &p);
    TRY(sched_setscheduler, 0, 1, &p);
    p.sched_priority = 0;
    TRY(sched_setscheduler, 0, 3, &p);
    TRY(sched_getscheduler, 0);
    unsigned long set[16] = {};
    long size = CALL(sched_getaffinity, 0, sizeof set, set);
    printf("affinity %d %d\n", size > 0, set[0] != 0);
    TRY(sched_setaffinity, 0, sizeof set, set);
    memset(set, 0, sizeof set);
    TRY(sched_setaffinity, 0, sizeof set, set);
    TRY(sched_getaffinity, 0, 3, set);
    unsigned cpu = 0xffff;
    TRY(getcpu, &cpu, 0, 0);
    printf("cpu %d\n", cpu < 0xffff);
}

static void settings()
{
    char name[17] = "";
    TRY(prctl, 15, "a name that is far too long", 0, 0, 0);
    TRY(prctl, 16, name, 0, 0, 0);
    printf("name %s\n", name);
    int number = 5;
    TRY(prctl, 1, SIGUSR1, 0, 0, 0);
    TRY(prctl, 2, &number, 0, 0, 0);
    printf("parent's signal %d\n", number);
    TRY(prctl, 38, 1, 0, 0, 0);
    TRY(prctl, 39, 0, 0, 0, 0);
    TRY(prctl, 30, 0, 0, 0, 0);
    TRY(prctl, 9999, 0, 0, 0, 0);
    TRY(personality, 0xffffffff);
    char *page = (char *)mmap(0, 8192, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    page[0] = page[4096] = 1;
    unsigned char in[2] = {};
    TRY(mincore, page, 8192, in);
    printf("pages %d %d\n", in[0] & 1, in[1] & 1);
    TRY(mincore, page + 1, 4096, in);
    TRY(mlock2, page, 4096, 0);
    TRY(munlockall);
    munmap(page, 8192);
}

static void arrivals()
{
    signal(SIGUSR1, note);
    uint64_t one = 1ull << (SIGUSR1 - 1), none = 0, waiting = 9;
    CALL(rt_sigprocmask, SIG_BLOCK, &one, 0, 8);
    TRY(rt_sigpending, &waiting, 8);
    printf("waiting %llx\n", (unsigned long long)waiting);
    CALL(kill, getpid(), SIGUSR1);
    CALL(rt_sigpending, &waiting, 8);
    printf("waiting %llx, came %d\n", (unsigned long long)waiting, came);
    TRY(rt_sigsuspend, &none, 8);
    printf("came %d\n", came);
    came = 0;
    CALL(kill, getpid(), SIGUSR1);
    siginfo_t info = {};
    long long now[2] = {};
#if __SIZEOF_POINTER__ == 8
    TRY(rt_sigtimedwait, &one, &info, now, 8);
    printf("signal %d from us %d, came %d\n", info.si_signo, info.si_pid == getpid(), came);
    TRY(rt_sigtimedwait, &one, &info, now, 8);
#else
    say("rt_sigtimedwait", CALL(rt_sigtimedwait_time64, &one, &info, now, 8));
    printf("signal %d from us %d, came %d\n", info.si_signo, info.si_pid == getpid(), came);
    say("rt_sigtimedwait", CALL(rt_sigtimedwait_time64, &one, &info, now, 8));
#endif
    static char room[65536];
    stack_t mine = {}, old = {};
    mine.ss_sp = room;
    mine.ss_size = sizeof room;
    TRY(sigaltstack, &mine, &old);
    printf("flags %d\n", old.ss_flags);
    TRY(sigaltstack, 0, &old);
    printf("same %d %zu\n", old.ss_sp == room, old.ss_size);

    int child = fork();
    if (!child)
        _exit(7);
    TRY(waitid, P_PID, child, &info, WEXITED, 0);
    printf("child %d %d %d %d\n", info.si_signo, info.si_code, info.si_pid == child, info.si_status);
    TRY(waitid, P_ALL, 0, &info, WEXITED, 0);
}

static void files()
{
    const int here = AT_FDCWD;
    mkdir("/tmp/lasm_more", 0700);
    chdir("/tmp/lasm_more");
    TRY(mknodat, here, "plain", S_IFREG | 0600, 0);
    TRY(mknodat, here, "plain", S_IFREG | 0600, 0);
    TRY(mknodat, here, "device", S_IFCHR | 0600, 0x103);
    TRY(fchownat, here, "plain", getuid(), -1, 0);
    TRY(fchownat, here, "plain", 0, 0, 0);
    TRY(fchownat, here, "gone", -1, -1, 0);
    int fd = open("plain", O_RDWR);
    write(fd, "0123456789", 10);
    TRY(readahead, fd, PAD WIDE(0), 4);
    TRY(readahead, 99, PAD WIDE(0), 4);
    TRY(fallocate, fd, 0, WIDE(0), WIDE(20));
    struct stat s;
    fstat(fd, &s);
    printf("size %ld\n", (long)s.st_size);
    TRY(fallocate, fd, 3, WIDE(2), WIDE(3));
    TRY(fallocate, fd, 1, WIDE(0), WIDE(50));
    TRY(fallocate, fd, 2, WIDE(0), WIDE(5));
    TRY(fallocate, fd, 0, WIDE(0), WIDE(0));
    char a[4] = "", b[8] = "";
    struct iovec parts[2] = { { a, 3 }, { b, 5 } };
    TRY(preadv, fd, parts, 2, 1L, 0L);
    printf("%d %d %.3s %.5s\n", a[0], a[1], a + 2, b + 1);
    TRY(preadv, fd, parts, 2, -1L, -1L);
    lseek(fd, 6, SEEK_SET);
    TRY(preadv2, fd, parts, 1, -1L, -1L, 0);
    printf("%.3s at %ld\n", a, (long)lseek(fd, 0, SEEK_CUR));
    a[0] = 'x';
    TRY(pwritev2, fd, parts, 1, 0L, 0L, 0);
    printf("at %ld\n", (long)lseek(fd, 0, SEEK_CUR));
    char value[8];
    TRY(getxattr, "gone", "user.a", value, 8);
    TRY(flistxattr, fd, value, 0);
    uint64_t how[3] = { O_RDONLY, 0, 0 };
    long other = CALL(openat2, here, "plain", how, sizeof how);
    printf("openat2 %d\n", other > fd);
    TRY(openat2, here, "plain", how, 8);
    int x = dup(fd), y = dup(fd);
    TRY(close_range, x, y, 0);
    say("fcntl", fcntl(x, F_GETFD));
    TRY(close_range, 9, 8, 0);
    TRY(fchmodat2, here, "plain", 0640, AT_SYMLINK_NOFOLLOW);
    stat("plain", &s);
    printf("mode %o\n", (unsigned)s.st_mode);
#if defined(__NR_utimes) && !defined(NEWER)
    long words[4] = { 100, 5, 200, 7 };
    TRY(utimes, "plain", words);
    stat("plain", &s);
    printf("times %ld %ld %ld\n", (long)s.st_atime, (long)s.st_mtime, (long)s.st_mtim.tv_nsec);
    TRY(futimesat, here, "plain", 0);
    stat("plain", &s);
    printf("now %d\n", s.st_mtime > 1000000);
    int folder = open(".", O_RDONLY | O_DIRECTORY);
    alignas(8) char room[512];
    long size = CALL(getdents, folder, room, sizeof room);
    int seen = 0, kinds = 0;
    for (long at = 0; at < size;) {
        unsigned short length = *(unsigned short *)(room + at + 2 * sizeof(long));
        const char *name = room + at + 2 * sizeof(long) + 2;
        seen += !strcmp(name, ".") || !strcmp(name, "..") || !strcmp(name, "plain");
        kinds += room[at + length - 1] == (name[0] == '.' ? 4 : 8);
        at += length;
    }
    printf("getdents %d %d\n", seen, kinds);
    close(folder);
#endif
    unlink("plain");
    rmdir("/tmp/lasm_more");
}

static void letters()
{
    int two[2];
    socketpair(AF_UNIX, SOCK_DGRAM, 0, two);
    char texts[3][8] = { "one", "three", "" }, got[3][8] = {};
    struct iovec parts[3], rooms[3];
    struct mmsghdr all[3] = {}, back[3] = {};
    for (int i = 0; i < 3; i++) {
        parts[i] = { texts[i], strlen(texts[i]) };
        rooms[i] = { got[i], 7 };
        all[i].msg_hdr.msg_iov = &parts[i];
        back[i].msg_hdr.msg_iov = &rooms[i];
        all[i].msg_hdr.msg_iovlen = back[i].msg_hdr.msg_iovlen = 1;
    }
    TRY(sendmmsg, two[0], all, 2, 0);
    printf("sent %u %u\n", all[0].msg_len, all[1].msg_len);
#if __SIZEOF_POINTER__ == 8
    say("recvmmsg", CALL(recvmmsg, two[1], back, 3, MSG_WAITFORONE, 0));
#else
    say("recvmmsg", CALL(recvmmsg_time64, two[1], back, 3, MSG_WAITFORONE, 0));
#endif
    printf("got %u %s %u %s\n", back[0].msg_len, got[0], back[1].msg_len, got[1]);
}

static void refused()
{
    TRY(sethostname, "x", 1);
    TRY(chroot, "/");
    TRY(mount, 0, "/", 0, 0, 0);
    TRY(reboot, 0, 0, 0, 0);
    TRY(acct, 0);
    TRY(swapoff, "/x");
}

int main()
{
    people();
    turns();
    settings();
    arrivals();
    files();
    letters();
    refused();
}
