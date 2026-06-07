#include <iostream>
#include <string>
#include <set>
#include <sstream>

using namespace std;

const pair<int,int> morse[] = {
    {1,1},{3,1},{2,2},{2,1},{1,0},{3,1},{1,2},{4,0},{2,0},{1,3},
    {2,1},{3,1},{0,2},{1,1},{0,3},{3,1},{1,3},{2,1},{3,0},{0,1},
    {2,1},{3,1},{1,2},{2,2},{1,3},{2,2}
};

int main() {
    string line;
    getline(cin, line);
    stringstream ss(line);
    string word;
    set<pair<int,int>> unique;
    
    while (ss >> word) {
        int dots = 0, dashes = 0;
        for (char c : word) {
            int idx = c - 'a';
            dots += morse[idx].first;
            dashes += morse[idx].second;
        }
        unique.insert({dots, dashes});
    }
    
    cout << unique.size() << endl;
    return 0;
}
