// flags: -std=gnu++20 -D_GLIBCXX_USE_CXX11_ABI=0
#include <bits/stdc++.h>

using namespace std;
int main()
{
    smatch r;
    string text = "key=value; k2=v2";
    regex re("(\\w+)=(\\w+)");
    for (sregex_iterator i(text.begin(), text.end(), re), z; i != z; ++i)
        cout << (*i)[1] << ">" << (*i)[2] << ' ';
    cout << regex_replace(text, re, "$2:$1") << '\n';
}
