#include <algorithm>
#include <filesystem>
#include <locale>
#include <new>

namespace std::filesystem {
struct path::_List::_Impl {
    int size;
    alignas(_Cmpt) char room[];
    _Cmpt *parts() { return reinterpret_cast<_Cmpt *>(room); }
};

namespace {
using kind = path::_Type;
using list = path::_List;
using part = path::_Cmpt;

list::_Impl *block(const list &of)
{
    // The kind of a path of one part is in the low bits of its list, which has no block then.
    return reinterpret_cast<list::_Impl *>(reinterpret_cast<uintptr_t>(of._M_impl.get()) & ~uintptr_t(3));
}
void reset(list &to, kind of) { to._M_impl.reset(reinterpret_cast<list::_Impl *>(uintptr_t(of))); }
list::_Impl *room_for(size_t n)
{
    auto made = static_cast<list::_Impl *>(::operator new(sizeof(list::_Impl) + n * sizeof(part)));
    made->size = 0;
    return made;
}
kind kind_of(const path &p) { return p._M_type(); }
const part *last_of(const path &p) { return p._M_cmpts.end() - 1; }
size_t root_of(string_view text) { return !text.empty() && text[0] == '/'; }
size_t after_root(string_view text)
{
    const size_t at = root_of(text) ? text.find_first_not_of('/') : 0;
    return at == text.npos ? text.size() : at;
}
}

void list::_Impl_deleter::operator()(_Impl *p) const noexcept
{
    p = reinterpret_cast<_Impl *>(reinterpret_cast<uintptr_t>(p) & ~uintptr_t(3));
    if (!p)
        return;
    destroy_n(p->parts(), p->size);
    ::operator delete(p);
}
list::_List() { reset(*this, kind::_Filename); }
list::_List(const _List &from)
{
    auto old = block(from);
    if (!old) {
        reset(*this, from.type());
        return;
    }
    // The block frees itself if a copy throws.
    _M_impl.reset(room_for(old->size));
    auto made = block(*this);
    for (; made->size < old->size; made->size++)
        ::new (made->parts() + made->size) part(old->parts()[made->size]);
}
list &list::operator=(const _List &from)
{
    if (this != &from)
        *this = _List(from);
    return *this;
}
const part *list::begin() const noexcept
{
    auto own = block(*this);
    return own ? own->parts() : nullptr;
}
const part *list::end() const noexcept
{
    auto own = block(*this);
    return own ? own->parts() + own->size : nullptr;
}

path::path(string_view text, _Type type) : _M_pathname(text) { reset(_M_cmpts, type); }
part::_Cmpt(string_view text, _Type type, size_t at) : path(text, type), _M_pos(at) { }

void path::_M_split_cmpts()
{
    const string_view text = _M_pathname;
    const size_t start = after_root(text);
    if (text.find('/', start) == text.npos && (!start || start == text.size())) {
        reset(_M_cmpts, start ? kind::_Root_dir : kind::_Filename);
        return;
    }
    size_t count = root_of(text) + (text.back() == '/');
    for (size_t i = start; i < text.size(); i++)
        count += text[i] != '/' && (i == start || text[i - 1] == '/');
    list made;
    made._M_impl.reset(room_for(count));
    auto to = block(made);
    auto add = [&](string_view what, kind type, size_t at) { ::new (to->parts() + to->size) part(what, type, at), to->size++; };
    if (start)
        add(text.substr(0, 1), kind::_Root_dir, 0);
    for (size_t at = start; at < text.size();) {
        size_t end = text.find('/', at);
        end = end == text.npos ? text.size() : end;
        add(text.substr(at, end - at), kind::_Filename, at);
        at = min(text.find_first_not_of('/', end), text.size());
    }
    if (text.back() == '/')
        add({}, kind::_Filename, text.size());
    _M_cmpts = std::move(made);
}

path &path::operator=(const path &from)
{
    if (this != &from)
        *this = path(from);
    return *this;
}
path &path::operator/=(const path &with)
{
    if (this == &with)
        return *this /= path(with);
    _M_append(with._M_pathname);
    return *this;
}
path &path::operator+=(const path &with)
{
    _M_concat(string_type(with._M_pathname));
    return *this;
}
void path::_M_append(string_view with)
{
    string_type made(with);
    if (!root_of(with))
        made.insert(0, has_filename() ? _M_pathname + '/' : _M_pathname);
    _M_pathname = std::move(made);
    _M_split_cmpts();
}
void path::_M_concat(string_view with)
{
    _M_pathname += with;
    _M_split_cmpts();
}

path &path::remove_filename()
{
    if (has_filename()) {
        _M_pathname.resize(kind_of(*this) == kind::_Multi ? last_of(*this)->_M_pos : 0);
        _M_split_cmpts();
    }
    return *this;
}
path &path::replace_filename(const path &with)
{
    path to(with);
    return remove_filename() /= to;
}
path &path::replace_extension(const path &with)
{
    string_type to = with._M_pathname;
    if (auto [name, at] = _M_find_extension(); name && at != name->npos)
        _M_pathname.resize(_M_pathname.size() - (name->size() - at));
    if (!to.empty() && to[0] != '.')
        to.insert(0, 1, '.');
    _M_concat(to);
    return *this;
}

int path::compare(const path &with) const noexcept
{
    const string_view a = _M_pathname, b = with._M_pathname;
    if (root_of(a) != root_of(b))
        return root_of(a) ? 1 : -1;
    auto i = begin(), j = with.begin();
    for (; i != end() && j != with.end(); ++i, ++j) {
        // The kinds of root were compared above, and "//" is the same one as "/".
        if (kind_of(*i) == kind::_Root_dir)
            continue;
        if (int order = i->_M_pathname.compare(j->_M_pathname))
            return order;
    }
    return (i != end()) - (j != with.end());
}
int path::compare(string_view with) const noexcept { return compare(path(with)); }
size_t hash_value(const path &p) noexcept
{
    size_t all = 0;
    for (const path &each : p)
        all ^= hash<string>()(each.native()) + 0x9e3779b9 + (all << 6) + (all >> 2);
    return all;
}

path path::root_name() const { return {}; }
path path::root_directory() const { return has_root_directory() ? path(string_view("/"), kind::_Root_dir) : path(); }
path path::root_path() const { return root_directory(); }
path path::relative_path() const { return path(string_view(_M_pathname).substr(after_root(_M_pathname))); }
path path::parent_path() const
{
    if (!has_relative_path())
        return *this;
    if (kind_of(*this) != kind::_Multi)
        return {};
    const part *before = last_of(*this) - 1;
    return path(string_view(_M_pathname).substr(0, before->_M_pos + before->_M_pathname.size()));
}
bool path::has_root_name() const noexcept { return false; }
bool path::has_root_directory() const noexcept { return root_of(_M_pathname); }
bool path::has_root_path() const noexcept { return root_of(_M_pathname); }
bool path::has_relative_path() const noexcept { return after_root(_M_pathname) < _M_pathname.size(); }
bool path::has_parent_path() const noexcept { return has_root_directory() || kind_of(*this) == kind::_Multi; }
bool path::has_filename() const noexcept { return !_M_pathname.empty() && _M_pathname.back() != '/'; }

pair<const path::string_type *, size_t> path::_M_find_extension() const noexcept
{
    if (!has_filename())
        return { nullptr, string_type::npos };
    const string_type *name = kind_of(*this) == kind::_Multi ? &last_of(*this)->_M_pathname : &_M_pathname;
    const size_t at = name->rfind('.');
    return { name, at == 0 || *name == ".." ? string_type::npos : at };
}

path path::lexically_normal() const
{
    if (kind_of(*this) == kind::_Root_dir)
        return *this;
    string_type made(root_of(_M_pathname), '/');
    // Where the last name starts.
    auto last = [&] {
        const size_t end = made.size() - (!made.empty() && made.back() == '/');
        return end ? made.rfind('/', end - 1) + 1 : made.size();
    };
    for (const path &each : *this) {
        const string_view name = each._M_pathname;
        if (kind_of(each) == kind::_Root_dir)
            continue;
        const size_t at = last();
        const bool up = made.compare(at, 2, "..") == 0 && (made.size() == at + 2 || made[at + 2] == '/');
        if (name == ".." && at < made.size() && !up)
            made.resize(at);
        else if (name == ".." && has_root_directory())
            continue;
        else {
            if (!made.empty() && made.back() != '/')
                made += '/';
            if (name != ".")
                made += name;
        }
    }
    const size_t at = last();
    if (made.compare(at, string_type::npos, "../") == 0)
        made.pop_back();
    return made.empty() && !empty() ? path(".") : path(std::move(made));
}
path path::lexically_relative(const path &base) const
{
    if (has_root_directory() != base.has_root_directory())
        return {};
    auto [mine, its] = mismatch(begin(), end(), base.begin(), base.end());
    if (mine == end() && its == base.end())
        return ".";
    int up = 0;
    for (; its != base.end(); ++its)
        up += *its == ".." ? -1 : !its->empty() && *its != ".";
    if (up < 0)
        return {};
    if (!up && (mine == end() || mine->empty()))
        return ".";
    path made;
    while (up--)
        made /= "..";
    for (; mine != end(); ++mine)
        made /= *mine;
    return made;
}
path path::lexically_proximate(const path &base) const
{
    path made = lexically_relative(base);
    return made.empty() ? *this : made;
}

path::string_type path::_S_convert_loc(const char *first, const char *last, const locale &with)
{
    auto &rules = use_facet<codecvt<wchar_t, char, mbstate_t>>(with);
    std::wstring wide;
    if (!__str_codecvt_in_all(first, last, wide, rules))
        __detail::__throw_conversion_error();
    return string_type(_S_convert(wide.data(), wide.data() + wide.size()));
}

struct filesystem_error::_Impl {
    path one, two;
    string what;
    _Impl(string_view text, const path *a, const path *b)
    {
        what.append("filesystem error: ").append(text);
        if (a)
            what.append(" [").append((one = *a).native()).append("]");
        if (b)
            what.append(" [").append((two = *b).native()).append("]");
    }
};
filesystem_error::filesystem_error(const string &text, error_code why)
    : system_error(why, text), _M_impl(make_shared<_Impl>(system_error::what(), nullptr, nullptr)) { }
filesystem_error::filesystem_error(const string &text, const path &a, error_code why)
    : system_error(why, text), _M_impl(make_shared<_Impl>(system_error::what(), &a, nullptr)) { }
filesystem_error::filesystem_error(const string &text, const path &a, const path &b, error_code why)
    : system_error(why, text), _M_impl(make_shared<_Impl>(system_error::what(), &a, &b)) { }
filesystem_error::~filesystem_error() = default;
const path &filesystem_error::path1() const noexcept { return _M_impl->one; }
const path &filesystem_error::path2() const noexcept { return _M_impl->two; }
const char *filesystem_error::what() const noexcept { return _M_impl->what.c_str(); }
}
template class std::__shared_ptr<const std::filesystem::filesystem_error::_Impl>;
