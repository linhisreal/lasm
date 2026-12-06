// flags: -std=gnu++20 -D_GLIBCXX_USE_CXX11_ABI=0
#include <bits/stdc++.h>

using namespace std;
int main()
{
    namespace fs = std::filesystem;
    fs::path root = "old";
    fs::remove_all(root);
    fs::create_directories(root / "a" / "b");
    ofstream(root / "a" / "f.txt") << "text";
    set<string> names;
    for (auto& x : fs::recursive_directory_iterator(root))
        names.insert(x.path().string());
    for (auto& s : names)
        cout << s << ' ';
    cout << (root / "a/../x").lexically_normal() << fs::file_size(root / "a/f.txt") << ' ' << (root / "a/f.txt").extension()
         << '\n';
    try {
        fs::file_size(root / "no");
    } catch (const fs::filesystem_error& x) {
        cout << x.what() << x.path1() << '\n';
    }
    cout << fs::remove_all(root) << '\n';
}
