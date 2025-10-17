import SwiftUI

struct AuthEmailView: View {
    @State private var email: String = ""
    @State private var errorMessage: String = ""
    @FocusState private var isEmailFocused: Bool
    var onContinue: (String) -> Void
    var onBack: (() -> Void)?
    
    private var isValidEmail: Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // 导航栏
            if let back = onBack {
                HStack {
                    Button(action: back) {
                        Image(systemName: "arrow.left")
                            .font(.headline)
                            .foregroundColor(.textSecondary)
                            .frame(width: 44, height: 44)
                    }
                    
                    Spacer()
                    
                    Text("登录 / 注册")
                        .font(.headline)
                        .foregroundColor(.textPrimary)
                    
                    Spacer()
                    
                    Color.clear.frame(width: 44, height: 44)
                }
                .padding(.horizontal, Space.l)
                .padding(.vertical, Space.m)
            }
            
            ScrollView {
                VStack(spacing: Space.xl) {
                    // Logo & 欢迎
                    VStack(spacing: Space.l) {
                        // Logo
                        ZStack {
                            RoundedRectangle(cornerRadius: Radius.l)
                                .fill(
                                    LinearGradient(
                                        colors: [Color.brandPrimary, Color.brandAccent],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 64, height: 64)
                            
                            Text("纸")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.white)
                        }
                        
                        VStack(spacing: Space.s) {
                            Text("欢迎来到纸条作文AI")
                                .font(.title3)
                                .foregroundColor(.textPrimary)
                            
                            Text("使用邮箱快速登录或注册")
                                .font(.body)
                                .foregroundColor(.textSecondary)
                        }
                    }
                    .padding(.top, Space.xl)
                    
                    // 邮箱输入
                    VStack(alignment: .leading, spacing: Space.s) {
                        HStack(spacing: Space.m) {
                            Image(systemName: "envelope")
                                .font(.body)
                                .foregroundColor(.textTertiary)
                            
                            TextField("输入你的邮箱地址", text: $email)
                                .font(.body)
                                .foregroundColor(.textPrimary)
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                                .focused($isEmailFocused)
                                .onChange(of: email) {
                                    errorMessage = ""
                                }
                        }
                        .padding(Space.l)
                        .background(Color.bgSecondary)
                        .cornerRadius(Radius.m)
                        .overlay(
                            RoundedRectangle(cornerRadius: Radius.m)
                                .stroke(
                                    errorMessage.isEmpty ? (isEmailFocused ? Color.brandPrimary : Color.bgTertiary) : Color.dangerText,
                                    lineWidth: isEmailFocused && errorMessage.isEmpty ? 2 : 1
                                )
                        )
                        
                        if !errorMessage.isEmpty {
                            Text(errorMessage)
                                .font(.footnote)
                                .foregroundColor(.dangerText)
                        }
                    }
                    
                    // 继续按钮
                    DesignButton("继续", isDisabled: !isValidEmail) {
                        handleContinue()
                    }
                    
                    // 分隔线
                    HStack(spacing: Space.l) {
                        Rectangle()
                            .fill(Color.bgTertiary)
                            .frame(height: 1)
                        
                        Text("或")
                            .font(.caption2)
                            .foregroundColor(.textTertiary)
                        
                        Rectangle()
                            .fill(Color.bgTertiary)
                            .frame(height: 1)
                    }
                    
                    // 第三方登录（V1.0禁用）
                    VStack(spacing: Space.m) {
                        DesignButton("微信登录", icon: "message.fill", style: .secondary, isDisabled: true) {
                            // TODO: 微信登录
                        }
                        
                        DesignButton("使用 Apple ID 登录", icon: "applelogo", style: .secondary, isDisabled: true) {
                            // TODO: Apple登录
                        }
                    }
                    
                    // 协议文字
                    VStack(spacing: 0) {
                        (Text("继续即代表你同意")
                            .foregroundColor(.textTertiary) +
                        Text("《用户协议》")
                            .foregroundColor(.brandPrimary) +
                        Text("和")
                            .foregroundColor(.textTertiary) +
                        Text("《隐私政策》")
                            .foregroundColor(.brandPrimary))
                            .font(.caption2)
                    }
                    .multilineTextAlignment(.center)
                }
                .padding(.horizontal, Space.l)
            }
        }
        .background(Color.bgPrimary)
    }
    
    private func handleContinue() {
        if email.isEmpty {
            errorMessage = "请输入邮箱地址"
            return
        }
        if !isValidEmail {
            errorMessage = "请输入正确的邮箱格式"
            return
        }
        errorMessage = ""
        onContinue(email)
    }
}

#Preview {
    AuthEmailView(
        onContinue: { email in
            print("Continue with: \(email)")
        },
        onBack: {
            print("Back")
        }
    )
}

