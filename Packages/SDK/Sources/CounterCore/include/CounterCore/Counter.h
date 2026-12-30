#pragma once

#include <cstdint>

namespace hello {

/// 计数变化回调：C++ → Swift 的通知通道。
/// 用 C 函数指针 + context 指针，Swift 侧可以直接传 @convention(c) 闭包。
using CountChangedCallback = void (*)(void *context, int32_t value);

/// 计数器内核：变量保存在 C++ 层，每次 +1 后主动回调给上层。
class Counter {
public:
    Counter() = default;

    /// 注册监听者（传 nullptr 取消）。
    void setListener(CountChangedCallback callback, void *context);

    /// 计数 +1，并把新值回调出去。
    void increment();

    /// 当前计数。
    int32_t value() const;

private:
    int32_t value_ = 0;
    CountChangedCallback callback_ = nullptr;
    void *context_ = nullptr;
};

} // namespace hello
