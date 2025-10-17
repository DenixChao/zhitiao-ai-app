import SwiftUI

struct AuthVerifyCodeView: View {
    let email: String
    var onVerify: (String) -> Void
    var onBack: () -> Void
    
    @State private var code: [String] = ["", "", "", "", "", ""]
    @State private var countdown: Int = 60
    @State private var hasError: Bool = false
    @FocusState private var focusedField: Int?
    
    private var maskedEmail: String {
        if email.count > 10 {
            return String(email.prefix(3)) + "..." + String(email.suffix(10))
        }
        return email
    }
    
    private var isCodeComplete: Bool {
        code.allSatisfy { !$0.isEmpty }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // 导航栏
            HStack {
                Button(action: onBack) {
                    Image(systemName: "arrow.left")
                        .font(.headline)
                        .foregroundColor(.textSecondary)
                        .frame(width: 44, height: 44)
                }
                
                Spacer()
                
                Text("验证邮箱")
                    .font(.headline)
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                Color.clear.frame(width: 44, height: 44)
            }
            .padding(.horizontal, Space.l)
            .padding(.vertical, Space.m)
            
            ScrollView {
                VStack(spacing: Space.xl) {
                    // 提示信息
                    VStack(spacing: Space.xs) {
                        Text("验证码已发送至")
                            .font(.body)
                            .foregroundColor(.textSecondary)
                        
                        Text(maskedEmail)
                            .font(.body)
                            .foregroundColor(.textPrimary)
                    }
                    .padding(.top, Space.xl)
                    
                    // 验证码输入
                    HStack(spacing: Space.s) {
                        ForEach(0..<6, id: \.self) { index in
                            codeInputField(index: index)
                        }
                    }
                    .padding(.vertical, Space.m)
                    
                    // 重新发送
                    if countdown > 0 {
                        Text("\(countdown)s 后可重新发送")
                            .font(.footnote)
                            .foregroundColor(.textTertiary)
                    } else {
                        Button(action: handleResend) {
                            Text("重新发送验证码")
                                .font(.footnote)
                                .foregroundColor(.brandPrimary)
                        }
                    }
                    
                    // 继续按钮
                    DesignButton("继续", isDisabled: !isCodeComplete) {
                        onVerify(code.joined())
                    }
                    .padding(.top, Space.l)
                }
                .padding(.horizontal, Space.l)
            }
        }
        .background(Color.bgPrimary)
        .onAppear {
            focusedField = 0
            startCountdown()
        }
    }
    
    private func codeInputField(index: Int) -> some View {
        TextField("", text: Binding(
            get: { code[index] },
            set: { newValue in
                handleInput(index: index, value: newValue)
            }
        ))
        .font(.system(size: 28))
        .foregroundColor(.textPrimary)
        .multilineTextAlignment(.center)
        .frame(width: 48, height: 56)
        .background(code[index].isEmpty ? Color.bgSecondary : Color.bgPrimary)
        .cornerRadius(Radius.m)
        .overlay(
            RoundedRectangle(cornerRadius: Radius.m)
                .stroke(
                    hasError ? Color.dangerText : (code[index].isEmpty ? Color.bgTertiary : Color.brandPrimary),
                    lineWidth: 2
                )
        )
        .keyboardType(.numberPad)
        .focused($focusedField, equals: index)
    }
    
    private func handleInput(index: Int, value: String) {
        // 只允许数字
        let filtered = value.filter { $0.isNumber }
        
        if filtered.isEmpty {
            code[index] = ""
            if index > 0 {
                focusedField = index - 1
            }
        } else {
            code[index] = String(filtered.last!)
            hasError = false
            
            // 自动跳转到下一个输入框
            if index < 5 {
                focusedField = index + 1
            } else {
                // 全部输入完成，自动提交
                if isCodeComplete {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        onVerify(code.joined())
                    }
                }
            }
        }
    }
    
    private func handleResend() {
        if countdown == 0 {
            countdown = 60
            startCountdown()
            // TODO: 重新发送验证码
        }
    }
    
    private func startCountdown() {
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            if countdown > 0 {
                countdown -= 1
            } else {
                timer.invalidate()
            }
        }
    }
}

#Preview {
    AuthVerifyCodeView(
        email: "user@example.com",
        onVerify: { code in
            print("Verify: \(code)")
        },
        onBack: {
            print("Back")
        }
    )
}

