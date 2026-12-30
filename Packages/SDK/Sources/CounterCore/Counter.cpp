#include "CounterCore/Counter.h"

namespace hello {

void Counter::setListener(CountChangedCallback callback, void *context) {
    callback_ = callback;
    context_ = context;
}

void Counter::increment() {
    ++value_;
    if (callback_ != nullptr) {
        callback_(context_, value_);   // 把 +1 后的值推给 Swift 层
    }
}

int32_t Counter::value() const {
    return value_;
}

} // namespace hello
