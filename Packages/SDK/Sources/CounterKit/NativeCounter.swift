import CounterCore
import Observation

/// C++ `hello::Counter` 的 Swift 封装。
/// - 点击时调用 C++ 的 `increment()`；
/// - C++ 通过回调把新值推回来，更新 `count`，SwiftUI 自动刷新。
@MainActor
@Observable
public final class NativeCounter {
    /// 只读给 UI 用，真正的变量在 C++ 层。
    public private(set) var count: Int = 0

    /// C++ 对象（可拷贝的 C++ 类在 Swift 中以值类型导入）。
    /// 它随 NativeCounter 一起销毁，所以回调里的 context 不会悬空。
    @ObservationIgnored
    private var core = hello.Counter()

    public init() {
        count = Int(core.value())
        // context 传 self 的裸指针（不增加引用计数）
        let context = Unmanaged.passUnretained(self).toOpaque()
        core.setListener(onCountChanged, context)
    }

    /// 让 C++ 层计数 +1，新值会经由回调回到 `count`。
    public func increment() {
        core.increment()
    }

    /// 接收 C++ 推上来的新值。
    fileprivate func didChange(to value: Int32) {
        count = Int(value)
    }
}

/// C++ → Swift 的回调入口。
/// 必须是不捕获任何变量的全局函数，才能转换成 C 函数指针；通过 context 找回对象。
private func onCountChanged(_ context: UnsafeMutableRawPointer?, _ value: Int32) {
    guard let context else { return }
    let counter = Unmanaged<NativeCounter>.fromOpaque(context).takeUnretainedValue()
    // 回调由 increment() 在主线程同步触发，所以可以断言处于 MainActor
    MainActor.assumeIsolated {
        counter.didChange(to: value)
    }
}
