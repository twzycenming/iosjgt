#include <string>

extern "C" {

    int calculate_sum(int a, int b) {
        return a + b;
    }

    const char* get_message() {
        return "Hello iPhone! C++ is working!";
    }

}
