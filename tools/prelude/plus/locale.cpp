#include <clocale>
#include <cstdlib>
#include <cstring>
#include <locale>

#include "facets.h"

namespace std {
// Which name of a locale each category goes by, and what `locale::name` calls it.
static const char kinds[][18] = { "LC_CTYPE", "LC_NUMERIC", "LC_TIME", "LC_COLLATE", "LC_MONETARY", "LC_MESSAGES",
    "LC_PAPER", "LC_NAME", "LC_ADDRESS", "LC_TELEPHONE", "LC_MEASUREMENT", "LC_IDENTIFICATION" };
enum { NAMES = 12, NEXT = NAMES, BEFORE, FROM, SLOTS = FROM + NAMES, ROOM = KNOWN_FACETS + 32 };

static const locale::facet *own_facets[ROOM], *own_caches[ROOM];
static const char *own_names[SLOTS] = { "C" };
struct impl {
    int count;
    const locale::facet **facets;
    size_t size;
    const locale::facet **caches;
    const char **names;
};
extern impl __lasm_classic;
// The streams that are there from the start hold it uncounted, so it is never given back.
impl __lasm_classic = { 1 << 30, own_facets, ROOM, own_caches, own_names };
extern impl *__lasm_global;
impl *__lasm_global = &__lasm_classic;
extern const known *__lasm_seen[KNOWN_FACETS];
const known *__lasm_seen[KNOWN_FACETS];
extern size_t __lasm_ids;
size_t __lasm_ids = KNOWN_FACETS;

static locale::_Impl *classic() { return reinterpret_cast<locale::_Impl *>(&__lasm_classic); }
static bool is_c(const char *name) { return !name || !strcmp(name, "C") || !strcmp(name, "POSIX"); }
static char *copy(const char *name)
{
    return name ? strcpy(new char[strlen(name) + 1], name) : nullptr;
}
static void replace(char *&name, const char *with)
{
    char *old = name;
    name = copy(with);
    delete[] old;
}

// Set by whatever makes a locale by its name, so that only programs that do have the code for it.
extern const locale::facet *(*__lasm_named)(const known *, const char *);
const locale::facet *(*__lasm_named)(const known *, const char *);
static const locale::facet *named(const known *k, const char *name)
{
    __c_locale l;
    locale::facet::_S_create_c_locale(l, name);
    const locale::facet *f = k->make(l);
    locale::facet::_S_destroy_c_locale(l);
    return f;
}

static void fill(impl *in, const known *k)
{
    // A facet is made only once something asks for its kind, so a program holds just the kinds it uses.
    const char *name = in->names[FROM + k->kind];
    const locale::facet *f = is_c(name) ? __lasm_classic.facets[k->index - 1] : nullptr;
    if (!f)
        f = is_c(name) ? k->make(nullptr) : __lasm_named(k, name);
    if (!f)
        f = __lasm_classic.facets[k->index - 1];
    f->_M_add_reference();
    in->facets[k->index - 1] = f;
}
size_t locale::id::_M_id() const throw()
{
    if (!_M_index)
        _M_index = ++__lasm_ids;
    const size_t at = _M_index - 1;
    if (at < KNOWN_FACETS && !__lasm_classic.facets[at]) {
        const known *k = __lasm_seen[at] = reinterpret_cast<const known *>(this);
        for (impl *in = &__lasm_classic; in; in = reinterpret_cast<impl *>(const_cast<char *>(in->names[NEXT])))
            if (!in->facets[at])
                fill(in, k);
    }
    return at;
}

locale::facet::~facet() { }
__c_locale locale::facet::_S_get_c_locale() { return &__lasm_c_locale; }
const char *locale::facet::_S_get_c_name() throw() { return "C"; }
void locale::facet::_S_create_c_locale(__c_locale &to, const char *name, __c_locale old)
{
    to = newlocale(LC_ALL_MASK, name, old);
    if (!to)
        __throw_runtime_error("locale::facet::_S_create_c_locale name not valid");
}
__c_locale locale::facet::_S_clone_c_locale(__c_locale &from) throw() { return duplocale(from); }
void locale::facet::_S_destroy_c_locale(__c_locale &l)
{
    if (l && l != &__lasm_c_locale)
        freelocale(l);
    l = 0;
}
__c_locale locale::facet::_S_lc_ctype_c_locale(__c_locale from, const char *name)
{
    __c_locale to = duplocale(from);
    if (!to)
        __throw_runtime_error("locale::facet::_S_lc_ctype_c_locale duplocale error");
    __c_locale changed = newlocale(LC_CTYPE_MASK, name, to);
    if (!changed) {
        freelocale(to);
        __throw_runtime_error("locale::facet::_S_lc_ctype_c_locale newlocale error");
    }
    return changed;
}

static void link(locale::_Impl *i)
{
    char **names = i->_M_names, *next = __lasm_classic.names[NEXT] ? const_cast<char *>(__lasm_classic.names[NEXT]) : nullptr;
    names[NEXT] = next;
    names[BEFORE] = reinterpret_cast<char *>(&__lasm_classic);
    if (next)
        reinterpret_cast<locale::_Impl *>(next)->_M_names[BEFORE] = reinterpret_cast<char *>(i);
    __lasm_classic.names[NEXT] = reinterpret_cast<char *>(i);
}
static void empty(locale::_Impl *i, size_t size)
{
    i->_M_facets_size = size;
    i->_M_facets = new const locale::facet *[size]();
    i->_M_caches = new const locale::facet *[size]();
    i->_M_names = new char *[SLOTS]();
}
locale::_Impl::_Impl(size_t count) throw() : _M_refcount(count) { }
locale::_Impl::_Impl(const _Impl &from, size_t count) : _M_refcount(count)
{
    empty(this, from._M_facets_size);
    for (size_t n = 0; n < _M_facets_size; n++) {
        if ((_M_facets[n] = from._M_facets[n]))
            _M_facets[n]->_M_add_reference();
        if ((_M_caches[n] = from._M_caches[n]))
            _M_caches[n]->_M_add_reference();
    }
    for (int n = 0; n < NAMES; n++) {
        _M_names[n] = copy(from._M_names[n]);
        _M_names[FROM + n] = copy(from._M_names[FROM + n]);
    }
    link(this);
}
locale::_Impl::_Impl(const char *name, size_t count) : _M_refcount(count)
{
    empty(this, ROOM);
    __lasm_named = named;
    // Numbers are read and written without naming these ids.
    numpunct<char>::id._M_id();
    numpunct<wchar_t>::id._M_id();
    // One name for all, or `LC_CTYPE=...;LC_NUMERIC=...` with one for each.
    if (!strchr(name, ';')) {
        _M_names[0] = copy(name);
        for (int n = 0; n < NAMES; n++)
            _M_names[FROM + n] = copy(name);
    } else {
        for (int n = 0; n < NAMES; n++) {
            const size_t key = strlen(kinds[n]);
            const char *at = name;
            while (at && (strncmp(at, kinds[n], key) || at[key] != '='))
                if ((at = strchr(at, ';')))
                    at++;
            string own = "C";
            if (at) {
                const char *end = strchr(at += key + 1, ';');
                own.assign(at, end ? end - at : strlen(at));
            }
            _M_names[n] = copy(own.c_str());
            _M_names[FROM + n] = copy(own.c_str());
        }
    }
    for (const known *k : __lasm_seen)
        if (k)
            fill(reinterpret_cast<impl *>(this), k);
    link(this);
}
locale::_Impl::~_Impl() throw()
{
    for (size_t n = 0; n < _M_facets_size; n++) {
        if (_M_facets[n])
            _M_facets[n]->_M_remove_reference();
        if (_M_caches[n])
            _M_caches[n]->_M_remove_reference();
    }
    char *next = _M_names[NEXT], *before = _M_names[BEFORE];
    reinterpret_cast<_Impl *>(before)->_M_names[NEXT] = next;
    if (next)
        reinterpret_cast<_Impl *>(next)->_M_names[BEFORE] = before;
    for (int n = 0; n < NAMES; n++) {
        delete[] _M_names[n];
        delete[] _M_names[FROM + n];
    }
    delete[] _M_facets;
    delete[] _M_caches;
    delete[] _M_names;
}
static void forget(locale::_Impl *i)
{
    for (size_t n = 0; n < i->_M_facets_size; n++)
        if (const locale::facet *cache = i->_M_caches[n]) {
            i->_M_caches[n] = nullptr;
            cache->_M_remove_reference();
        }
}
void locale::_Impl::_M_install_facet(const id *which, const facet *f)
{
    if (!f)
        return;
    const size_t at = which->_M_id();
    if (at >= _M_facets_size) {
        const size_t size = at + 16;
        const facet **facets = new const facet *[size](), **caches = new const facet *[size]();
        memcpy(facets, _M_facets, _M_facets_size * sizeof *facets);
        memcpy(caches, _M_caches, _M_facets_size * sizeof *caches);
        delete[] _M_facets;
        delete[] _M_caches;
        _M_facets = facets;
        _M_caches = caches;
        _M_facets_size = size;
    }
    f->_M_add_reference();
    if (_M_facets[at])
        _M_facets[at]->_M_remove_reference();
    _M_facets[at] = f;
    forget(this);
}
void locale::_Impl::_M_install_cache(const facet *cache, size_t at)
{
    if (_M_caches[at]) {
        delete cache;
        return;
    }
    cache->_M_add_reference();
    _M_caches[at] = cache;
}
void locale::_Impl::_M_replace_facet(const _Impl *from, const id *which)
{
    const size_t at = which->_M_id();
    if (at >= from->_M_facets_size || !from->_M_facets[at])
        __throw_runtime_error("locale::_Impl::_M_replace_facet");
    _M_install_facet(which, from->_M_facets[at]);
}
void locale::_Impl::_M_replace_categories(const _Impl *from, category which)
{
    static const char kind_of[] = { 0, 1, 3, 2, 4, 5 };
    int kinds = 0;
    for (int bit = 0; bit < 6; bit++)
        if (which >> bit & 1)
            kinds |= 1 << kind_of[bit];
    // What a C locale calls the paper and the like goes with its messages.
    for (const known *k : __lasm_seen)
        if (k && kinds >> k->kind & 1) {
            const facet *f = from->_M_facets[k->index - 1];
            f->_M_add_reference();
            _M_facets[k->index - 1]->_M_remove_reference();
            _M_facets[k->index - 1] = f;
        }
    forget(this);
    const bool named = _M_names[0] && from->_M_names[0];
    if (!named)
        replace(_M_names[0], nullptr);
    else if (!_M_names[1])
        for (int n = 1; n < NAMES; n++)
            replace(_M_names[n], _M_names[0]);
    for (int n = 0; n < 6; n++)
        if (kinds >> n & 1) {
            replace(_M_names[FROM + n], from->_M_names[FROM + n]);
            if (named)
                replace(_M_names[n], from->_M_names[from->_M_names[1] ? n : 0]);
        }
}

locale::locale(_Impl *i) throw() : _M_impl(i) { }
locale::locale() throw() : _M_impl(reinterpret_cast<_Impl *>(__lasm_global)) { _M_impl->_M_add_reference(); }
locale::locale(const locale &from) throw() : _M_impl(from._M_impl) { _M_impl->_M_add_reference(); }
locale::~locale() throw() { _M_impl->_M_remove_reference(); }
const locale &locale::operator=(const locale &from) throw()
{
    from._M_impl->_M_add_reference();
    _M_impl->_M_remove_reference();
    _M_impl = from._M_impl;
    return *this;
}
extern const impl *const __lasm_classic_locale;
const impl *const __lasm_classic_locale = &__lasm_classic;
const locale &locale::classic() { return reinterpret_cast<const locale &>(__lasm_classic_locale); }
locale locale::global(const locale &l)
{
    impl *old = __lasm_global;
    l._M_impl->_M_add_reference();
    __lasm_global = reinterpret_cast<impl *>(l._M_impl);
    const string name = l.name();
    if (name != "*")
        setlocale(LC_ALL, name.c_str());
    return locale(reinterpret_cast<_Impl *>(old));
}
string locale::name() const
{
    if (!_M_impl->_M_names[0])
        return "*";
    if (_M_impl->_M_check_same_name())
        return _M_impl->_M_names[0];
    string all;
    for (int n = 0; n < NAMES; n++) {
        if (n)
            all += ';';
        ((all += kinds[n]) += '=') += _M_impl->_M_names[n];
    }
    return all;
}
bool locale::operator==(const locale &other) const throw()
{
    if (_M_impl == other._M_impl)
        return true;
    if (!_M_impl->_M_names[0] || !other._M_impl->_M_names[0] || strcmp(_M_impl->_M_names[0], other._M_impl->_M_names[0]))
        return false;
    return !_M_impl->_M_names[1] && !other._M_impl->_M_names[1] || name() == other.name();
}

static locale::_Impl *named(const char *name)
{
    if (!name)
        __throw_runtime_error("locale::locale null not valid");
    string all;
    if (!*name) {
        const char *every = getenv("LC_ALL"), *rest = getenv("LANG");
        bool same = true;
        const char *first = nullptr;
        for (int n = 0; n < NAMES; n++) {
            const char *own = every && *every ? every : getenv(kinds[n]);
            if (!own || !*own)
                own = rest && *rest ? rest : "C";
            if (is_c(own))
                own = "C";
            first = first ? first : own;
            same = same && !strcmp(own, first);
            if (n)
                all += ';';
            ((all += kinds[n]) += '=') += own;
        }
        name = same ? first : all.c_str();
    }
    if (is_c(name)) {
        classic()->_M_add_reference();
        return classic();
    }
    __c_locale known;
    locale::facet::_S_create_c_locale(known, name);
    locale::facet::_S_destroy_c_locale(known);
    return new locale::_Impl(name, 1);
}
locale::locale(const char *name) : _M_impl(named(name)) { }
locale::category locale::_S_normalize_category(category c)
{
    if (!(c & ~all))
        return c;
    switch (c) {
    case LC_ALL: return all;
    default: __throw_runtime_error("locale::_S_normalize_category category not found");
    }
}
void locale::_M_coalesce(const locale &base, const locale &from, category which)
{
    which = _S_normalize_category(which);
    _M_impl = new _Impl(*base._M_impl, 1);
    _M_impl->_M_replace_categories(from._M_impl, which);
}
locale::locale(const locale &base, const char *name, category which) : _M_impl(0)
{
    locale from(name);
    _M_coalesce(base, from, which);
}
locale::locale(const locale &base, const locale &from, category which) : _M_impl(0) { _M_coalesce(base, from, which); }
}
