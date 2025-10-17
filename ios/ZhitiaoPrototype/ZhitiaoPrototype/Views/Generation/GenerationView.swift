import SwiftUI

struct GenerationView: View {
    @Binding var navigationPath: NavigationPath
    
    @State private var progress: Double = 0
    @State private var messageIndex: Int = 0
    @State private var isRotating = false
    
    let motivationalMessages = [
        "思考中...",
        "组织语言...",
        "润色文字...",
        "即将完成..."
    ]
    
    var body: some View {
        VStack(spacing: Space.xl) {
            Spacer()
            
            // 加载动画
            ZStack {
                // 外圈（脉动）
                Circle()
                    .stroke(Color.brandPrimary.opacity(0.2), lineWidth: 4)
                    .frame(width: 128, height: 128)
                    .scaleEffect(isRotating ? 1.1 : 1.0)
                    .opacity(isRotating ? 0.5 : 1.0)
                    .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: isRotating)
                
                // 旋转圈
                Circle()
                    .trim(from: 0, to: 0.75)
                    .stroke(
                        Color.brandPrimary,
                        style: StrokeStyle(lineWidth: 4, lineCap: .round)
                    )
                    .frame(width: 128, height: 128)
                    .rotationEffect(.degrees(isRotating ? 360 : 0))
                    .animation(.linear(duration: 2.0).repeatForever(autoreverses: false), value: isRotating)
                
                // 中心图标
                Text("✨")
                    .font(.system(size: 40))
            }
            .frame(height: 200)
            .padding(.bottom, Space.l)
            
            // 状态文字
            VStack(spacing: Space.s) {
                Text("AI 正在为你创作...")
                    .font(.title3)
                    .foregroundColor(.textPrimary)
                
                Text(motivationalMessages[messageIndex])
                    .font(.body)
                    .foregroundColor(.textSecondary)
                    .animation(.easeInOut(duration: 0.3), value: messageIndex)
            }
            .padding(.bottom, Space.m)
            
            // 进度条
            VStack(spacing: Space.xs) {
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: Radius.pill)
                            .fill(Color.bgTertiary)
                            .frame(height: 4)
                        
                        RoundedRectangle(cornerRadius: Radius.pill)
                            .fill(Color.brandPrimary)
                            .frame(width: geometry.size.width * progress, height: 4)
                            .animation(.easeOut(duration: 0.3), value: progress)
                    }
                }
                .frame(width: 200, height: 4)
            }
            .padding(.bottom, Space.xl)
            
            // 提示信息
            HStack(alignment: .top, spacing: Space.s) {
                Image(systemName: "lightbulb.fill")
                    .font(.footnote)
                    .foregroundColor(.brandAccent)
                
                Text("小提示：生成后可以重新生成最多3次")
                    .font(.footnote)
                    .foregroundColor(.textTertiary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(Space.m)
            .background(Color.bgSecondary)
            .cornerRadius(Radius.m)
            .frame(maxWidth: 300)
            .padding(.bottom, Space.l)
            
            // 取消按钮
            DesignButton("取消", style: .tertiary) {
                navigationPath.removeLast()
            }
            
            Spacer()
        }
        .padding(Space.l)
        .navigationBarBackButtonHidden(true)
        .onAppear {
            startAnimation()
        }
    }
    
    private func startAnimation() {
        isRotating = true
        
        // 进度条动画
        Timer.scheduledTimer(withTimeInterval: 0.06, repeats: true) { timer in
            if progress >= 1.0 {
                timer.invalidate()
                // 模拟完成后跳转
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    navigationPath.append(Route.generationResult(MockData.generatedParagraph))
                }
            } else {
                progress += 0.02
            }
        }
        
        // 文字轮播
        Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { _ in
            messageIndex = (messageIndex + 1) % motivationalMessages.count
        }
    }
}

#Preview {
    NavigationStack {
        GenerationView(navigationPath: .constant(NavigationPath()))
    }
}

