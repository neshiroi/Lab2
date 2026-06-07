#include <iostream>
#include <string>

int main() {
    int n;
    std::cin >> n;
    int count = 0;
    
    for (int i = 0; i < n; i++) {
        std::string num;
        std::cin >> num;
        if (num.length() % 2 == 0) {
            count++;
        }
    }
    
    std::cout << count << std::endl;
    return 0;
}
