// exit: 0
#include <pthread.h>
#include <stdio.h>
#include <string.h>
#include <iconv.h>
#include <locale.h>
#include <time.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>
#include <sys/eventfd.h>
static void *one(void *which) {
    char out[64] = "", *to = out; size_t room = 63;
    switch ((long)which) {
    case 0: { eventfd_t v = 0; int fd = eventfd(3, 0); eventfd_read(fd, &v); printf("event %d\n", (int)v); break; }
    case 1: { char in[] = "\xe3\x81\x82", *from = in; size_t left = 3; iconv_t c = iconv_open("SHIFT_JIS", "UTF-8"); iconv(c, &from, &left, &to, &room); printf("iconv %02x%02x\n", (unsigned char)out[0], (unsigned char)out[1]); break; }
    case 2: { printf("locale %s\n", setlocale(LC_ALL, "de_DE.UTF-8") ? "ok" : "no"); printf("%.2f %d\n", 1.5, strcoll("a", "B") < 0); break; }
    case 3: { setenv("TZ", "Asia/Tokyo", 1); tzset(); time_t t = 0; struct tm m; localtime_r(&t, &m); printf("hour %d\n", m.tm_hour); break; }
    case 4: { FILE *f = popen("echo hi | sed s/h/H/", "r"); if (f && fgets(out, 60, f)) printf("pipe %s", out); if (f) pclose(f); break; }
    }
    fflush(stdout);
    return 0;
}
int main(void) {
    for (long i = 0; i < 5; i++) {
        pthread_t thread;
        pthread_create(&thread, 0, one, (void *)i);
        pthread_join(thread, 0);
    }
    for (long i = 0; i < 5; i++) {
        if (!fork()) {
            one((void *)i);
            _exit(0);
        }
        wait(0);
    }
    return 0;
}
