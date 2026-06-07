#include <iostream>

int trailingZeros(int n) {
    int count = 0;
    while (n >= 5) {
        n /= 5;
        count += n;
    }
    return count;
}

int main() {
    int n;
    std::cin >> n;
    std::cout << trailingZeros(n) << std::endl;
    return 0;
}
