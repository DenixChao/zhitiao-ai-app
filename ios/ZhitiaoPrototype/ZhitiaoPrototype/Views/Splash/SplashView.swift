import SwiftUI

struct SplashView: View {
    @State private var isRotating = false
    
    var body: some View {
        VStack(spacing: Space.xl) {
            Spacer()
            
            // Logo容器
            ZStack {
                RoundedRectangle(cornerRadius: Radius.xl)
                    .fill(
                        LinearGradient(
                            colors: [Color.brandPrimary, Color.brandAccent],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 120, height: 120)
                    .applyShadow(Shadow.lg)
                
                Text("纸")
                    .font(.system(size: 60, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
            }
            
            // App名称
            Text("纸条作文AI")
                .font(.title2)
                .foregroundColor(.textPrimary)
            
            // 英文副标题
            Text("Zhitiao Writing AI")
                .font(.caption2)
                .foregroundColor(.textTertiary)
                .padding(.bottom, Space.xl)
            
            // 加载指示器
            ZStack {
                Circle()
                    .stroke(Color.brandPrimary.opacity(0.2), lineWidth: 2)
                    .frame(width: 20, height: 20)
                
                Circle()
                    .trim(from: 0, to: 0.75)
                    .stroke(Color.brandPrimary, style: StrokeStyle(lineWidth: 2, lineCap: .round))
                    .frame(width: 20, height: 20)
                    .rotationEffect(.degrees(isRotating ? 360 : 0))
                    .animation(.linear(duration: 1).repeatForever(autoreverses: false), value: isRotating)
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.bgPrimary)
        .onAppear {
            isRotating = true
        }
    }
}

#Preview {
    SplashView()
}

