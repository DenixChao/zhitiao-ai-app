import SwiftUI

struct OnboardingPage {
    let icon: String
    let title: String
    let description: String
}

struct OnboardingView: View {
    @State private var currentPage: Int = 0
    @State private var agreedToTerms: Bool = false
    var onComplete: () -> Void
    
    private let pages = [
        OnboardingPage(
            icon: "book",
            title: "海量名句库",
            description: "精选古诗文名句，涵盖小学到高中全年级，每句都有详细背景故事和适用场景"
        ),
        OnboardingPage(
            icon: "sparkles",
            title: "AI智能生成",
            description: "根据你的选择，AI帮你生成个性化段落，让作文更有深度和文采"
        ),
        OnboardingPage(
            icon: "target",
            title: "回忆练习",
            description: "通过互动练习巩固记忆，让好句子真正成为你的写作素材"
        )
    ]
    
    private var isLastPage: Bool {
        currentPage == pages.count - 1
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // 页面指示器
            HStack(spacing: Space.s) {
                ForEach(0..<pages.count, id: \.self) { index in
                    Circle()
                        .fill(index == currentPage ? Color.brandPrimary : Color.bgTertiary)
                        .frame(width: index == currentPage ? 12 : 8, height: index == currentPage ? 12 : 8)
                        .animation(.easeInOut(duration: 0.3), value: currentPage)
                }
            }
            .padding(.top, Space.l)
            .padding(.bottom, Space.xl)
            
            // 内容区域（使用TabView实现滑动）
            TabView(selection: $currentPage) {
                ForEach(Array(pages.enumerated()), id: \.offset) { index, page in
                    VStack(spacing: Space.xl) {
                        Spacer()
                        
                        // 图标
                        Image(systemName: page.icon)
                            .font(.system(size: 128, weight: .thin))
                            .foregroundColor(.brandPrimary)
                            .frame(height: 200)
                        
                        // 标题
                        Text(page.title)
                            .font(.title2)
                            .foregroundColor(.textPrimary)
                            .multilineTextAlignment(.center)
                        
                        // 描述
                        Text(page.description)
                            .font(.body)
                            .foregroundColor(.textSecondary)
                            .multilineTextAlignment(.center)
                            .lineSpacing(6)
                            .frame(maxWidth: 280)
                        
                        // 隐私协议（仅最后一页）
                        if isLastPage {
                            HStack(alignment: .top, spacing: Space.m) {
                                Button(action: { agreedToTerms.toggle() }) {
                                    Image(systemName: agreedToTerms ? "checkmark.square.fill" : "square")
                                        .font(.title3)
                                        .foregroundColor(agreedToTerms ? .brandPrimary : .bgTertiary)
                                }
                                
                                VStack(alignment: .leading, spacing: 0) {
                                    (Text("我已阅读并同意")
                                        .foregroundColor(.textSecondary) +
                                    Text("《隐私政策》")
                                        .foregroundColor(.brandPrimary)
                                        .underline() +
                                    Text("和")
                                        .foregroundColor(.textSecondary) +
                                    Text("《用户协议》")
                                        .foregroundColor(.brandPrimary)
                                        .underline())
                                        .font(.footnote)
                                }
                            }
                            .padding(.top, Space.xl)
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal, Space.xl)
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            
            // 底部按钮
            VStack(spacing: 0) {
                if isLastPage {
                    DesignButton("开始使用", isDisabled: !agreedToTerms) {
                        onComplete()
                    }
                    .padding(Space.l)
                } else {
                    HStack {
                        Button(action: {
                            currentPage = pages.count - 1
                        }) {
                            Text("跳过")
                                .font(.footnote)
                                .foregroundColor(.textTertiary)
                        }
                        
                        Spacer()
                        
                        HStack(spacing: Space.s) {
                            if currentPage > 0 {
                                DesignButton("上一步", style: .tertiary) {
                                    withAnimation {
                                        currentPage -= 1
                                    }
                                }
                            }
                            
                            DesignButton("下一步") {
                                withAnimation {
                                    currentPage += 1
                                }
                            }
                        }
                    }
                    .padding(Space.l)
                }
            }
        }
        .background(Color.bgPrimary)
    }
}

#Preview {
    OnboardingView {
        print("Onboarding completed")
    }
}

