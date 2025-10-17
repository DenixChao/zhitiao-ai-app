import SwiftUI

/// 设备尺寸类型
enum DeviceSize {
    case se       // iPhone SE: 375pt width
    case standard // iPhone Standard: 390pt width (iPhone 12/13/14/15)
    case max      // iPhone Max: 430pt width (iPhone 12/13/14/15 Pro Max)
    
    /// 当前设备尺寸
    static var current: DeviceSize {
        // 注意：UIScreen.main 在 iOS 26 中已弃用
        // 但在 iOS 16-25 中仍然可用，且是获取屏幕尺寸的标准方式
        // 如果需要支持 iOS 26+，应使用 view.window.windowScene.screen
        let width: CGFloat
        if #available(iOS 26.0, *) {
            // iOS 26+ 应该使用新API，但由于无法在这里访问view/window
            // 我们仍使用UIScreen.main作为fallback
            width = UIScreen.main.bounds.width
        } else {
            width = UIScreen.main.bounds.width
        }
        
        switch width {
        case ...380:
            return .se
        case 381...410:
            return .standard
        default:
            return .max
        }
    }
    
    /// 设备宽度
    var width: CGFloat {
        switch self {
        case .se: return 375
        case .standard: return 390
        case .max: return 430
        }
    }
    
    /// 内容区域最大宽度
    var maxContentWidth: CGFloat {
        switch self {
        case .se: return 343      // 375 - 32 (左右各16pt padding)
        case .standard: return 358 // 390 - 32
        case .max: return 398      // 430 - 32
        }
    }
    
    /// 是否是小屏设备
    var isCompact: Bool {
        return self == .se
    }
    
    /// 是否是大屏设备
    var isLarge: Bool {
        return self == .max
    }
}

/// 响应式间距
extension DeviceSize {
    /// 响应式水平边距
    var horizontalPadding: CGFloat {
        switch self {
        case .se: return Space.l      // 16pt
        case .standard: return Space.l // 16pt
        case .max: return Space.xl     // 24pt
        }
    }
    
    /// 响应式垂直间距
    var verticalSpacing: CGFloat {
        switch self {
        case .se: return Space.l       // 16pt
        case .standard: return Space.xl // 24pt
        case .max: return Space.xl     // 24pt
        }
    }
    
    /// 响应式卡片间距
    var cardSpacing: CGFloat {
        switch self {
        case .se: return Space.m       // 12pt
        case .standard: return Space.l // 16pt
        case .max: return Space.l      // 16pt
        }
    }
}

/// 响应式字体大小
extension DeviceSize {
    /// 响应式标题字体缩放
    var titleScale: CGFloat {
        switch self {
        case .se: return 0.9      // SE设备标题略小
        case .standard: return 1.0
        case .max: return 1.0
        }
    }
    
    /// 响应式正文字体缩放
    var bodyScale: CGFloat {
        return 1.0  // 正文字体不缩放，保持可读性
    }
}

/// 响应式组件尺寸
extension DeviceSize {
    /// 响应式按钮高度
    var buttonHeight: CGFloat {
        switch self {
        case .se: return 44        // 符合iOS最小触摸目标
        case .standard: return 48
        case .max: return 48
        }
    }
    
    /// 响应式输入框高度
    var textFieldHeight: CGFloat {
        switch self {
        case .se: return 44
        case .standard: return 50
        case .max: return 50
        }
    }
    
    /// 响应式圆形进度大小
    var circularProgressSize: CGFloat {
        switch self {
        case .se: return 100
        case .standard: return 120
        case .max: return 120
        }
    }
}

/// View扩展 - 便捷访问设备尺寸
extension View {
    var deviceSize: DeviceSize {
        DeviceSize.current
    }
    
    /// 应用响应式水平边距
    func responsiveHorizontalPadding() -> some View {
        self.padding(.horizontal, DeviceSize.current.horizontalPadding)
    }
    
    /// 应用响应式垂直间距
    func responsiveVerticalSpacing() -> some View {
        self.padding(.vertical, DeviceSize.current.verticalSpacing)
    }
}

/// 环境值 - 用于在视图层级中传递设备尺寸
struct DeviceSizeKey: EnvironmentKey {
    static let defaultValue: DeviceSize = .current
}

extension EnvironmentValues {
    var deviceSize: DeviceSize {
        get { self[DeviceSizeKey.self] }
        set { self[DeviceSizeKey.self] = newValue }
    }
}

/// GeometryReader辅助 - 用于响应式布局
struct ResponsiveContainer<Content: View>: View {
    let content: (DeviceSize) -> Content
    
    var body: some View {
        GeometryReader { geometry in
            content(DeviceSize.current)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

#Preview("Device Sizes") {
    VStack(spacing: Space.l) {
        Text("当前设备: \(DeviceSize.current == .se ? "SE" : DeviceSize.current == .standard ? "Standard" : "Max")")
            .font(.headline)
        
        Text("设备宽度: \(Int(DeviceSize.current.width))pt")
            .font(.body)
        
        Text("内容最大宽度: \(Int(DeviceSize.current.maxContentWidth))pt")
            .font(.body)
        
        Text("水平边距: \(Int(DeviceSize.current.horizontalPadding))pt")
            .font(.body)
        
        Text("按钮高度: \(Int(DeviceSize.current.buttonHeight))pt")
            .font(.body)
    }
    .padding()
}

