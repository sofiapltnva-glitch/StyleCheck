#include <iostream>

using namespace std;

int main() {
  int count = 3;
  float factor = 0.1f;
  while (count > 0) {
    cout << count * factor << "\n";
    --count;
  }
  return 0;
}
