import SwiftUI

// MARK: - Design System v2.0 Layout (Instagram-inspired)

// MARK: - Spacing (基于 8px 网格系统)
/// 间距系统，严格遵循 4px 的倍数
enum Space {
    /// 4px - 极小间距（图标内边距、紧密元素）
    static let xs: CGFloat = 4
    
    /// 8px - 小间距（组件内元素）
    static let s: CGFloat = 8
    
    /// 12px - 中间距（卡片内边距）
    static let m: CGFloat = 12
    
    /// 16px - 大间距（卡片外边距、标准内边距）
    static let l: CGFloat = 16
    
    /// 24px - 超大间距（区块间隔）
    static let xl: CGFloat = 24
    
    /// 32px - 特大间距（页面级间隔）
    static let xxl: CGFloat = 32
    
    // MARK: - 保留兼容性（已废弃）
    @available(*, deprecated, renamed: "xs")
    static let s4: CGFloat = 4
    
    @available(*, deprecated, renamed: "s")
    static let s8: CGFloat = 8
    
    @available(*, deprecated, renamed: "m")
    static let s12: CGFloat = 12
    
    @available(*, deprecated, renamed: "l")
    static let s16: CGFloat = 16
    
    @available(*, deprecated, message: "使用 Space.l 或 Space.xl 替代")
    static let s20: CGFloat = 20
    
    @available(*, deprecated, renamed: "xl")
    static let s24: CGFloat = 24
    
    @available(*, deprecated, message: "使用 Space.xl 或 Space.xxl 替代")
    static let s28: CGFloat = 28
    
    @available(*, deprecated, renamed: "xxl")
    static let s32: CGFloat = 32
    
    @available(*, deprecated, message: "非标准间距，请使用标准值")
    static let s40: CGFloat = 40
    
    @available(*, deprecated, message: "非标准间距，请使用标准值")
    static let s48: CGFloat = 48
    
    @available(*, deprecated, message: "非标准间距，请使用标准值")
    static let s56: CGFloat = 56
    
    @available(*, deprecated, message: "非标准间距，请使用标准值")
    static let s64: CGFloat = 64
}

// MARK: - Border Radius (v2.2: 年轻化圆角升级)
/// 圆角系统，融合 Instagram 极简 + v2.1 年轻化大圆角
enum Radius {
    /// 4px - 小元素（标签、徽章）
    static let xs: CGFloat = 4
    
    /// 8px - 按钮、输入框（保持点击区域清晰）
    static let s: CGFloat = 8
    
    /// 12px - 次要卡片、输入框
    static let m: CGFloat = 12
    
    /// 20px - ✨ 主卡片圆角（v2.1 年轻化提升）
    /// 用于 QuoteCard、ContentCard、Score Card 等主要内容卡片
    static let l: CGFloat = 20
    
    /// 28px - ✨ 大型容器、Modal（v2.1 年轻化提升）
    /// 用于 Modal、Sheet、大型容器
    static let xl: CGFloat = 28
    
    /// 999px - 全圆角（Avatar、Badge、FilterChip）
    static let pill: CGFloat = 999
    
    // MARK: - 保留兼容性（已废弃）
    @available(*, deprecated, renamed: "s")
    static let sm: CGFloat = 8
    
    @available(*, deprecated, renamed: "m")
    static let md: CGFloat = 12
    
    @available(*, deprecated, message: "已升级为 20pt，请使用 Radius.l")
    static let lg: CGFloat = 16
}

// MARK: - Shadow System (Instagram 风格：极轻的阴影)
/// 阴影系统，Instagram 使用极轻的阴影
enum Shadow {
    /// 小阴影 - 列表卡片、轻微悬浮
    static let sm = ShadowStyle(
        color: Color.black.opacity(0.05),
        radius: 2,
        x: 0,
        y: 1
    )
    
    /// 中阴影 - 浮动按钮、弹出卡片
    static let md = ShadowStyle(
        color: Color.black.opacity(0.1),
        radius: 8,
        x: 0,
        y: 2
    )
    
    /// 大阴影 - Modal、重要弹窗
    static let lg = ShadowStyle(
        color: Color.black.opacity(0.15),
        radius: 16,
        x: 0,
        y: 4
    )
}

// MARK: - Shadow Style Definition
/// 阴影样式定义
struct ShadowStyle {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
}

// MARK: - View Extension for Shadow
extension View {
    /// 应用标准阴影
    /// - Parameter style: 阴影样式（Shadow.sm / md / lg）
    /// - Returns: 应用了阴影的 View
    func applyShadow(_ style: ShadowStyle) -> some View {
        self.shadow(color: style.color, radius: style.radius, x: style.x, y: style.y)
    }
}

// MARK: - Layout 使用指南
/*
 使用场景示例：
 
 1. 卡片内边距：
    VStack {
        // 内容
    }
    .padding(Space.l)  // 16px
 
 2. 卡片外边距：
    .padding(.horizontal, Space.l)  // 16px
    .padding(.vertical, Space.s)    // 8px
 
 3. 卡片圆角：
    .cornerRadius(Radius.m)  // 12px
 
 4. 卡片阴影：
    .applyShadow(Shadow.sm)  // 轻阴影
 
 5. 按钮样式：
    Button("生成") { }
        .padding(.horizontal, Space.xl)  // 24px
        .padding(.vertical, Space.m)     // 12px
        .background(Color.brandPrimary)
        .cornerRadius(Radius.s)          // 8px
 */

