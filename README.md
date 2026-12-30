# HelloSwift
For learning Swift.

## 目录结构

```
HelloSwift/
├── HelloSwift.xcodeproj/          # App 壳工程（同步 App/ 目录，引用本地包 Packages/SDK）
├── App/                           # ≈ Android :app
│   ├── HelloSwiftApp.swift        # @main 入口
│   ├── Views/
│   │   └── ContentView.swift      # 点击按钮 → 调用 C++ 计数
│   └── Resources/
│       └── Assets.xcassets/
└── Packages/
    └── SDK/                       # 本地 Swift Package ≈ core/flux
        ├── Package.swift
        └── Sources/
            ├── CounterCore/       # C++ target：计数变量 + 回调
            │   ├── include/CounterCore/Counter.h
            │   └── Counter.cpp
            └── CounterKit/        # Swift target：C++ Interop 封装（无需 JNI）
                └── NativeCounter.swift
```

## 调用链

```
Button 点击
  → NativeCounter.increment()        (Swift)
  → hello::Counter::increment()      (C++，value_ += 1)
  → callback_(context, value_)       (C++ → Swift 回调)
  → NativeCounter.count = value      (@Observable)
  → Text 自动刷新 "Click Time: 01"
```
