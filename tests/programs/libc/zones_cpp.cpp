// flags: -std=gnu++20
#include <chrono>
#include <cstdio>
#include <string>

using namespace std::chrono;

static void show(const char *what, const sys_info &i)
{
    printf("%s: %lld to %lld, %d s, saving %d min, %s\n", what, (long long)i.begin.time_since_epoch().count(), (long long)i.end.time_since_epoch().count(), (int)i.offset.count(), (int)i.save.count(), i.abbrev.c_str());
}

static void local(const char *name, local_seconds t)
{
    const time_zone *zone = locate_zone(name);
    const local_info i = zone->get_info(t);
    printf("%s %lld is %s\n", name, (long long)t.time_since_epoch().count(), i.result == local_info::unique ? "unique" : i.result == local_info::ambiguous ? "ambiguous" : "skipped");
    show(" first", i.first);
    if (i.result != local_info::unique)
        show(" second", i.second);
    printf(" earliest %lld, latest %lld\n", (long long)zone->to_sys(t, choose::earliest).time_since_epoch().count(), (long long)zone->to_sys(t, choose::latest).time_since_epoch().count());
}

int main()
{
    const sys_seconds noon = sys_days(2024y / July / 4) + 12h;
    for (const char *name : { "America/New_York", "Europe/London", "Asia/Kolkata", "Australia/Lord_Howe", "Etc/UTC", "Asia/Ho_Chi_Minh", "US/Pacific" }) {
        const time_zone *zone = locate_zone(name);
        show(std::string(zone->name()).c_str(), zone->get_info(noon));
    }
    // Between a rule change and the end of an era, and before any rule.
    show("Accra 1914", locate_zone("Africa/Accra")->get_info(sys_days(1914y / 1 / 1)));
    show("Adak 1983", locate_zone("America/Adak")->get_info(sys_seconds(436363200s)));
    show("Buenos Aires 1999", locate_zone("America/Argentina/Buenos_Aires")->get_info(sys_seconds(938919600s)));
    show("London 1850", locate_zone("Europe/London")->get_info(sys_days(1850y / 1 / 1)));

    local("America/New_York", local_days(2024y / March / 10) + 2h + 30min);
    local("America/New_York", local_days(2024y / November / 3) + 1h + 30min);
    local("Europe/Paris", local_days(2024y / June / 1));
    try {
        locate_zone("Mars/Olympus");
    } catch (const std::runtime_error &e) {
        puts(e.what());
    }
    const tzdb &db = get_tzdb();
    printf("%d leap seconds, the last on %lld\n", (int)db.leap_seconds.size(), (long long)db.leap_seconds.back().date().time_since_epoch().count());
    printf("%s, %s\n", db.zones.size() > 300 ? "many zones" : "few zones", &db == &get_tzdb_list().front() ? "one list" : "two lists");
    const zoned_time here("Asia/Tokyo", noon);
    printf("Tokyo %lld\n", (long long)here.get_local_time().time_since_epoch().count());
}
