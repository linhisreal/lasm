#include "base.h"

extern __thread int __lasm_errno;
extern void (*__lasm_on_broken)(void);
void __lasm_send_broken(void);
void *memcpy(void *to, const void *from, size_t n);
void *memset(void *to, int c, size_t n);
void *malloc(size_t n);
void *calloc(size_t n, size_t size);
void free(void *p);
size_t strlen(const char *s);
int strcmp(const char *a, const char *b);
int strcasecmp(const char *a, const char *b);
char *strcpy(char *to, const char *from);
char *strncpy(char *to, const char *from, size_t n);
unsigned long strtoul(const char *s, char **end, int base);
int snprintf(char *to, size_t size, const char *format, ...);
int fprintf(void *file, const char *format, ...);
int gethostname(char *to, size_t size);
long read(int fd, void *to, size_t n);
_Noreturn void __chk_fail(void);

typedef unsigned short u16;
typedef u32 length;
enum { EPIPE = 32, ENOSPC = 28, EINVAL = 22, EAFNOSUPPORT = 97, ENXIO = 6, NO_SIGNAL = 0x4000 };
#if defined(__x86_64__)
enum { SOCKET = 41, CONNECT, ACCEPT, SENDTO, RECVFROM, SENDMSG, RECVMSG, SHUTDOWN, BIND, LISTEN, NAME, PEER, PAIR, SET, GET };
enum { ACCEPT4 = 288 };
#elif defined(__arm__)
enum { SOCKET = 281, BIND, CONNECT, LISTEN, ACCEPT, NAME, PEER, PAIR, SEND, SENDTO, RECV, RECVFROM, SHUTDOWN, SET, GET, SENDMSG, RECVMSG };
enum { ACCEPT4 = 366 };
#else
enum { SOCKET = 198, PAIR, BIND, LISTEN, ACCEPT, CONNECT, NAME, PEER, SENDTO, RECVFROM, SET, GET, SHUTDOWN, SENDMSG, RECVMSG };
enum { ACCEPT4 = 242 };
#endif
enum { UNIX = 1, INET = 2, INET6 = 10, STREAM = 1, DATAGRAM = 2, RAW = 3 };

INLINE long checked(long done)
{
    if (done < 0 && done > -4096) {
        __lasm_errno = -done;
        return -1;
    }
    return done;
}
INLINE long sent(long done, int flags)
{
    if (done == -EPIPE && !(flags & NO_SIGNAL) && __lasm_on_broken)
        __lasm_on_broken();
    return checked(done);
}

int socket(int family, int kind, int protocol)
{
    __lasm_on_broken = __lasm_send_broken;
    return checked(call(SOCKET, family, kind, protocol));
}
int socketpair(int family, int kind, int protocol, int *ends)
{
    __lasm_on_broken = __lasm_send_broken;
    return checked(call5(PAIR, family, kind, protocol, (long)ends, 0));
}
int bind(int fd, const void *name, length n) { return checked(call(BIND, fd, (long)name, n)); }
int listen(int fd, int most) { return checked(call(LISTEN, fd, most, 0)); }
int accept(int fd, void *name, length *n) { return checked(call(ACCEPT, fd, (long)name, (long)n)); }
int accept4(int fd, void *name, length *n, int flags)
{
    return checked(call5(ACCEPT4, fd, (long)name, (long)n, flags, 0));
}
int connect(int fd, const void *name, length n) { return checked(call(CONNECT, fd, (long)name, n)); }
long sendto(int fd, const void *from, size_t n, int flags, const void *name, length named)
{
    return sent(call6(SENDTO, fd, (long)from, n, flags, (long)name, named), flags);
}
long send(int fd, const void *from, size_t n, int flags) { return sendto(fd, from, n, flags, 0, 0); }
long recvfrom(int fd, void *to, size_t n, int flags, void *name, length *named)
{
    return checked(call6(RECVFROM, fd, (long)to, n, flags, (long)name, (long)named));
}
long recv(int fd, void *to, size_t n, int flags) { return recvfrom(fd, to, n, flags, 0, 0); }
long __recv_chk(int fd, void *to, size_t n, size_t room, int flags)
{
    if (n > room)
        __chk_fail();
    return recv(fd, to, n, flags);
}
long __recvfrom_chk(int fd, void *to, size_t n, size_t room, int flags, void *name, length *named)
{
    if (n > room)
        __chk_fail();
    return recvfrom(fd, to, n, flags, name, named);
}
long sendmsg(int fd, const void *message, int flags) { return sent(call(SENDMSG, fd, (long)message, flags), flags); }
long recvmsg(int fd, void *message, int flags) { return checked(call(RECVMSG, fd, (long)message, flags)); }
typedef struct {
    void *parts[7];
    u32 done;
} many;
int sendmmsg(int fd, many *all, u32 n, int flags)
{
    for (u32 i = 0; i < n; i++) {
        long done = sendmsg(fd, &all[i], flags);
        if (done < 0)
            return i ? i : -1;
        all[i].done = done;
    }
    return n;
}
int recvmmsg(int fd, many *all, u32 n, int flags, const void *most)
{
    for (u32 i = 0; i < n; i++) {
        // MSG_WAITFORONE.
        long done = recvmsg(fd, &all[i], flags & ~0x10000 | (i && flags & 0x10000 ? 0x40 : 0));
        if (done < 0)
            return i ? i : -1;
        all[i].done = done;
    }
    return n;
}
int shutdown(int fd, int how) { return checked(call(SHUTDOWN, fd, how, 0)); }
int getsockname(int fd, void *name, length *n) { return checked(call(NAME, fd, (long)name, (long)n)); }
int getpeername(int fd, void *name, length *n) { return checked(call(PEER, fd, (long)name, (long)n)); }
int setsockopt(int fd, int level, int option, const void *value, length n)
{
    return checked(call5(SET, fd, level, option, (long)value, n));
}
int getsockopt(int fd, int level, int option, void *value, length *n)
{
    return checked(call5(GET, fd, level, option, (long)value, (long)n));
}
#ifdef __arm__
long __sendmsg64(int fd, const void *message, int flags) { return sendmsg(fd, message, flags); }
long __recvmsg64(int fd, void *message, int flags) { return recvmsg(fd, message, flags); }
int __sendmmsg64(int fd, many *all, u32 n, int flags) { return sendmmsg(fd, all, n, flags); }
int __recvmmsg64(int fd, many *all, u32 n, int flags, const void *most) { return recvmmsg(fd, all, n, flags, most); }
int __setsockopt64(int fd, int level, int option, const void *value, length n) { return setsockopt(fd, level, option, value, n); }
int __getsockopt64(int fd, int level, int option, void *value, length *n) { return getsockopt(fd, level, option, value, n); }
#endif
int sockatmark(int fd) { return 0; }
int isfdtype(int fd, int kind)
{
    int is;
    length n = sizeof is;
    return kind == 0xC000 && !getsockopt(fd, 1, 3, &is, &n);
}
typedef struct {
    size_t size;
    int level, kind;
} control;
control *__cmsg_nxthdr(const void *message, control *at)
{
    void *const *parts = message;
    size_t to = sizeof(size_t);
    if (at->size < sizeof *at)
        return 0;
    control *next = (control *)((char *)at + (at->size + to - 1 & -to));
    char *end = (char *)parts[4] + (size_t)parts[5];
    return (char *)(next + 1) > end || (char *)next + (next->size + to - 1 & -to) > end ? 0 : next;
}


u32 htonl(u32 n);
u32 ntohl(u32 n);
u16 htons(u16 n);
u16 ntohs(u16 n);

const u8 in6addr_any[16] = { 0 }, in6addr_loopback[16] = { [15] = 1 };

int inet_aton(const char *s, u32 *to)
{
    // One to four numbers in any base; the last has all the bytes that are left.
    unsigned long parts[4], n = 0;
    for (;; s++) {
        char *end;
        if ((u8)(*s - '0') > 9 || n == 4)
            return 0;
        parts[n++] = strtoul(s, &end, 0);
        s = end;
        if (*s != '.')
            break;
    }
    if (*s && *s != ' ' && (u8)(*s - 9) > 4)
        return 0;
    u32 all = 0;
    for (int i = 0; i < n - 1; i++) {
        if (parts[i] > 255)
            return 0;
        all |= parts[i] << (24 - 8 * i);
    }
    if (parts[n - 1] > 0xFFFFFFFF >> 8 * (n - 1))
        return 0;
    if (to)
        *to = htonl(all | parts[n - 1]);
    return 1;
}
u32 inet_addr(const char *s)
{
    u32 n;
    return inet_aton(s, &n) ? n : -1;
}
u32 inet_network(const char *s)
{
    u32 all = 0;
    for (int n = 0; n < 4; n++, s++) {
        char *end;
        unsigned long part = strtoul(s, &end, 0);
        if (end == s || part > 255)
            return -1;
        all = all << 8 | part;
        s = end;
        if (*s != '.')
            return *s ? -1 : all;
    }
    return -1;
}
INLINE int width(u32 host) { return host < 0x80000000 ? 24 : host < 0xC0000000 ? 16 : 8; }
u32 inet_netof(u32 at) { return ntohl(at) >> width(ntohl(at)); }
u32 inet_lnaof(u32 at) { return ntohl(at) & (1u << width(ntohl(at))) - 1; }
u32 inet_makeaddr(u32 net, u32 host)
{
    int by = net < 128 ? 24 : net < 65536 ? 16 : net < 1 << 24 ? 8 : 0;
    return htonl(net << by | host & (1u << by) - 1);
}

NOINLINE int __lasm_read_v4(const char *s, u8 *to)
{
    for (int i = 0; i < 4; i++, s++) {
        u32 n = 0, digits = 0;
        for (; (u8)(*s - '0') < 10; s++, digits++) {
            if (digits && !n)
                return 0;
            n = n * 10 + *s - '0';
            if (n > 255)
                return 0;
        }
        if (!digits || *s != (i < 3 ? '.' : 0))
            return 0;
        to[i] = n;
    }
    return 1;
}
NOINLINE int __lasm_read_v6(const char *s, u8 *to)
{
    u8 all[16] = { 0 };
    int n = 0, gap = -1;
    if (*s == ':' && *++s != ':')
        return 0;
    while (*s) {
        if (*s == ':') {
            if (gap >= 0)
                return 0;
            gap = n;
            s++;
            continue;
        }
        const char *start = s;
        u32 value = 0;
        int digits = 0;
        for (;; s++, digits++) {
            int c = *s | 32, digit = (u8)(*s - '0') < 10 ? *s - '0' : (u8)(c - 'a') < 6 ? c - 'a' + 10 : -1;
            if (digit < 0)
                break;
            value = value << 4 | digit;
        }
        if (*s == '.' && n <= 12) {
            if (!__lasm_read_v4(start, all + n))
                return 0;
            n += 4;
            break;
        }
        if (!digits || digits > 4 || n >= 16)
            return 0;
        all[n++] = value >> 8;
        all[n++] = value;
        if (*s && (*s != ':' || !*++s))
            return 0;
    }
    if (gap >= 0) {
        if (n == 16)
            return 0;
        for (int i = 1; i <= n - gap; i++) {
            all[16 - i] = all[n - i];
            all[n - i] = 0;
        }
    } else if (n != 16) {
        return 0;
    }
    memcpy(to, all, 16);
    return 1;
}
int inet_pton(int family, const char *s, void *to)
{
    if (family != INET && family != INET6) {
        __lasm_errno = EAFNOSUPPORT;
        return -1;
    }
    u8 four[4];
    if (family == INET6)
        return __lasm_read_v6(s, to);
    if (!__lasm_read_v4(s, four))
        return 0;
    memcpy(to, four, 4);
    return 1;
}
const char *inet_ntop(int family, const void *from, char *to, length room)
{
    const u8 *b = from;
    char text[46], *at = text;
    if (family == INET) {
        snprintf(text, sizeof text, "%u.%u.%u.%u", b[0], b[1], b[2], b[3]);
    } else if (family == INET6) {
        // The longest run of zeros becomes `::`.
        int best = -1, longest = 1;
        for (int i = 0; i < 8; i++) {
            int n = 0;
            while (i + n < 8 && !b[2 * (i + n)] && !b[2 * (i + n) + 1])
                n++;
            if (n > longest) {
                longest = n;
                best = i;
            }
            i += n;
        }
        int old = best == 0 && (longest == 6 || longest == 5 && b[10] == 255 && b[11] == 255);
        for (int i = 0; i < (old ? 6 : 8); i++) {
            if (i == best) {
                at = strcpy(at, "::") + 2;
                i += longest - 1;
                continue;
            }
            if (i && i != best + longest)
                *at++ = ':';
            at += snprintf(at, 5, "%x", b[2 * i] << 8 | b[2 * i + 1]);
        }
        if (old) {
            if (at[-1] != ':')
                *at++ = ':';
            snprintf(at, 16, "%u.%u.%u.%u", b[12], b[13], b[14], b[15]);
        }
        *at = at == text ? 0 : *at;
    } else {
        __lasm_errno = EAFNOSUPPORT;
        return 0;
    }
    if (strlen(text) >= room) {
        __lasm_errno = ENOSPC;
        return 0;
    }
    return strcpy(to, text);
}
char __lasm_shown_address[16];
char *inet_ntoa(u32 at) { return (char *)inet_ntop(INET, &at, __lasm_shown_address, sizeof __lasm_shown_address); }

typedef struct {
    u16 family, port;
    u32 host;
    u8 zero[8];
} name4;
typedef struct {
    u16 family, port;
    u32 flow;
    u8 host[16];
    u32 scope;
} name6;

typedef struct {
    char *name;
    char **aliases;
    int port;
    char *protocol;
} service;
char *__lasm_no_aliases[1];
const struct known {
    u16 port;
    u8 over;
    char name[13];
} __lasm_services[] = {
    { 7, 3, "echo" }, { 9, 3, "discard" }, { 13, 1, "daytime" }, { 20, 1, "ftp-data" }, { 21, 1, "ftp" }, { 22, 1, "ssh" },
    { 23, 1, "telnet" }, { 25, 1, "smtp" }, { 37, 3, "time" }, { 53, 3, "domain" }, { 67, 2, "bootps" }, { 69, 2, "tftp" },
    { 70, 1, "gopher" }, { 79, 1, "finger" }, { 80, 1, "http" }, { 110, 1, "pop3" }, { 119, 1, "nntp" }, { 123, 2, "ntp" },
    { 143, 1, "imap2" }, { 161, 3, "snmp" }, { 194, 3, "irc" }, { 389, 3, "ldap" }, { 443, 3, "https" }, { 514, 2, "syslog" },
    { 631, 1, "ipp" }, { 636, 3, "ldaps" }, { 993, 1, "imaps" }, { 995, 1, "pop3s" }, { 3306, 1, "mysql" }, { 5432, 1, "postgresql" },
};
service __lasm_service;
NOINLINE service *__lasm_find_service(const char *name, int port, const char *protocol)
{
    int over = !protocol ? 3 : !strcmp(protocol, "tcp") ? 1 : !strcmp(protocol, "udp") ? 2 : 0;
    for (int i = 0; i < sizeof __lasm_services / sizeof *__lasm_services; i++) {
        const struct known *k = &__lasm_services[i];
        if (k->over & over && (name ? !strcmp(k->name, name) : k->port == port)) {
            __lasm_service = (service) { (char *)k->name, __lasm_no_aliases, htons(k->port), k->over & over & 1 ? "tcp" : "udp" };
            return &__lasm_service;
        }
    }
    return 0;
}
service *getservbyname(const char *name, const char *protocol) { return __lasm_find_service(name, 0, protocol); }
service *getservbyport(int port, const char *protocol) { return __lasm_find_service(0, ntohs(port), protocol); }
typedef struct {
    char *name;
    char **aliases;
    int number;
} protocol;
protocol __lasm_protocols[] = {
    { "ip", __lasm_no_aliases, 0 }, { "icmp", __lasm_no_aliases, 1 }, { "tcp", __lasm_no_aliases, 6 },
    { "udp", __lasm_no_aliases, 17 }, { "ipv6", __lasm_no_aliases, 41 },
};
protocol *getprotobyname(const char *name)
{
    for (int i = 0; i < 5; i++)
        if (!strcmp(__lasm_protocols[i].name, name))
            return &__lasm_protocols[i];
    return 0;
}
protocol *getprotobynumber(int number)
{
    for (int i = 0; i < 5; i++)
        if (__lasm_protocols[i].number == number)
            return &__lasm_protocols[i];
    return 0;
}

NOINLINE int __lasm_is_here(const char *name)
{
    // There is only this machine, by three names.
    char own[65];
    gethostname(own, sizeof own);
    return !strcasecmp(name, "localhost") || !strcasecmp(name, "ip6-localhost") || !strcasecmp(name, own);
}

// The runtime makes up an address for each name that the host may know.
enum { SYS_RESOLVE = 0xFF5, ADDRESS_OF = 0, NAME_OF = 1 };
INLINE int resolves(const char *name, void *at) { return *name && !call6(SYS_RESOLVE, ADDRESS_OF, (long)name, (long)at, 0, 0, 0); }
INLINE int named(const void *at, char *name, size_t room) { return !call6(SYS_RESOLVE, NAME_OF, (long)at, (long)name, room, 0, 0); }

__thread int __lasm_host_error;
int *__h_errno_location(void) { return &__lasm_host_error; }
const char *hstrerror(int code)
{
    static const char texts[] = "Resolver Error 0 (no error)\0Unknown host\0Host name lookup failure\0Unknown server error\0"
                                "No address associated with name";
    if ((unsigned)code > 4)
        return code < 0 ? "Resolver internal error" : "Unknown resolver error";
    const char *s = texts;
    while (code--)
        s += strlen(s) + 1;
    return s;
}
void herror(const char *before)
{
    fprintf((void *)2, before && *before ? "%s: %s\n" : "%s%s\n", before ? before : "", hstrerror(__lasm_host_error));
}
typedef struct {
    char *name;
    char **aliases;
    int family, size;
    char **all;
} host;
struct {
    host is;
    char name[256];
    char *list[2];
    u8 at[16];
} __lasm_host_found;
NOINLINE host *__lasm_host_is(const char *name, int family, const void *at)
{
    int size = family == INET ? 4 : 16;
    strncpy(__lasm_host_found.name, name, sizeof __lasm_host_found.name - 1);
    memcpy(__lasm_host_found.at, at, size);
    __lasm_host_found.list[0] = (char *)__lasm_host_found.at;
    __lasm_host_found.is = (host) { __lasm_host_found.name, __lasm_no_aliases, family, size, __lasm_host_found.list };
    return &__lasm_host_found.is;
}
host *gethostbyname2(const char *name, int family)
{
    u8 at[16];
    if (family == INET ? inet_aton(name, (u32 *)at) : inet_pton(INET6, name, at) > 0)
        return __lasm_host_is(name, family, at);
    if (__lasm_is_here(name))
        return __lasm_host_is(name, family, family == INET ? "\177\0\0\1" : (const void *)in6addr_loopback);
    if (family == INET && resolves(name, at))
        return __lasm_host_is(name, family, at);
    __lasm_host_error = 1;
    return 0;
}
host *gethostbyname(const char *name) { return gethostbyname2(name, INET); }
NOINLINE int __lasm_loops(int family, const u8 *at)
{
    if (family == INET)
        return at[0] == 127;
    for (int i = 0; i < 16; i++)
        if (at[i] != in6addr_loopback[i])
            return 0;
    return 1;
}
host *gethostbyaddr(const void *at, length n, int family)
{
    if (__lasm_loops(family, at))
        return __lasm_host_is("localhost", family, at);
    char name[256];
    if (family == INET && named(at, name, sizeof name))
        return __lasm_host_is(name, family, at);
    __lasm_host_error = 1;
    return 0;
}

enum { PASSIVE = 1, CANONICAL = 2, NUMERIC_HOST = 4, MAPPED = 8, ALL = 16, NUMERIC_SERVICE = 0x400 };
enum { BAD_FLAGS = -1, NO_NAME = -2, FAMILY = -6, KIND = -7, SERVICE = -8, MEMORY = -10, OVERFLOW = -12 };
typedef struct info {
    int flags, family, kind, protocol;
    length size;
    void *at;
    char *canonical;
    struct info *next;
} info;
const char *gai_strerror(int code)
{
    switch (code) {
    case BAD_FLAGS:
        return "Bad value for ai_flags";
    case NO_NAME:
        return "Name or service not known";
    case -3:
        return "Temporary failure in name resolution";
    case -4:
        return "Non-recoverable failure in name resolution";
    case -5:
        return "No address associated with hostname";
    case FAMILY:
        return "ai_family not supported";
    case KIND:
        return "ai_socktype not supported";
    case SERVICE:
        return "Servname not supported for ai_socktype";
    case MEMORY:
        return "Memory allocation failure";
    case -11:
        return "System error";
    case OVERFLOW:
        return "Argument buffer overflow";
    }
    return "Unknown error";
}
void freeaddrinfo(info *all)
{
    while (all) {
        info *next = all->next;
        free(all->canonical);
        free(all);
        all = next;
    }
}
int getaddrinfo(const char *name, const char *wanted, const info *hints, info **found)
{
    info none = { MAPPED | 0x20 };
    if (!hints)
        hints = &none;
    int family = hints->family, port = 0, flags = hints->flags;
    if (!name && !wanted)
        return NO_NAME;
    if (flags & CANONICAL && !name)
        return BAD_FLAGS;
    if (family && family != INET && family != INET6)
        return FAMILY;
    if (hints->kind < 0 || hints->kind > 5)
        return KIND;
    static const u8 kinds[] = { STREAM, 6, DATAGRAM, 17, RAW, 0 };
    int over = 7;
    if (wanted) {
        char *end;
        port = strtoul(wanted, &end, 10);
        if (!*wanted || *end) {
            if (flags & NUMERIC_SERVICE)
                return NO_NAME;
            over = 0;
            for (int i = 0; i < 2; i++) {
                service *s = getservbyname(wanted, i ? "udp" : "tcp");
                if (s) {
                    over |= 1 << i;
                    port = ntohs(s->port);
                }
            }
            if (!over)
                return SERVICE;
        }
    }
    u8 at[2][16];
    int families[2], count = 0;
    if (!name) {
        // glibc puts IPv4 first for any address, and IPv6 first for this machine's.
        for (int i = 0; i < 2; i++) {
            int its = !i == !(flags & PASSIVE) ? INET6 : INET;
            if (family && family != its)
                continue;
            families[count] = its;
            memset(at[count], 0, 16);
            if (!(flags & PASSIVE))
                memcpy(at[count], its == INET ? (const void *)"\177\0\0\1" : in6addr_loopback, its == INET ? 4 : 16);
            count++;
        }
    } else if (inet_aton(name, (u32 *)at[0])) {
        if (family == INET6)
            return -9;
        families[count++] = INET;
    } else if (inet_pton(INET6, name, at[0]) > 0) {
        if (family == INET)
            return -9;
        families[count++] = INET6;
    } else if (flags & NUMERIC_HOST) {
        return NO_NAME;
    } else if (!__lasm_is_here(name)) {
        int maps = family == INET6 && flags & MAPPED;
        if (family == INET6 && !maps || !resolves(name, at[0] + 12 * maps))
            return NO_NAME;
        if (maps)
            memcpy(at[0], "\0\0\0\0\0\0\0\0\0\0\377\377", 12);
        families[count++] = maps ? INET6 : INET;
    } else {
        for (int i = 0; i < 2; i++) {
            int its = i ? INET : INET6;
            if (family && family != its)
                continue;
            families[count] = its;
            memcpy(at[count++], its == INET ? (const void *)"\177\0\0\1" : in6addr_loopback, its == INET ? 4 : 16);
        }
    }
    info *first = 0, **last = &first;
    for (int i = 0; i < count; i++)
        for (int k = 0; k < 3; k++) {
            if (!(over >> k & 1) || hints->kind && hints->kind != kinds[2 * k]
                || hints->protocol && kinds[2 * k + 1] && hints->protocol != kinds[2 * k + 1])
                continue;
            int size = families[i] == INET ? sizeof(name4) : sizeof(name6);
            info *one = calloc(1, sizeof *one + sizeof(name6));
            if (!one) {
                freeaddrinfo(first);
                return MEMORY;
            }
            name6 *to = (name6 *)(one + 1);
            to->family = families[i];
            to->port = htons(port);
            if (families[i] == INET)
                ((name4 *)to)->host = *(u32 *)at[i];
            else
                memcpy(to->host, at[i], 16);
            *one = (info) { flags, families[i], kinds[2 * k], kinds[2 * k + 1] ? kinds[2 * k + 1] : hints->protocol, size, to };
            if (flags & CANONICAL && !first && (one->canonical = malloc(strlen(name) + 1)))
                strcpy(one->canonical, name);
            *last = one;
            last = &one->next;
        }
    if (!first)
        return hints->protocol || !wanted ? KIND : SERVICE;
    *found = first;
    return 0;
}
int getnameinfo(const void *from, length size, char *name, length room, char *wanted, length space, int flags)
{
    enum { AS_NUMBER = 1, SERVICE_AS_NUMBER = 2, NEEDS_NAME = 8, FOR_DATAGRAMS = 16 };
    const name6 *at = from;
    if (size < sizeof(name4) || at->family != INET && (at->family != INET6 || size < 24))
        return FAMILY;
    if (name && room) {
        const u8 *its = at->family == INET ? (const u8 *)&((const name4 *)at)->host : at->host;
        char text[256];
        if (!(flags & AS_NUMBER) && __lasm_loops(at->family, its))
            strcpy(text, "localhost");
        else if (!(flags & AS_NUMBER) && at->family == INET && named(its, text, sizeof text))
            ;
        else if (flags & NEEDS_NAME)
            return NO_NAME;
        else
            inet_ntop(at->family, its, text, sizeof text);
        if (strlen(text) >= room)
            return OVERFLOW;
        strcpy(name, text);
    }
    if (wanted && space) {
        int port = ntohs(at->port);
        service *s = flags & SERVICE_AS_NUMBER ? 0 : getservbyport(at->port, flags & FOR_DATAGRAMS ? "udp" : "tcp");
        if ((s ? snprintf(wanted, space, "%s", s->name) : snprintf(wanted, space, "%d", port)) >= space)
            return OVERFLOW;
    }
    return 0;
}

u32 if_nametoindex(const char *name)
{
    if (!strcmp(name, "lo"))
        return 1;
    __lasm_errno = 19;
    return 0;
}
char *if_indextoname(u32 index, char *to)
{
    if (index == 1)
        return strcpy(to, "lo");
    __lasm_errno = ENXIO;
    return 0;
}
typedef struct link {
    struct link *next;
    char *name;
    u32 flags;
    void *at, *mask, *to, *data;
} link;
int getifaddrs(link **found)
{
    struct both {
        link four, six;
        name4 at4, mask4;
        name6 at6, mask6;
    } *all = calloc(1, sizeof *all);
    if (!all)
        return -1;
    // IFF_UP, IFF_LOOPBACK and IFF_RUNNING.
    all->four = (link) { &all->six, "lo", 0x49, &all->at4, &all->mask4 };
    all->six = (link) { 0, "lo", 0x49, &all->at6, &all->mask6 };
    all->at4 = (name4) { INET, 0, htonl(0x7F000001) };
    all->mask4 = (name4) { INET, 0, htonl(0xFF000000) };
    all->at6.family = all->mask6.family = INET6;
    all->at6.host[15] = 1;
    memset(all->mask6.host, 255, 16);
    *found = &all->four;
    return 0;
}
void freeifaddrs(link *all) { free(all); }
