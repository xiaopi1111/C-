#include <iostream>
using namespace std;

int main() {
    int sum = 0;                          // 用来累加

    cout << "===== 第一个 C++ 程序 =====" << endl;

    for (int i = 1; i <= 5; i++) {        // 循环 5 次
        sum = sum + i;
        cout << "第 " << i << " 次循环，当前累加和 = " << sum << endl;
    }

    cout << "1 到 5 的总和是：" << sum << endl;
    cout << "程序运行结束。" << endl;

    return 0;                             // 正常结束
}
