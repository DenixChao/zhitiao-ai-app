import SwiftUI

struct DesignButton: View {
    enum ButtonStyle {
        case primary      // 主按钮：品牌色背景，白色文字
        case secondary    // 次要按钮：透明背景，品牌色边框
        case tertiary     // 三级按钮：纯文本，品牌色文字
        case ghost        // 毛玻璃按钮：半透明背景，模糊效果
        case icon         // 图标按钮：圆形，透明背景
    }
    
    enum ButtonSize {
        case large   // Height: 48, Padding: 20
        case medium  // Height: 40, Padding: 16
        case small   // Height: 32, Padding: 12
    }
    
    let title: String
    let icon: String?
    let style: ButtonStyle
    let size: ButtonSize
    let isLoading: Bool
    let isDisabled: Bool
    let action: () -> Void
    
    @State private var isPressed = false
    
    init(
        _ title: String,
        icon: String? = nil,
        style: ButtonStyle = .primary,
        size: ButtonSize = .medium,
        isLoading: Bool = false,
        isDisabled: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.icon = icon
        self.style = style
        self.size = size
        self.isLoading = isLoading
        self.isDisabled = isDisabled
        self.action = action
    }
    
    var body: some View {
        Button(action: {
            guard !isLoading && !isDisabled else { return }
            action()
        }) {
            Group {
                if style == .icon {
                    // Icon按钮：圆形，固定尺寸44x44
                    iconButtonContent
                } else {
                    // 其他按钮：标准布局
                    standardButtonContent
                }
            }
        }
        .disabled(isDisabled || isLoading)
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .animation(.easeInOut(duration: 0.1), value: isPressed)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
        .opacity(isDisabled ? 0.5 : 1.0)
    }
    
    // MARK: - Standard Button Content
    private var standardButtonContent: some View {
        HStack(spacing: sizeConfig.iconSpacing) {
            if isLoading {
                ProgressView()
                    .tint(textColor)
            } else if let icon = icon {
                Image(systemName: icon)
                    .font(.system(size: sizeConfig.iconSize))
            }
            
            Text(title)
                .font(sizeConfig.font)
        }
        .foregroundColor(textColor)
        .frame(height: style == .tertiary ? nil : sizeConfig.height)  // tertiary自适应高度
        .frame(maxWidth: style == .tertiary ? nil : .infinity)
        .padding(.horizontal, sizeConfig.horizontalPadding)
        .background(
            Group {
                if style == .ghost {
                    // Ghost按钮：毛玻璃效果
                    backgroundColor
                        .background(.ultraThinMaterial)
                } else {
                    backgroundColor
                }
            }
        )
        .cornerRadius(Radius.m)
        .overlay(
            RoundedRectangle(cornerRadius: Radius.m)
                .stroke(borderColor, lineWidth: borderWidth)
        )
    }
    
    // MARK: - Icon Button Content
    private var iconButtonContent: some View {
        ZStack {
            if let icon = icon {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(textColor)
            }
        }
        .frame(width: 44, height: 44)
        .background(backgroundColor)
        .clipShape(Circle())
    }
    
    // MARK: - Size Configuration
    private var sizeConfig: SizeConfig {
        switch size {
        case .large:
            return SizeConfig(height: 48, horizontalPadding: Space.xl, font: .callout, iconSize: 20, iconSpacing: Space.s)
        case .medium:
            return SizeConfig(height: 40, horizontalPadding: Space.l, font: .body, iconSize: 17, iconSpacing: Space.s)
        case .small:
            return SizeConfig(height: 32, horizontalPadding: Space.m, font: .footnote, iconSize: 14, iconSpacing: Space.xs)
        }
    }
    
    // MARK: - Color Configuration
    private var backgroundColor: Color {
        if isLoading || isDisabled {
            return style == .primary ? Color.brandDisabled : Color.clear
        }
        
        switch style {
        case .primary:
            return isPressed ? Color.brandPressed : Color.brandPrimary
        case .secondary:
            return isPressed ? Color.brandPrimary.opacity(0.05) : Color.clear
        case .tertiary:
            return Color.clear
        case .ghost:
            return Color.white.opacity(0.2)
        case .icon:
            return isPressed ? Color.bgTertiary : Color.clear
        }
    }
    
    private var textColor: Color {
        switch style {
        case .primary:
            return .white
        case .secondary:
            return .brandPrimary
        case .tertiary:
            return .brandPrimary
        case .ghost:
            return .white
        case .icon:
            return .textSecondary
        }
    }
    
    private var borderColor: Color {
        switch style {
        case .primary, .tertiary, .ghost, .icon:
            return .clear
        case .secondary:
            return .brandPrimary
        }
    }
    
    private var borderWidth: CGFloat {
        style == .secondary ? 1.5 : 0
    }
    
    struct SizeConfig {
        let height: CGFloat
        let horizontalPadding: CGFloat
        let font: Font
        let iconSize: CGFloat
        let iconSpacing: CGFloat
    }
}

// MARK: - Preview
#Preview {
    ZStack {
        // 深色背景用于测试Ghost按钮
        Color.black.opacity(0.8)
            .ignoresSafeArea()
        
        VStack(spacing: Space.l) {
            // 5个变体展示
            DesignButton("Primary Button", icon: "envelope", style: .primary) { }
            DesignButton("Secondary Button", style: .secondary) { }
            DesignButton("Tertiary Button", style: .tertiary) { }
            DesignButton("Ghost Button", style: .ghost) { }
            DesignButton("", icon: "ellipsis", style: .icon) { }
            
            Divider()
            
            // 状态展示
            DesignButton("Loading", isLoading: true) { }
            DesignButton("Disabled", isDisabled: true) { }
        }
        .padding()
    }
}

