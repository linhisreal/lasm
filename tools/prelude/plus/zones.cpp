#include <algorithm>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <memory>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

extern "C" char *realpath(const char *, char *);

namespace std::chrono {
namespace {
using number = long long;

struct words {
    const char *at, *end;
    string_view next()
    {
        while (at < end && *at == ' ')
            at++;
        const char *from = at;
        while (at < end && *at != ' ')
            at++;
        return string_view(from, at - from);
    }
};
int whole(string_view &s)
{
    int n = 0;
    while (!s.empty() && unsigned(s[0] - '0') < 10)
        n = 10 * n + (s[0] - '0'), s.remove_prefix(1);
    return n;
}
int span(string_view s, char *whose = nullptr)
{
    // Hours, minutes and seconds, and the letter after them that says whose time it is.
    const bool minus = !s.empty() && s[0] == '-';
    s.remove_prefix(minus);
    int total = 0;
    for (int unit = 3600; unit; unit /= 60) {
        total += unit * whole(s);
        if (s.empty() || s[0] != ':')
            break;
        s.remove_prefix(1);
    }
    if (whose)
        *whose = s.empty() ? 'w' : s[0];
    return minus ? -total : total;
}
int named(string_view s, const char *all)
{
    // Each name may be cut to as many letters as tell it from the others.
    for (int i = 0; *all; i++) {
        const string_view each = all;
        if (each.substr(0, s.size()) == s)
            return i;
        all += each.size() + 1;
    }
    return 0;
}
int weekday_of(string_view s) { return named(s, "Sunday\0Monday\0Tuesday\0Wednesday\0Thursday\0Friday\0Saturday\0"); }
int month_of(string_view s) { return 1 + named(s, "January\0February\0March\0April\0May\0June\0July\0August\0September\0October\0November\0December\0"); }

struct day_rule {
    int month = 1, day = 1, weekday = -1;
    bool after = true;
    void read(string_view m, string_view d)
    {
        month = m.empty() ? 1 : month_of(m);
        if (d.empty())
            return;
        if (d.starts_with("last")) {
            weekday = weekday_of(d.substr(4));
            day = 0;
        } else if (const size_t at = d.find('='); at != d.npos) {
            weekday = weekday_of(d.substr(0, at - 1));
            after = d[at - 1] == '>';
            d.remove_prefix(at + 1);
            day = whole(d);
        } else {
            day = whole(d);
        }
    }
    number seconds_in(int year) const
    {
        if (day) {
            const sys_days on = sys_days(chrono::year(year) / month / 1) + days(day - 1);
            if (weekday < 0)
                return number(on.time_since_epoch().count()) * 86400;
            const int is = chrono::weekday(on).c_encoding(), off = after ? (weekday - is + 7) % 7 : -((is - weekday + 7) % 7);
            return number(on.time_since_epoch().count() + off) * 86400;
        }
        const sys_days last = chrono::year(year) / month / chrono::last;
        const int is = chrono::weekday(last).c_encoding();
        return number(last.time_since_epoch().count() - (is - weekday + 7) % 7) * 86400;
    }
};
struct rule {
    int from, to, time, save;
    char whose;
    day_rule day;
    string_view letters;
};
struct state {
    number begin, end;
    int save;
    string_view letters;
};
struct era {
    number from, until, settled;
    int offset, save = 0;
    string_view format;
    vector<rule> rules;
};
struct line {
    string_view name, rest;
};

const number first = sys_seconds(sys_days(year::min() / January / 1)).time_since_epoch().count();
const number last_one = sys_seconds(sys_days(year::max() / December / 31)).time_since_epoch().count();
int before_utc(char whose, int offset, int save) { return whose == 'w' ? offset + save : whose == 's' ? offset : 0; }
int year_of(number t) { return int(year_month_day(floor<days>(sys_seconds(seconds(t)))).year()); }

state state_at(const era &in, number t)
{
    state now = { first, last_one, in.save, {} };
    if (in.rules.empty())
        return now;
    struct change {
        number at;
        const rule *by;
        bool operator<(const change &other) const { return at < other.at; }
    };
    vector<change> all;
    const int year = min(max(year_of(t), -32766), 32766);
    for (const rule &r : in.rules) {
        // The years next to this one, or else the nearest that has the rule.
        if (r.to < year - 1)
            all.push_back({ r.day.seconds_in(r.to) + r.time, &r });
        for (int y = max(r.from, year - 1); y <= min(r.to, year + 1); y++)
            all.push_back({ r.day.seconds_in(y) + r.time, &r });
        if (r.from > year + 1)
            all.push_back({ r.day.seconds_in(r.from) + r.time, &r });
    }
    sort(all.begin(), all.end());
    bool any = false;
    int save = 0;
    for (const change &each : all) {
        const number at = each.at - before_utc(each.by->whose, in.offset, save);
        if (at > t) {
            now.end = at;
            break;
        }
        any = true;
        now.begin = at;
        now.save = save = each.by->save;
        now.letters = each.by->letters;
    }
    if (!any) {
        // Before the first change it is standard time, with that time's first letters.
        const rule *earliest = nullptr;
        for (const change &each : all)
            if (!each.by->save && !earliest)
                earliest = each.by;
        if (earliest)
            now.letters = earliest->letters;
    }
    return now;
}
}

struct tzdb_list::_Node {
    tzdb db;
    string text;
    vector<line> rules;
    vector<rule> named(string_view name) const
    {
        vector<rule> made;
        for (const line &each : rules)
            if (each.name == name) {
                words w = { each.rest.data(), each.rest.data() + each.rest.size() };
                rule r;
                string_view from = w.next(), to = w.next();
                r.from = whole(from);
                r.to = to[0] == 'o' ? r.from : to[0] == 'm' ? 32767 : whole(to);
                w.next();
                const string_view month = w.next();
                r.day.read(month, w.next());
                r.time = span(w.next(), &r.whose);
                r.save = span(w.next());
                r.letters = w.next();
                if (r.letters == "-")
                    r.letters = {};
                made.push_back(r);
            }
        return made;
    }
};
struct time_zone::_Impl {
    const tzdb_list::_Node *all;
    string_view text;
    vector<era> eras;
    void read()
    {
        number from = first, clock = 0;
        string_view rest = text;
        while (!rest.empty()) {
            const size_t end = min(rest.find('\n'), rest.size());
            words w = { rest.data(), rest.data() + end };
            rest.remove_prefix(min(end + 1, rest.size()));
            era e;
            e.from = from;
            e.offset = span(w.next());
            const string_view by = w.next();
            if (by != "-") {
                if (by[0] == '-' || unsigned(by[0] - '0') < 10)
                    e.save = span(by);
                else
                    e.rules = all->named(by);
            }
            e.format = w.next();
            e.until = last_one;
            // A change at the time the clocks show as this starts is part of the start.
            const state opening = state_at(e, e.settled = from);
            if (from != first && opening.end + e.offset + opening.save <= clock)
                e.settled = opening.end;
            if (string_view year = w.next(); !year.empty()) {
                day_rule day;
                const string_view month = w.next();
                day.read(month, w.next());
                char whose = 'w';
                const string_view time = w.next();
                number at = day.seconds_in(whole(year)) + (time.empty() ? 0 : span(time, &whose));
                // What is saved just before it ends counts, even if that changes at the same moment.
                int save = e.save;
                for (number t = at - e.offset - 10800; whose == 'w';) {
                    const state now = state_at(e, t);
                    save = now.save;
                    if (now.end >= at - e.offset - save)
                        break;
                    t = now.end;
                }
                at -= before_utc(whose, e.offset, save);
                e.until = at;
                clock = at + e.offset + state_at(e, at - 1).save;
            }
            from = e.until;
            eras.push_back(std::move(e));
        }
    }
};
time_zone::time_zone(unique_ptr<_Impl> p) : _M_impl(std::move(p)) { }
time_zone::~time_zone() = default;

sys_info time_zone::_M_get_sys_info(sys_seconds when) const
{
    if (_M_impl->eras.empty())
        _M_impl->read();
    const number t = when.time_since_epoch().count();
    auto e = _M_impl->eras.begin();
    while (e + 1 != _M_impl->eras.end() && e->until <= t)
        ++e;
    const state now = state_at(*e, max(t, e->settled));
    const int offset = e->offset + now.save;
    string name;
    if (const size_t slash = e->format.find('/'); slash != e->format.npos)
        name = now.save ? e->format.substr(slash + 1) : e->format.substr(0, slash);
    else if (const size_t at = e->format.find('%'); at == e->format.npos)
        name = e->format;
    else if (e->format[at + 1] == 's')
        name.append(e->format.substr(0, at)).append(now.letters).append(e->format.substr(at + 2));
    else {
        char text[12];
        const int size = offset < 0 ? -offset : offset;
        snprintf(text, sizeof text, size % 3600 ? "%c%02d%02d" : "%c%02d", offset < 0 ? '-' : '+', size / 3600, size / 60 % 60);
        name = text;
    }
    return { sys_seconds(seconds(t < e->settled || now.begin <= e->settled ? e->from : now.begin)), sys_seconds(seconds(min(now.end, e->until))), seconds(offset), minutes(now.save / 60), name };
}
local_info time_zone::_M_get_local_info(local_seconds when) const
{
    const sys_seconds as(when.time_since_epoch());
    sys_info now = _M_get_sys_info(as);
    auto starts = [&](const sys_info &i) { return i.begin.time_since_epoch().count() == first || as >= i.begin + i.offset; };
    auto ends = [&](const sys_info &i) { return i.end.time_since_epoch().count() != last_one && as >= i.end + i.offset; };
    while (!starts(now))
        now = _M_get_sys_info(now.begin - seconds(1));
    while (ends(now)) {
        sys_info next = _M_get_sys_info(now.end);
        if (!starts(next))
            return { 1, now, next };
        now = next;
    }
    if (now.begin.time_since_epoch().count() != first)
        if (sys_info before = _M_get_sys_info(now.begin - seconds(1)); !ends(before))
            return { 2, before, now };
    if (now.end.time_since_epoch().count() != last_one)
        if (sys_info after = _M_get_sys_info(now.end); starts(after))
            return { 2, now, after };
    return { 0, now, {} };
}

namespace {
string contents(const char *name)
{
    string all;
    if (FILE *f = fopen(name, "r")) {
        char room[4096];
        while (const size_t n = fread(room, 1, sizeof room, f))
            all.append(room, n);
        fclose(f);
    }
    return all;
}
shared_ptr<tzdb_list::_Node> loaded;
const char source[] = "/usr/share/zoneinfo/tzdata.zi";
string_view version_in(string_view text)
{
    const string_view mark = "# version ";
    if (!text.starts_with(mark))
        return {};
    text.remove_prefix(mark.size());
    return text.substr(0, text.find('\n'));
}
}
constexpr tzdb_list::tzdb_list(nullptr_t) { }
tzdb_list &get_tzdb_list()
{
    static constinit tzdb_list only(nullptr);
    if (loaded)
        return only;
    auto made = make_shared<tzdb_list::_Node>();
    made->text = contents(source);
    if (made->text.empty())
        throw runtime_error("tzdb: cannot open tzdata.zi");
    made->db.version = version_in(made->text);
    string_view rest = made->text;
    time_zone::_Impl *open = nullptr;
    while (!rest.empty()) {
        const size_t end = min(rest.find('\n'), rest.size());
        const string_view now = rest.substr(0, end);
        rest.remove_prefix(min(end + 1, rest.size()));
        words w = { now.data(), now.data() + now.size() };
        const string_view kind = w.next();
        if (kind == "#")
            continue;
        const string_view name = w.next();
        const string_view more(min(w.at + 1, w.end), w.end - min(w.at + 1, w.end));
        if (kind == "R") {
            made->rules.push_back({ name, more });
        } else if (kind == "L") {
            time_zone_link link(nullptr);
            link._M_name = more;
            link._M_target = name;
            made->db.links.push_back(std::move(link));
        } else if (kind == "Z") {
            time_zone zone(make_unique<time_zone::_Impl>());
            zone._M_name = name;
            open = zone._M_impl.get();
            open->all = made.get();
            open->text = more;
            made->db.zones.push_back(std::move(zone));
        } else if (open) {
            open->text = string_view(open->text.data(), now.data() + now.size() - open->text.data());
        }
    }
    sort(made->db.zones.begin(), made->db.zones.end());
    sort(made->db.links.begin(), made->db.links.end());
    // The days since 1970 after which a second was added.
    for (short day : { 912, 1096, 1461, 1826, 2191, 2557, 2922, 3287, 3652, 4199, 4564, 4929, 5660, 6574, 7305, 7670, 8217, 8582, 8947, 9496, 10043, 10592, 13149, 14245, 15522, 16617, 17167 })
        made->db.leap_seconds.push_back(leap_second(day * 86400));
    loaded = made;
    return only;
}
const tzdb &get_tzdb() { return get_tzdb_list().front(); }
const tzdb &reload_tzdb() { return get_tzdb(); }
string remote_version() { return string(version_in(contents(source))); }

const tzdb &tzdb_list::front() const noexcept { return loaded->db; }
tzdb_list::const_iterator tzdb_list::begin() const noexcept
{
    const_iterator made;
    made._M_node = loaded;
    return made;
}
tzdb_list::const_iterator tzdb_list::erase_after(const_iterator) { return {}; }
const tzdb &tzdb_list::const_iterator::operator*() const noexcept { return _M_node->db; }
tzdb_list::const_iterator &tzdb_list::const_iterator::operator++()
{
    // There is only ever the version that came with lasm.
    _M_node.reset();
    return *this;
}
tzdb_list::const_iterator tzdb_list::const_iterator::operator++(int) { return exchange(*this, {}); }

namespace {
template <class T> const T *with_name(const vector<T> &in, string_view name)
{
    size_t from = 0, to = in.size();
    while (from < to) {
        const size_t at = (from + to) / 2;
        const int order = name.compare(in[at]._M_name);
        if (!order)
            return &in[at];
        (order < 0 ? to : from) = order < 0 ? at : at + 1;
    }
    return nullptr;
}
}
const time_zone *tzdb::locate_zone(string_view name) const
{
    string_view wanted = name;
    for (int tries = 0; tries < 9; tries++) {
        if (const time_zone *zone = with_name(zones, wanted))
            return zone;
        const time_zone_link *link = with_name(links, wanted);
        if (!link)
            break;
        wanted = link->_M_target;
    }
    throw runtime_error(string("std::chrono::tzdb: cannot locate zone: ").append(name));
}
const time_zone *tzdb::current_zone() const
{
    auto known = [&](string_view name) -> const time_zone * {
        try {
            return locate_zone(name);
        } catch (const runtime_error &) {
            return nullptr;
        }
    };
    if (char *to = realpath("/etc/localtime", nullptr)) {
        const string_view path = to;
        const string_view mark = "/zoneinfo/";
        const size_t at = path.find(mark);
        const time_zone *is = at == path.npos ? nullptr : known(path.substr(at + mark.size()));
        free(to);
        if (is)
            return is;
    }
    // A Roblox server's clock is on UTC, unless the program says where it is.
    string name = contents("/etc/timezone");
    name.resize(min(name.find('\n'), name.size()));
    if (const char *set = getenv("TZ"); name.empty() && set)
        name = set + (*set == ':');
    const time_zone *is = name.empty() ? nullptr : known(name);
    return is ? is : locate_zone("UTC");
}
const time_zone *locate_zone(string_view name) { return get_tzdb().locate_zone(name); }
const time_zone *current_zone() { return get_tzdb().current_zone(); }
}
