import SwiftUI

enum ToastType {
    case info
    case success
    case warning
    case danger
    
    var icon: String {
        switch self {
        case .info: return "info.circle.fill"
        case .success: return "checkmark.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .danger: return "xmark.circle.fill"
        }
    }
    
    var iconColor: Color {
        switch self {
        case .info: return .brandPrimary
        case .success: return .successText
        case .warning: return .warningText
        case .danger: return .dangerText
        }
    }
}

struct DesignToast: View {
    let message: String
    let type: ToastType
    @Binding var isPresented: Bool
    
    var body: some View {
        if isPresented {
            HStack(spacing: Space.m) {  // 12px
                Image(systemName: type.icon)
                    .foregroundColor(type.iconColor)
                    .font(.body)  // 17pt regular
                
                Text(message)
                    .font(.footnote)  // 13pt regular
                    .foregroundColor(.textPrimary)
                    .lineLimit(2)
                
                Spacer()
            }
            .padding(Space.l)  // 16px
            .background(.ultraThinMaterial)
            .cornerRadius(Radius.m)  // 12pt 圆角
            .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
            .padding(.horizontal, Space.l)  // 16px
            .transition(.move(edge: .top).combined(with: .opacity))
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation {
                        isPresented = false
                    }
                }
            }
        }
    }
}

// MARK: - Toast Modifier
struct ToastModifier: ViewModifier {
    @Binding var isPresented: Bool
    let message: String
    let type: ToastType
    
    func body(content: Content) -> some View {
        ZStack(alignment: .top) {
            content
            
            DesignToast(message: message, type: type, isPresented: $isPresented)
                .padding(.top, 50)
        }
    }
}

extension View {
    func toast(isPresented: Binding<Bool>, message: String, type: ToastType = .info) -> some View {
        self.modifier(ToastModifier(isPresented: isPresented, message: message, type: type))
    }
}

// MARK: - Preview
#Preview {
    VStack {
        Text("主视图")
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .toast(isPresented: .constant(true), message: "这是一条提示信息", type: .success)
}

