#include <cerrno>
#include <cstdlib>
#include <fcntl.h>
#include <filesystem>
#include <sys/stat.h>
#include <unistd.h>
#include <utility>
#include <vector>

extern "C" {
extern __thread int __lasm_errno;
struct folder;
struct entry {
    unsigned long long id;
    long long at;
    unsigned short size;
    unsigned char kind;
    char name[];
};
entry *readdir64(folder *);
struct moment {
    long long seconds;
    unsigned nanoseconds, unused;
};
// What `statx` fills in.
struct about {
    unsigned mask, block;
    unsigned long long attributes;
    unsigned links, user, group;
    unsigned short mode, unused;
    unsigned long long id, size, blocks, known;
    moment read, born, changed, written;
    unsigned rest[32];
};
int __lasm_statx(int folder, const char *path, int flags, about *to);
int __lasm_stamp(const char *path, long long seconds, long nanoseconds);
int __lasm_space(const char *path, unsigned long long to[3]);
long __lasm_resize(const char *path, unsigned long long size);
}
extern "C" folder *__lasm_opendir(const char *path) __asm__("opendir");
extern "C" int __lasm_closedir(folder *) __asm__("closedir");

namespace std::filesystem {
namespace {
enum { HERE = -100, NO_FOLLOW = 0x100 };
using text = const char *;

bool fails(int r, error_code &why)
{
    if (r < 0)
        why.assign(__lasm_errno, generic_category());
    else
        why.clear();
    return r < 0;
}
bool look(const path &p, about &to, error_code &why, int flags = 0) { return !fails(__lasm_statx(HERE, p.c_str(), flags, &to), why); }
bool absent(const error_code &why) { return why.value() == ENOENT || why.value() == ENOTDIR; }
error_code because(errc why) { return make_error_code(why); }
file_type type_of(unsigned mode)
{
    switch (mode >> 12) {
    case 8: return file_type::regular;
    case 4: return file_type::directory;
    case 10: return file_type::symlink;
    case 6: return file_type::block;
    case 2: return file_type::character;
    case 1: return file_type::fifo;
    case 12: return file_type::socket;
    default: return file_type::unknown;
    }
}
file_status status_with(const path &p, error_code &why, int flags)
{
    about is;
    if (look(p, is, why, flags))
        return file_status(type_of(is.mode), perms(is.mode & 07777));
    if (absent(why))
        return file_status(file_type::not_found);
    return file_status(why.value() == EOVERFLOW ? file_type::unknown : file_type::none);
}
[[noreturn]] void fail(text what, const path &p, const error_code &why) { throw filesystem_error(what, p, why); }
[[noreturn]] void fail(text what, const path &p, const path &q, const error_code &why) { throw filesystem_error(what, p, q, why); }
// What is there, with nothing being no error.
file_status found(const path &p, error_code &why, int flags = 0)
{
    file_status is = status_with(p, why, flags);
    if (is.type() == file_type::not_found)
        why.clear();
    return is;
}
template <class T> bool has(T all, T one) { return (all & one) != T::none; }
file_time_type time_of(const moment &at)
{
    // The file clock counts from 2174.
    return file_time_type(chrono::duration_cast<file_time_type::duration>(chrono::seconds(at.seconds - 6437664000) + chrono::nanoseconds(at.nanoseconds)));
}
}

file_status status(const path &p, error_code &why) noexcept { return status_with(p, why, 0); }
file_status symlink_status(const path &p, error_code &why) noexcept { return status_with(p, why, NO_FOLLOW); }
file_status status(const path &p)
{
    error_code why;
    file_status is = status(p, why);
    if (is.type() == file_type::none)
        fail("status", p, why);
    return is;
}
file_status symlink_status(const path &p)
{
    error_code why;
    file_status is = symlink_status(p, why);
    if (is.type() == file_type::none)
        fail("symlink_status", p, why);
    return is;
}

path current_path(error_code &why)
{
    path made;
    char *at = getcwd(nullptr, 0);
    if (!fails(at ? 0 : -1, why))
        made = at;
    free(at);
    return made;
}
path current_path()
{
    error_code why;
    path made = current_path(why);
    if (why)
        throw filesystem_error("cannot get current path", why);
    return made;
}
void current_path(const path &p, error_code &why) noexcept { fails(chdir(p.c_str()), why); }
void current_path(const path &p)
{
    error_code why;
    current_path(p, why);
    if (why)
        throw filesystem_error("cannot set current path", why);
}

path absolute(const path &p, error_code &why)
{
    if (p.empty()) {
        why = because(errc::invalid_argument);
        return {};
    }
    why.clear();
    if (p.is_absolute())
        return p;
    path made = current_path(why);
    return why ? path() : made /= p;
}
path absolute(const path &p)
{
    error_code why;
    path made = absolute(p, why);
    if (why)
        fail("cannot make absolute path", p, why);
    return made;
}
path canonical(const path &p, error_code &why)
{
    path made;
    char *at = realpath(p.c_str(), nullptr);
    if (!fails(at ? 0 : -1, why))
        made = at;
    free(at);
    return made;
}
path canonical(const path &p)
{
    error_code why;
    path made = canonical(p, why);
    if (why)
        fail("cannot make canonical path", p, why);
    return made;
}
path weakly_canonical(const path &p, error_code &why)
{
    path made;
    file_status is = found(p, why);
    if (exists(is))
        return canonical(p, why);
    if (why)
        return made;
    auto rest = p.begin();
    for (; rest != p.end(); ++rest) {
        path next = made / *rest;
        if (!exists(found(next, why)))
            break;
        swap(made, next);
    }
    if (why)
        return {};
    if (!made.empty())
        made = canonical(made, why);
    if (why)
        return {};
    for (; rest != p.end(); ++rest)
        made /= *rest;
    return made.lexically_normal();
}
path weakly_canonical(const path &p)
{
    status(p);
    error_code why;
    path made = weakly_canonical(p, why);
    if (why)
        fail("weakly_canonical", p, why);
    return made;
}
path relative(const path &p, const path &from, error_code &why)
{
    path made = weakly_canonical(p, why);
    if (why)
        return {};
    const path base = weakly_canonical(from, why);
    return why ? path() : made.lexically_relative(base);
}
path relative(const path &p, const path &from) { return weakly_canonical(p).lexically_relative(weakly_canonical(from)); }
path proximate(const path &p, const path &from, error_code &why)
{
    path made = weakly_canonical(p, why);
    if (why)
        return {};
    const path base = weakly_canonical(from, why);
    return why ? path() : made.lexically_proximate(base);
}
path proximate(const path &p, const path &from) { return weakly_canonical(p).lexically_proximate(weakly_canonical(from)); }
static path temporary(error_code &why)
{
    path made = "/tmp";
    for (text name : { "TMPDIR", "TMP", "TEMP", "TEMPDIR" })
        if (text set = getenv(name)) {
            made = set;
            break;
        }
    const file_status is = status(made, why);
    if (!why && !is_directory(is))
        why = because(errc::not_a_directory);
    return made;
}
path temp_directory_path(error_code &why)
{
    path made = temporary(why);
    return why ? path() : made;
}
path temp_directory_path()
{
    error_code why;
    path made = temporary(why);
    if (why)
        fail("temp_directory_path", made, why);
    return made;
}
path read_symlink(const path &p, error_code &why)
{
    about is;
    if (!look(p, is, why, NO_FOLLOW))
        return {};
    if (type_of(is.mode) != file_type::symlink) {
        why = because(errc::invalid_argument);
        return {};
    }
    string to(is.size + 1, '\0');
    const ssize_t size = readlink(p.c_str(), to.data(), to.size());
    if (fails(size < 0 ? -1 : 0, why))
        return {};
    to.resize(size);
    return path(std::move(to));
}
path read_symlink(const path &p)
{
    error_code why;
    path made = read_symlink(p, why);
    if (why)
        fail("read_symlink", p, why);
    return made;
}

uintmax_t file_size(const path &p, error_code &why) noexcept
{
    about is;
    if (!look(p, is, why))
        return -1;
    const file_type type = type_of(is.mode);
    if (type == file_type::regular)
        return is.size;
    why = because(type == file_type::directory ? errc::is_a_directory : errc::not_supported);
    return -1;
}
uintmax_t file_size(const path &p)
{
    error_code why;
    const uintmax_t size = file_size(p, why);
    if (why)
        fail("cannot get file size", p, why);
    return size;
}
uintmax_t hard_link_count(const path &p, error_code &why) noexcept
{
    about is;
    return look(p, is, why) ? is.links : -1;
}
uintmax_t hard_link_count(const path &p)
{
    error_code why;
    const uintmax_t count = hard_link_count(p, why);
    if (why)
        fail("cannot get link count", p, why);
    return count;
}
file_time_type last_write_time(const path &p, error_code &why) noexcept
{
    about is;
    return look(p, is, why) ? time_of(is.written) : file_time_type::min();
}
file_time_type last_write_time(const path &p)
{
    error_code why;
    const file_time_type at = last_write_time(p, why);
    if (why)
        fail("cannot get file time", p, why);
    return at;
}
void last_write_time(const path &p, file_time_type at, error_code &why) noexcept
{
    const auto whole = chrono::floor<chrono::seconds>(at.time_since_epoch());
    const long rest = chrono::duration_cast<chrono::nanoseconds>(at.time_since_epoch() - whole).count();
    fails(__lasm_stamp(p.c_str(), whole.count() + 6437664000, rest), why);
}
void last_write_time(const path &p, file_time_type at)
{
    error_code why;
    last_write_time(p, at, why);
    if (why)
        fail("cannot set file time", p, why);
}
space_info space(const path &p, error_code &why) noexcept
{
    unsigned long long is[3];
    if (fails(__lasm_space(p.c_str(), is), why))
        return { uintmax_t(-1), uintmax_t(-1), uintmax_t(-1) };
    return { is[0], is[1], is[2] };
}
space_info space(const path &p)
{
    error_code why;
    const space_info is = space(p, why);
    if (why)
        fail("cannot get free space", p, why);
    return is;
}
bool equivalent(const path &p, const path &q, error_code &why) noexcept
{
    about a, b;
    return look(p, a, why) && look(q, b, why) && a.id == b.id;
}
bool equivalent(const path &p, const path &q)
{
    error_code why;
    const bool same = equivalent(p, q, why);
    if (why)
        fail("cannot check file equivalence", p, q, why);
    return same;
}
bool is_empty(const path &p, error_code &why)
{
    const file_status is = status(p, why);
    if (why)
        return false;
    if (is_directory(is)) {
        const directory_iterator first(p, why);
        return !why && first == directory_iterator();
    }
    return file_size(p, why) == 0;
}
bool is_empty(const path &p)
{
    error_code why;
    const bool none = is_empty(p, why);
    if (why)
        fail("cannot check if file is empty", p, why);
    return none;
}

void permissions(const path &p, perms to, perm_options how, error_code &why) noexcept
{
    const bool still = (how & perm_options::nofollow) != perm_options {};
    const perm_options way = how & ~perm_options::nofollow;
    const bool adds = way == perm_options::add, removes = way == perm_options::remove;
    if (!adds && !removes && way != perm_options::replace) {
        why = because(errc::invalid_argument);
        return;
    }
    const file_status is = status_with(p, why, still ? NO_FOLLOW : 0);
    if (why)
        return;
    if (still && is_symlink(is)) {
        why = because(errc::operation_not_supported);
        return;
    }
    if (adds)
        to |= is.permissions();
    if (removes)
        to = is.permissions() & ~to;
    fails(fchmodat(HERE, p.c_str(), unsigned(to), 0), why);
}
void permissions(const path &p, perms to, perm_options how)
{
    error_code why;
    permissions(p, to, how, why);
    if (why)
        fail("cannot set permissions", p, why);
}
void rename(const path &from, const path &to, error_code &why) noexcept { fails(::rename(from.c_str(), to.c_str()), why); }
void rename(const path &from, const path &to)
{
    error_code why;
    rename(from, to, why);
    if (why)
        fail("cannot rename", from, to, why);
}
void resize_file(const path &p, uintmax_t size, error_code &why) noexcept
{
    if (size > uintmax_t(numeric_limits<long long>::max()))
        why = because(errc::invalid_argument);
    else
        fails(__lasm_resize(p.c_str(), size), why);
}
void resize_file(const path &p, uintmax_t size)
{
    error_code why;
    resize_file(p, size, why);
    if (why)
        fail("cannot resize file", p, why);
}
bool remove(const path &p, error_code &why) noexcept
{
    if (!fails(::remove(p.c_str()), why))
        return true;
    if (why.value() == ENOENT)
        why.clear();
    return false;
}
bool remove(const path &p)
{
    error_code why;
    const bool gone = remove(p, why);
    if (why)
        fail("cannot remove", p, why);
    return gone;
}
uintmax_t remove_all(const path &p, error_code &why)
{
    const file_status is = symlink_status(p, why);
    if (why.value() == ENOENT) {
        why.clear();
        return 0;
    }
    if (why)
        return -1;
    uintmax_t count = 0;
    if (is_directory(is)) {
        vector<path> inside;
        for (directory_iterator each(p, why); !why && each != directory_iterator(); each.increment(why))
            inside.push_back(each->path());
        for (size_t i = 0; !why && i < inside.size(); i++)
            count += remove_all(inside[i], why);
    }
    if (why)
        return -1;
    count += remove(p, why);
    return why ? -1 : count;
}
uintmax_t remove_all(const path &p)
{
    error_code why;
    if (found(p, why, NO_FOLLOW); why)
        fail("cannot remove", p, why);
    const uintmax_t count = remove_all(p, why);
    if (why)
        fail("cannot remove all", p, why);
    return count;
}

namespace {
bool make_folder(const path &p, unsigned mode, error_code &why)
{
    if (!fails(mkdir(p.c_str(), mode), why))
        return true;
    if (why.value() == EEXIST) {
        error_code unknown;
        if (is_directory(status(p, unknown)))
            why.clear();
    }
    return false;
}
}
bool create_directory(const path &p, error_code &why) noexcept { return make_folder(p, 0777, why); }
bool create_directory(const path &p)
{
    error_code why;
    const bool made = create_directory(p, why);
    if (why)
        fail("cannot create directory", p, why);
    return made;
}
bool create_directory(const path &p, const path &like, error_code &why) noexcept
{
    about is;
    if (!look(like, is, why))
        return false;
    return make_folder(p, is.mode & 07777, why);
}
bool create_directory(const path &p, const path &like)
{
    error_code why;
    const bool made = create_directory(p, like, why);
    if (why)
        fail("cannot create directory", p, why);
    return made;
}
bool create_directories(const path &p, error_code &why)
{
    why.clear();
    if (p.empty()) {
        why = because(errc::invalid_argument);
        return false;
    }
    const file_status is = found(p, why);
    if (is_directory(is))
        return false;
    if (exists(is)) {
        why = because(errc::not_a_directory);
        return false;
    }
    if (why)
        return false;
    bool made = false;
    path at;
    for (const path &each : p) {
        at /= each;
        if (each.empty() || each == "." || each == "..")
            continue;
        const file_status is = found(at, why);
        if (why)
            return false;
        if (is_directory(is))
            continue;
        if (exists(is))
            why = because(errc::not_a_directory);
        else
            made = create_directory(at, why);
        if (why)
            return false;
    }
    return made;
}
bool create_directories(const path &p)
{
    error_code why;
    const bool made = create_directories(p, why);
    if (why)
        fail("cannot create directories", p, why);
    return made;
}
void create_symlink(const path &to, const path &at, error_code &why) noexcept { fails(symlink(to.c_str(), at.c_str()), why); }
void create_symlink(const path &to, const path &at)
{
    error_code why;
    create_symlink(to, at, why);
    if (why)
        fail("cannot create symlink", to, at, why);
}
void create_directory_symlink(const path &to, const path &at, error_code &why) noexcept { create_symlink(to, at, why); }
void create_directory_symlink(const path &to, const path &at)
{
    error_code why;
    create_symlink(to, at, why);
    if (why)
        fail("cannot create directory symlink", to, at, why);
}
void create_hard_link(const path &to, const path &at, error_code &why) noexcept { fails(link(to.c_str(), at.c_str()), why); }
void create_hard_link(const path &to, const path &at)
{
    error_code why;
    create_hard_link(to, at, why);
    if (why)
        fail("cannot create hard link", to, at, why);
}
void copy_symlink(const path &from, const path &to, error_code &why) noexcept
{
    const path target = read_symlink(from, why);
    if (!why)
        create_symlink(target, to, why);
}
void copy_symlink(const path &from, const path &to)
{
    error_code why;
    copy_symlink(from, to, why);
    if (why)
        fail("cannot copy symlink", from, to, why);
}

namespace {
bool several(copy_options how, copy_options group)
{
    const auto set = unsigned(how & group);
    return set & (set - 1);
}
bool odd(copy_options how)
{
    using enum copy_options;
    return several(how, copy_symlinks | skip_symlinks)
        || several(how, directories_only | create_symlinks | create_hard_links);
}
bool pour(const path &from, const path &to, unsigned mode, bool fresh, error_code &why)
{
    const int in = open(from.c_str(), O_RDONLY);
    if (fails(in, why))
        return false;
    const int out = open(to.c_str(), O_WRONLY | O_CREAT | (fresh ? O_EXCL : O_TRUNC), mode & 0777);
    bool bad = fails(out, why);
    char room[4096];
    ssize_t size = 1;
    while (!bad && size > 0) {
        size = read(in, room, sizeof room);
        bad = fails(size < 0 ? -1 : 0, why) || size && fails(write(out, room, size) < 0 ? -1 : 0, why);
    }
    if (!bad)
        fails(fchmod(out, mode & 07777), why);
    close(in);
    if (out >= 0)
        close(out);
    return !why;
}
}
bool copy_file(const path &from, const path &to, copy_options how, error_code &why)
{
    using enum copy_options;
    about source, target;
    error_code unknown;
    const bool there = look(to, target, unknown);
    if (!there && !absent(unknown)) {
        why = unknown;
        return false;
    }
    if (!look(from, source, why))
        return false;
    if (type_of(source.mode) != file_type::regular || there && type_of(target.mode) != file_type::regular) {
        why = because(errc::invalid_argument);
        return false;
    }
    if (there) {
        if (source.id == target.id) {
            why = because(errc::file_exists);
            return false;
        }
        if (has(how, skip_existing))
            return false;
        if (has(how, update_existing)) {
            if (time_of(source.written) <= time_of(target.written))
                return false;
        } else if (!has(how, overwrite_existing)) {
            why = because(errc::file_exists);
            return false;
        }
    }
    return pour(from, to, source.mode, !there, why);
}
bool copy_file(const path &from, const path &to, copy_options how)
{
    error_code why;
    const bool copied = copy_file(from, to, how, why);
    if (why)
        fail("cannot copy file", from, to, why);
    return copied;
}
void copy(const path &from, const path &to, copy_options how, error_code &why)
{
    using enum copy_options;
    if (odd(how)) {
        why = because(errc::invalid_argument);
        return;
    }
    const bool links = has(how, copy_symlinks | skip_symlinks | create_symlinks);
    about source, target {};
    if (!look(from, source, why, links ? NO_FOLLOW : 0) || !look(to, target, why, has(how, skip_symlinks | create_symlinks) ? NO_FOLLOW : 0) && !absent(why))
        return;
    const file_status f(type_of(source.mode)), t(target.mode ? type_of(target.mode) : file_type::not_found);
    if (source.id == target.id) {
        why = because(errc::file_exists);
        return;
    }
    if (is_other(f) || is_other(t)) {
        why = because(errc::invalid_argument);
        return;
    }
    if (is_directory(f) && is_regular_file(t)) {
        why = because(errc::is_a_directory);
        return;
    }
    why.clear();
    if (is_symlink(f)) {
        if (has(how, skip_symlinks))
            return;
        if (!exists(t) && has(how, copy_symlinks))
            copy_symlink(from, to, why);
        else
            why = because(errc::invalid_argument);
    } else if (is_regular_file(f)) {
        if (has(how, directories_only))
            return;
        if (has(how, create_symlinks))
            create_symlink(from, to, why);
        else if (has(how, create_hard_links))
            create_hard_link(from, to, why);
        else
            copy_file(from, is_directory(t) ? to / from.filename() : to, how, why);
    } else if (is_directory(f) && has(how, create_symlinks))
        why = because(errc::is_a_directory);
    else if (is_directory(f) && (has(how, recursive) || how == none)) {
        if (!exists(t) && (create_directory(to, from, why), why))
            return;
        // A mark that is no option keeps the folders inside from being copied without `recursive`.
        if (!has(how, recursive))
            how |= copy_options(4096);
        for (directory_iterator each(from, why); !why && each != directory_iterator(); each.increment(why)) {
            copy(each->path(), to / each->path().filename(), how, why);
            if (why)
                return;
        }
    }
}
void copy(const path &from, const path &to, copy_options how)
{
    error_code why;
    copy(from, to, how, why);
    if (why)
        fail("cannot copy", from, to, why);
}

_GLIBCXX_BEGIN_NAMESPACE_CXX11
struct _Dir {
    folder *stream;
    path at;
    directory_entry now;
    _Dir(folder *f, const path &p) : stream(f), at(p) { }
    _Dir(_Dir &&from) : stream(std::exchange(from.stream, nullptr)), at(std::move(from.at)), now(std::move(from.now)) { }
    ~_Dir()
    {
        if (stream)
            __lasm_closedir(stream);
    }
    bool next(error_code &why)
    {
        why.clear();
        while (true) {
            __lasm_errno = 0;
            const entry *e = readdir64(stream);
            if (!e) {
                fails(__lasm_errno ? -1 : 0, why);
                now = directory_entry();
                return false;
            }
            const string_view name = e->name;
            if (name == "." || name == "..")
                continue;
            now = directory_entry(at / name, e->kind ? type_of(e->kind << 12) : file_type::none);
            return true;
        }
    }
};
_GLIBCXX_END_NAMESPACE_CXX11
namespace {
folder *enter(const path &p, bool skips, error_code &why)
{
    folder *stream = __lasm_opendir(p.c_str());
    if (fails(stream ? 0 : -1, why) && skips && why.value() == EACCES)
        why.clear();
    return stream;
}
}
directory_iterator::directory_iterator(const path &p, directory_options how, error_code *out)
{
    error_code why;
    if (folder *stream = enter(p, has(how, directory_options::skip_permission_denied), why)) {
        auto made = std::make_shared<_Dir>(stream, p);
        if (made->next(why))
            _M_dir.swap(made);
    }
    if (out)
        *out = why;
    else if (why)
        fail("directory iterator cannot open directory", p, why);
}
const directory_entry &directory_iterator::operator*() const noexcept { return _M_dir->now; }
directory_iterator &directory_iterator::increment(error_code &why)
{
    if (!_M_dir)
        why = because(errc::invalid_argument);
    else if (!_M_dir->next(why))
        _M_dir.reset();
    return *this;
}
directory_iterator &directory_iterator::operator++()
{
    if (!_M_dir)
        throw filesystem_error("cannot advance non-dereferenceable directory iterator", because(errc::invalid_argument));
    error_code why;
    if (increment(why); why)
        throw filesystem_error("directory iterator cannot advance", why);
    return *this;
}

struct recursive_directory_iterator::_Dir_stack {
    vector<_Dir> open;
    directory_options how;
    bool pending = true;
    bool skips() const { return has(how, directory_options::skip_permission_denied); }
    // Goes on in the folders above when one ends.
    bool rise(error_code &why)
    {
        while (!open.back().next(why)) {
            if (why)
                return false;
            open.pop_back();
            if (open.empty())
                return false;
        }
        return true;
    }
};
recursive_directory_iterator::recursive_directory_iterator(const path &p, directory_options how, error_code *out)
{
    error_code why;
    if (folder *stream = enter(p, has(how, directory_options::skip_permission_denied), why)) {
        auto made = std::make_shared<_Dir_stack>();
        made->how = how;
        made->open.emplace_back(stream, p);
        if (made->open.back().next(why))
            _M_dirs.swap(made);
    }
    if (out)
        *out = why;
    else if (why)
        fail("recursive directory iterator cannot open directory", p, why);
}
recursive_directory_iterator::~recursive_directory_iterator() = default;
recursive_directory_iterator &recursive_directory_iterator::operator=(const recursive_directory_iterator &) noexcept = default;
recursive_directory_iterator &recursive_directory_iterator::operator=(recursive_directory_iterator &&) noexcept = default;
directory_options recursive_directory_iterator::options() const noexcept { return _M_dirs->how; }
int recursive_directory_iterator::depth() const noexcept { return int(_M_dirs->open.size()) - 1; }
bool recursive_directory_iterator::recursion_pending() const noexcept { return _M_dirs->pending; }
void recursive_directory_iterator::disable_recursion_pending() noexcept { _M_dirs->pending = false; }
const directory_entry &recursive_directory_iterator::operator*() const noexcept { return _M_dirs->open.back().now; }
recursive_directory_iterator &recursive_directory_iterator::increment(error_code &why)
{
    if (!_M_dirs) {
        why = because(errc::invalid_argument);
        return *this;
    }
    why.clear();
    auto &all = *_M_dirs;
    const directory_entry &now = all.open.back().now;
    if (std::exchange(all.pending, true)) {
        const bool follows = has(all.how, directory_options::follow_directory_symlink);
        const file_status is = found(now.path(), why, follows ? 0 : NO_FOLLOW);
        if (!why && is_directory(is))
            if (folder *stream = enter(now.path(), all.skips(), why)) {
                _Dir inside(stream, now.path());
                all.open.push_back(std::move(inside));
            }
    }
    if (why || !all.rise(why))
        _M_dirs.reset();
    return *this;
}
recursive_directory_iterator &recursive_directory_iterator::operator++()
{
    error_code why;
    if (increment(why); why)
        throw filesystem_error("cannot increment recursive directory iterator", why);
    return *this;
}
void recursive_directory_iterator::pop(error_code &why)
{
    if (!_M_dirs) {
        why = because(errc::invalid_argument);
        return;
    }
    why.clear();
    _M_dirs->open.pop_back();
    if (_M_dirs->open.empty() || !_M_dirs->rise(why))
        _M_dirs.reset();
}
void recursive_directory_iterator::pop()
{
    const bool there = bool(_M_dirs);
    error_code why;
    if (pop(why); why)
        throw filesystem_error(there ? "recursive directory iterator cannot pop" : "non-dereferenceable recursive directory iterator cannot pop", why);
}
}
template class std::__shared_ptr<std::filesystem::_Dir>;
template class std::__shared_ptr<std::filesystem::recursive_directory_iterator::_Dir_stack>;
