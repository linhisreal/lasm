#include "base.h"

// A `FILE`. glibc's headers read the first words and the two pairs of pointers of theirs, so those are at the
// same places and stay 0, which makes such code call `__uflow` and `__overflow`.
enum { ENDED = 16, FAILED = 32, BACK = 8, STREAMS = 64 };
typedef struct {
    int flags;
    char *next, *end;
    int fd;
    // What to call for one that is no file, or 0.
    const struct behind *behind;
    char *put, *put_end;
    // The characters put back.
    u8 back[BACK];
    int count;
} stream;
typedef struct behind {
    void *with;
    long (*read)(void *with, char *to, size_t n);
    long (*write)(void *with, const char *from, size_t n);
    int (*seek)(void *with, i64 *at, int whence);
    int (*close)(void *with);
} behind;
// The first three, and by its number any other.
extern stream __lasm_standard[3], __lasm_streams[STREAMS];
extern stream *stdin, *stdout, *stderr;
INLINE int numbered(const void *file)
{
    // Inside the library a file may also be given by its number.
    return (uptr)file < 4096;
}
INLINE int fd_of(const void *file) { return numbered(file) ? (int)(uptr)file : ((const stream *)file)->fd; }
