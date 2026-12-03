// flags: -std=gnu++20
#include <algorithm>
#include <chrono>
#include <cstdio>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <iterator>
#include <string>
#include <sys/statvfs.h>
#include <vector>
namespace fs = std::filesystem;
using namespace std::chrono_literals;

static void put(const fs::path &p, std::string text) { std::ofstream(p) << text; }
static std::string get(const fs::path &p)
{
    std::ifstream in(p);
    return std::string(std::istreambuf_iterator<char>(in), {});
}
static void told(const char *what, const std::error_code &e) { printf("%s: %d %s\n", what, e.value(), e ? e.message().c_str() : "ok"); }
template <class F> static void caught(F f)
{
    try {
        f();
        puts("nothing thrown");
    } catch (const fs::filesystem_error &e) {
        printf("%s | %s | %s | %d\n", e.what(), e.path1().c_str(), e.path2().c_str(), e.code().value());
    }
}
static void tree(const fs::path &top, fs::directory_options how = fs::directory_options::none)
{
    std::vector<std::string> all;
    for (fs::recursive_directory_iterator i(top, how), end; i != end; ++i) {
        std::string line = std::to_string(i.depth()) + " " + i->path().lexically_relative(top).string();
        line += i->is_symlink() ? " link" : i->is_directory() ? " folder" : " file " + std::to_string(i->file_size());
        all.push_back(line);
    }
    std::sort(all.begin(), all.end());
    for (auto &line : all)
        puts(line.c_str());
}

int main()
{
    const fs::path top = fs::temp_directory_path() / "lasm_folders";
    std::error_code e;
    fs::remove_all(top);
    std::cout << fs::exists(top) << fs::create_directory(top) << fs::create_directory(top) << fs::create_directories(top / "a/b/../c/d") << "\n";
    fs::current_path(top);
    std::cout << fs::current_path() << fs::absolute("x/../y") << "\n";
    put("one.txt", "hello");
    put("a/two.txt", "twotwo");
    put("a/c/three", "");
    fs::create_symlink("one.txt", "link");
    fs::create_directory_symlink("a", "way");
    fs::create_symlink("nowhere", "broken");
    fs::create_hard_link("one.txt", "a/same");
    tree(".");
    puts("-- following");
    tree(".", fs::directory_options::follow_directory_symlink);

    printf("%d %d %d %d\n", (int)fs::status("link").type(), (int)fs::symlink_status("link").type(), (int)fs::status("broken").type(), (int)fs::status("a").type());
    printf("%ju %ju %d %d %d\n", fs::file_size("way/two.txt"), fs::hard_link_count("one.txt"), fs::is_empty("a/c/three"), fs::is_empty("a/c/d"), fs::is_empty("a"));
    std::cout << fs::read_symlink("way") << fs::equivalent("link", "a/same") << fs::equivalent("a", "way/.") << fs::equivalent("a", "none", e) << e.value() << "\n";
    std::cout << fs::canonical("way/c/../same") << fs::weakly_canonical("way/c/../new/./x") << fs::relative("way/two.txt", "a/c") << fs::proximate("a", "a/c/d") << "\n";

    fs::file_size("a", e), told("size of a folder", e);
    fs::file_size("none", e), told("size of nothing", e);
    fs::create_directories("one.txt/x", e), told("folder in a file", e);
    fs::remove("a", e), told("remove full", e);
    std::cout << fs::remove("none", e) << fs::remove("broken") << "\n";
    fs::directory_iterator("none", e), told("open nothing", e);
    fs::read_symlink("a", e), told("read no link", e);
    caught([] { fs::rename("none", "other"); });
    caught([] { fs::copy_file("one.txt", "a/two.txt"); });
    caught([] { fs::create_directory("no/where"); });
    caught([] { fs::directory_iterator("one.txt"); });
    caught([] { fs::canonical("none"); });
    caught([] { fs::copy("a", "one.txt"); });

    std::cout << fs::copy_file("one.txt", "copy.txt") << fs::copy_file("a/two.txt", "copy.txt", fs::copy_options::skip_existing) << get("copy.txt");
    std::cout << fs::copy_file("a/two.txt", "copy.txt", fs::copy_options::overwrite_existing) << get("copy.txt") << "\n";
    fs::copy("a", "flat");
    fs::copy("a", "deep", fs::copy_options::recursive);
    fs::copy("link", "deep/link", fs::copy_options::copy_symlinks);
    fs::copy("one.txt", "deep/c");
    puts("-- flat");
    tree("flat");
    puts("-- deep");
    tree("deep");
    fs::rename("deep/c", "flat/moved");
    fs::resize_file("copy.txt", 9);
    fs::resize_file("one.txt", 2);
    printf("%zu %s %s\n", get("copy.txt").size(), get("a/same").c_str(), get("flat/same").c_str());

    fs::permissions("copy.txt", fs::perms::owner_read | fs::perms::owner_write);
    fs::permissions("copy.txt", fs::perms::group_read | fs::perms::others_exec, fs::perm_options::add);
    fs::permissions("copy.txt", fs::perms::owner_write, fs::perm_options::remove);
    printf("%o\n", (unsigned)fs::status("copy.txt").permissions());
    fs::permissions("copy.txt", fs::perms::owner_all);

    const auto then = fs::file_time_type::clock::from_sys(std::chrono::sys_days(std::chrono::year(2020) / 2 / 29) + 1h + 123456789ns);
    fs::last_write_time("one.txt", then);
    std::cout << (fs::last_write_time("a/same") == then) << (fs::last_write_time("copy.txt") > then) << (then < fs::file_time_type::clock::now()) << "\n";
    const auto old = fs::file_time_type::clock::from_sys(std::chrono::sys_days(std::chrono::year(1950) / 1 / 1));
    fs::last_write_time("copy.txt", old);
    std::cout << (fs::last_write_time("copy.txt") == old) << fs::copy_file("one.txt", "copy.txt", fs::copy_options::update_existing) << fs::copy_file("one.txt", "copy.txt", fs::copy_options::update_existing) << "\n";

    const fs::space_info room = fs::space(".");
    struct statvfs volume;
    std::cout << (room.capacity >= room.free) << (room.free >= room.available) << (room.available > 0) << statvfs(".", &volume) << (volume.f_blocks * (unsigned long long)volume.f_frsize == room.capacity) << volume.f_namemax << "\n";

    std::vector<std::string> seen;
    for (auto i = fs::recursive_directory_iterator("."); i != fs::end(i); ++i) {
        if (i->path().filename() == "flat")
            i.disable_recursion_pending();
        if (i->path().filename() == "d") {
            seen.push_back(i->path().string());
            i.pop();
            if (i == fs::end(i))
                break;
        }
    }
    std::cout << seen.size() << "\n";
    fs::directory_entry entry("a/two.txt");
    std::cout << entry << entry.exists() << entry.is_regular_file() << entry.file_size() << (entry < fs::directory_entry("b")) << "\n";
    std::cout << fs::remove_all("deep") << " " << fs::remove_all("none") << " " << fs::exists("deep") << "\n";
    fs::current_path("/");
    std::cout << (fs::remove_all(top) > 10) << fs::exists(top) << "\n";
    std::cout << fs::path("a//b/../c.tar.gz").lexically_normal() << fs::path("/x/y").lexically_relative("/x/z/w") << "\n";
}
