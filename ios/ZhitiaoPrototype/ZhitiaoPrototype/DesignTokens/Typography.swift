import SwiftUI

// MARK: - Design System v2.2 Typography (iOS HIG + Figma Make 规范)
// Based on iOS Human Interface Guidelines (SF Pro)

extension Font {
    // MARK: - iOS HIG 标准字体层级
    
    /// Large Title - 34pt Bold (启动页、大标题)
    /// Line Height: 41pt
    static let largeTitle = Font.system(size: 34, weight: .bold, design: .default)
    
    /// Title 1 - 28pt Bold (页面主标题)
    /// Line Height: 34pt
    static let title1 = Font.system(size: 28, weight: .bold, design: .default)
    
    /// Title 2 - 22pt Bold (章节标题)
    /// Line Height: 28pt
    static let title2 = Font.system(size: 22, weight: .bold, design: .default)
    
    /// Title 3 - 20pt Semibold (小节标题)
    /// Line Height: 25pt
    static let title3 = Font.system(size: 20, weight: .semibold, design: .default)
    
    /// Headline - 17pt Semibold (导航栏标题、列表项标题)
    /// Line Height: 22pt
    static let headline = Font.system(size: 17, weight: .semibold, design: .default)
    
    /// Body - 17pt Regular (正文)
    /// Line Height: 22pt
    static let body = Font.system(size: 17, weight: .regular, design: .default)
    
    /// Callout - 16pt Regular (次要正文)
    /// Line Height: 21pt
    static let callout = Font.system(size: 16, weight: .regular, design: .default)
    
    /// Subhead - 15pt Regular (辅助正文)
    /// Line Height: 20pt
    static let subhead = Font.system(size: 15, weight: .regular, design: .default)
    
    /// Footnote - 13pt Regular (注释说明)
    /// Line Height: 18pt
    static let footnote = Font.system(size: 13, weight: .regular, design: .default)
    
    /// Caption 1 - 12pt Regular (标签、时间戳)
    /// Line Height: 16pt
    static let caption1 = Font.system(size: 12, weight: .regular, design: .default)
    
    /// Caption 2 - 11pt Regular (极小文本)
    /// Line Height: 13pt
    static let caption2 = Font.system(size: 11, weight: .regular, design: .default)
    
    // MARK: - 应用专用字体（保留 v2.0 特殊字体）
    
    /// Quote Body - 18pt Medium (名句内容 - QuoteCard 专用)
    /// Line Height: 1.6 (28.8pt), Letter Spacing: -0.3pt
    static let quoteBody = Font.system(size: 18, weight: .medium, design: .default)
    
    /// Generated Text - 17pt Regular (AI 生成段落)
    /// Line Height: 1.8 (30.6pt)
    static let generatedText = Font.system(size: 17, weight: .regular, design: .default)
    
    /// Score Label - 使用 SF Pro Rounded (得分显示)
    static let scoreLabel = Font.system(size: 40, weight: .bold, design: .rounded)
    
    // MARK: - 向后兼容（已废弃，使用 iOS HIG 标准）
    @available(*, deprecated, renamed: "title1")
    static let displayXL = Font.system(size: 28, weight: .bold, design: .default)
    
    @available(*, deprecated, renamed: "title2")
    static let displayLG = Font.system(size: 22, weight: .bold, design: .default)
    
    @available(*, deprecated, renamed: "headline")
    static let titleLG = Font.system(size: 17, weight: .semibold, design: .default)
    
    @available(*, deprecated, renamed: "callout")
    static let bodyLG = Font.system(size: 16, weight: .regular, design: .default)
    
    @available(*, deprecated, renamed: "body")
    static let bodyMD = Font.system(size: 17, weight: .regular, design: .default)
    
    @available(*, deprecated, renamed: "caption1")
    static let captionMD = Font.system(size: 12, weight: .regular, design: .default)
}

// MARK: - Text Line Height Extension
// SwiftUI 的 lineSpacing 是额外间距，需要根据 Instagram 规范计算
extension View {
    /// 应用 Instagram 风格的行高
    /// - Parameters:
    ///   - lineHeight: 目标行高（像素）
    ///   - fontSize: 字体大小（像素）
    /// - Returns: 应用了行间距的 View
    func instagramLineHeight(lineHeight: CGFloat, fontSize: CGFloat) -> some View {
        let spacing = lineHeight - fontSize
        return self.lineSpacing(spacing > 0 ? spacing : 0)
    }
}

// MARK: - Typography 使用指南
/*
 使用场景示例：
 
 1. 页面标题：
    Text("名句列表")
        .font(.displayLG)
        .foregroundColor(.textPrimary)
 
 2. 卡片标题：
    Text("李白")
        .font(.titleLG)
        .foregroundColor(.textPrimary)
 
 3. 名句内容（系统字体版本）：
    Text("春眠不觉晓，处处闻啼鸟")
        .font(.quoteBody)
        .foregroundColor(.textPrimary)
        .instagramLineHeight(lineHeight: 26, fontSize: 17)
 
 4. 辅助信息：
    Text("唐代 · 孟浩然")
        .font(.captionMD)
        .foregroundColor(.textSecondary)
 
 5. 按钮文字：
    Text("生成文段")
        .font(.titleMD)
        .foregroundColor(.textInverse)
 */

