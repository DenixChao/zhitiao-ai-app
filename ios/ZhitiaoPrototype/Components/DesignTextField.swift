import SwiftUI

struct DesignTextField: View {
    @Binding var text: String
    let placeholder: String
    let icon: String?
    let isSecure: Bool
    let errorMessage: String?
    let maxLength: Int?
    
    @FocusState private var isFocused: Bool
    
    init(
        text: Binding<String>,
        placeholder: String,
        icon: String? = nil,
        isSecure: Bool = false,
        errorMessage: String? = nil,
        maxLength: Int? = nil
    ) {
        self._text = text
        self.placeholder = placeholder
        self.icon = icon
        self.isSecure = isSecure
        self.errorMessage = errorMessage
        self.maxLength = maxLength
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: Space.s) {  // 8px
            HStack(spacing: Space.m) {  // 12px
                if let icon = icon {
                    Image(systemName: icon)
                        .foregroundColor(iconColor)
                        .font(.body)  // 17pt
                }
                
                if isSecure {
                    SecureField(placeholder, text: $text)
                        .textFieldStyle(.plain)
                        .font(.body)  // 17pt
                        .foregroundColor(.textPrimary)
                        .focused($isFocused)
                        .onChange(of: text) { oldValue, newValue in
                            if let maxLength = maxLength, newValue.count > maxLength {
                                text = String(newValue.prefix(maxLength))
                            }
                        }
                } else {
                    TextField(placeholder, text: $text)
                        .textFieldStyle(.plain)
                        .font(.body)  // 17pt
                        .foregroundColor(.textPrimary)
                        .focused($isFocused)
                        .onChange(of: text) { oldValue, newValue in
                            if let maxLength = maxLength, newValue.count > maxLength {
                                text = String(newValue.prefix(maxLength))
                            }
                        }
                }
            }
            .padding(Space.l)
            .background(Color.bgSurface)
            .cornerRadius(Radius.m)  // 12pt 圆角
            .overlay(
                RoundedRectangle(cornerRadius: Radius.m)
                    .stroke(borderColor, lineWidth: borderWidth)
            )
            .overlay(
                // Focus ring效果（对齐Web focus-visible:ring）
                RoundedRectangle(cornerRadius: Radius.m)
                    .stroke(borderColor.opacity(0.2), lineWidth: isFocused ? 3 : 0)
                    .padding(-3)
            )
            .animation(.easeInOut(duration: 0.15), value: isFocused)
            
            if let errorMessage = errorMessage {
                HStack(spacing: Space.xs) {  // 4px
                    Image(systemName: "exclamationmark.circle.fill")
                        .font(.caption2)  // 11pt
                    Text(errorMessage)
                        .font(.caption2)  // 11pt
                }
                .foregroundColor(.dangerText)
            }
        }
    }
    
    private var iconColor: Color {
        if errorMessage != nil {
            return .dangerText
        } else if isFocused {
            return .brandPrimary
        } else {
            return .textSecondary
        }
    }
    
    private var borderColor: Color {
        if errorMessage != nil {
            return .dangerBorder
        } else if isFocused {
            return .borderFocus
        } else {
            return .borderDefault
        }
    }
    
    private var borderWidth: CGFloat {
        if errorMessage != nil {
            return 1.5  // 错误状态：更粗边框
        } else if isFocused {
            return 1.5  // 聚焦状态：更粗边框
        } else {
            return 1.0  // 默认状态
        }
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: Space.l) {
        DesignTextField(text: .constant(""), placeholder: "请输入邮箱", icon: "envelope")
        DesignTextField(text: .constant("test@example.com"), placeholder: "请输入邮箱", icon: "envelope")
        DesignTextField(text: .constant(""), placeholder: "请输入密码", icon: "lock", isSecure: true)
        DesignTextField(text: .constant("error@example.com"), placeholder: "请输入邮箱", icon: "envelope", errorMessage: "邮箱格式不正确")
    }
    .padding()
}

