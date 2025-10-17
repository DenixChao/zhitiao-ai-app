import SwiftUI

// MARK: - Design System v2.0 (Instagram-inspired)
// Based on Instagram UI Kit with brand color #AB1D22

extension Color {
    // MARK: - Brand Colors
    /// 品牌主色（深红色）- 用于主要按钮、强调元素
    static let brandPrimary = Color(hex: "AB1D22")
    
    /// 品牌次要色（深蓝色）- 用于辅助元素
    static let brandSecondary = Color(hex: "004E89")
    
    /// 品牌强调色（金黄色）- 用于成功状态、徽章
    static let brandAccent = Color(hex: "F7B801")
    
    /// 品牌按压态（深红色加深）
    static let brandPressed = Color(hex: "8A1719")
    
    /// 品牌禁用态
    static let brandDisabled = Color(hex: "C7C7CC")
    
    // MARK: - Background Colors (Instagram Style)
    /// 主背景色（纯白）
    static let bgPrimary = Color.white
    
    /// 次要背景色（浅灰）- 用于区分区块
    static let bgSecondary = Color(hex: "FAFAFA")
    
    /// 三级背景色（卡片背景）
    static let bgTertiary = Color(hex: "F2F2F2")
    
    /// 表面色（已废弃，保留兼容性）
    @available(*, deprecated, renamed: "bgSecondary")
    static let bgSurface = Color(hex: "F2F2F7")
    
    // MARK: - Text Colors (Instagram Style)
    /// 主要文本（纯黑）- 用于标题、正文
    static let textPrimary = Color.black
    
    /// 次要文本（Instagram 灰）- 用于辅助信息
    static let textSecondary = Color(hex: "6E6E6E")
    
    /// 三级文本（浅灰）- 用于占位符、禁用文本
    static let textTertiary = Color(hex: "999999")
    
    /// 反色文本（纯白）- 用于深色背景上
    static let textInverse = Color.white
    
    // MARK: - Border Colors (Instagram Style)
    /// 默认边框（Instagram 灰）
    static let borderDefault = Color(hex: "DBDBDB")
    
    /// 轻边框（10% 透明度）
    static let borderLight = Color.black.opacity(0.1)
    
    /// 强边框（已废弃，保留兼容性）
    @available(*, deprecated, renamed: "borderDefault")
    static let borderStrong = Color(hex: "8E8E93")
    
    /// 聚焦边框（品牌色）
    static let borderFocus = Color.brandPrimary
    
    // MARK: - Glass Material Colors (仅用于非滚动区域)
    /// 玻璃材质底色（80% 透明白色）
    static let glassBg = Color.white.opacity(0.8)
    
    /// 玻璃材质边框（30% 透明白色）
    static let glassBorder = Color.white.opacity(0.3)
    
    /// 玻璃效果（已废弃，使用 glassBg）
    @available(*, deprecated, renamed: "glassBg")
    static let bgGlass = Color.white.opacity(0.8)
    
    // MARK: - Status Colors (iOS Native + Custom)
    /// 成功状态（iOS Native Green）
    static let success = Color(hex: "34C759")
    static let statusSuccess = Color(hex: "34C759")  // 保留兼容性
    static let successText = Color(hex: "34C759")
    static let successBg = Color(hex: "34C759").opacity(0.1)
    static let successBorder = Color(hex: "34C759")
    
    /// 错误状态（iOS Native Red）
    static let error = Color(hex: "FF3B30")
    static let statusError = Color(hex: "FF3B30")  // 更新为 iOS Native
    static let dangerText = Color(hex: "FF3B30")
    static let dangerBg = Color(hex: "FF3B30").opacity(0.1)
    static let dangerBorder = Color(hex: "FF3B30")
    
    /// 警告状态（iOS Native Orange）
    static let warning = Color(hex: "FF9500")
    static let statusWarning = Color(hex: "FF9500")
    static let warningText = Color(hex: "FF9500")
    static let warningBg = Color(hex: "FF9500").opacity(0.1)
    
    /// 信息状态（iOS Native Blue）
    static let info = Color(hex: "007AFF")
    static let statusInfo = Color(hex: "007AFF")
    static let infoText = Color(hex: "007AFF")
    static let infoBg = Color(hex: "007AFF").opacity(0.1)
    
    // MARK: - Dark Mode 预留接口 (v2.0)
    // 注意：当前版本仅支持 Light Mode，以下颜色为预留
    // 在 Assets.xcassets 中创建 Color Set 后启用
    
    // 示例用法（v2.0 启用）：
    // static let bgPrimary = Color("bg-primary")  // Light: #FFFFFF, Dark: #000000
    // static let textPrimary = Color("text-primary")  // Light: #000000, Dark: #FFFFFF
}

// MARK: - Hex Color Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6: // RGB
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

