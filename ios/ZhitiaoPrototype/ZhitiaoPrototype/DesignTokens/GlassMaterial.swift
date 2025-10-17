import SwiftUI

// MARK: - Design System v2.0 Glass Material
// 玻璃材质系统 - 仅用于非滚动区域

/// 玻璃材质类型
/// - 注意：玻璃效果仅应用于非滚动区域，避免性能问题
enum GlassMaterialType {
    /// 超轻材质 - 用于 Tab Bar、Navigation Bar
    case ultraThin
    
    /// 轻材质 - 用于 Sheet、小型 Modal
    case thin
    
    /// 标准材质 - 用于大型 Modal
    case regular
    
    /// 厚材质 - 用于 Alert、高优先级弹窗
    case thick
}

// MARK: - Glass Material Modifier
/// 玻璃效果修饰器
struct GlassMaterialModifier: ViewModifier {
    let materialType: GlassMaterialType
    let cornerRadius: CGFloat
    let hasBorder: Bool
    let hasShadow: Bool
    
    func body(content: Content) -> some View {
        Group {
            if hasShadow {
                content
                    .background(backgroundMaterial)
                    .cornerRadius(cornerRadius)
                    .overlay(borderOverlay)
                    .applyShadow(Shadow.md)
            } else {
                content
                    .background(backgroundMaterial)
                    .cornerRadius(cornerRadius)
                    .overlay(borderOverlay)
            }
        }
    }
    
    // MARK: - Background Material
    @ViewBuilder
    private var backgroundMaterial: some View {
        switch materialType {
        case .ultraThin:
            // SwiftUI Material.ultraThinMaterial
            Color.glassBg
                .background(.ultraThinMaterial)
        case .thin:
            Color.glassBg
                .background(.thinMaterial)
        case .regular:
            Color.glassBg
                .background(.regularMaterial)
        case .thick:
            Color.glassBg
                .background(.thickMaterial)
        }
    }
    
    // MARK: - Border Overlay
    @ViewBuilder
    private var borderOverlay: some View {
        if hasBorder {
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(Color.glassBorder, lineWidth: 1)
        }
    }
}

// MARK: - View Extension
extension View {
    /// 应用玻璃材质效果
    /// - Parameters:
    ///   - type: 材质类型（.ultraThin / .thin / .regular / .thick）
    ///   - cornerRadius: 圆角半径（默认 0）
    ///   - hasBorder: 是否显示边框（默认 true）
    ///   - hasShadow: 是否显示阴影（默认 false）
    /// - Returns: 应用了玻璃效果的 View
    func glassMaterial(
        _ type: GlassMaterialType = .ultraThin,
        cornerRadius: CGFloat = 0,
        hasBorder: Bool = true,
        hasShadow: Bool = false
    ) -> some View {
        self.modifier(
            GlassMaterialModifier(
                materialType: type,
                cornerRadius: cornerRadius,
                hasBorder: hasBorder,
                hasShadow: hasShadow
            )
        )
    }
}

// MARK: - Glass Material 使用限制
/*
 ⚠️ 重要：玻璃材质仅应用于以下非滚动区域组件
 
 ✅ 允许使用：
 1. Tab Bar（底部导航栏）
 2. Navigation Bar（顶部导航栏，滚动时）
 3. Modal / Sheet（弹窗）
 4. Floating Action Button（浮动按钮）
 5. Toast（提示）
 6. Overlay（遮罩层）
 
 ❌ 禁止使用：
 1. List / ScrollView 中的卡片
 2. 频繁动画的元素
 3. 复杂层级嵌套的视图
 
 原因：玻璃效果使用 backdrop-filter，对滚动性能有影响
 */

// MARK: - Glass Material 使用示例
/*
 1. Tab Bar 样式：
    VStack {
        // Tab 内容
    }
    .frame(height: 49)
    .glassMaterial(.ultraThin, cornerRadius: 0)
 
 2. Modal 样式：
    VStack {
        // Modal 内容
    }
    .padding(Space.l)
    .glassMaterial(.regular, cornerRadius: Radius.l, hasShadow: true)
 
 3. Floating Button 样式：
    Button(action: {}) {
        Image(systemName: "plus")
    }
    .frame(width: 56, height: 56)
    .glassMaterial(.thin, cornerRadius: 28, hasShadow: true)
 
 4. Toast 样式：
    Text("操作成功")
        .padding(Space.m)
        .glassMaterial(.ultraThin, cornerRadius: Radius.s)
 */

// MARK: - Instagram Style Navigation Bar Background
/// Instagram 风格的导航栏背景（滚动时显示玻璃效果）
struct InstagramNavigationBackground: View {
    let isScrolled: Bool
    
    var body: some View {
        if isScrolled {
            Color.glassBg
                .background(.ultraThinMaterial)
                .overlay(
                    Rectangle()
                        .fill(Color.borderLight)
                        .frame(height: 0.5),
                    alignment: .bottom
                )
        } else {
            Color.clear
        }
    }
}

// MARK: - Instagram Style Tab Bar Background
/// Instagram 风格的 Tab Bar 背景
struct InstagramTabBarBackground: View {
    var body: some View {
        Color.glassBg
            .background(.ultraThinMaterial)
            .overlay(
                Rectangle()
                    .fill(Color.borderLight)
                    .frame(height: 0.5),
                alignment: .top
            )
            .ignoresSafeArea(edges: .bottom)
    }
}

