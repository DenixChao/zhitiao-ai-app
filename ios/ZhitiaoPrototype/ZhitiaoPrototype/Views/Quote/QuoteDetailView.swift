import SwiftUI

struct QuoteDetailView: View {
    let quote: Quote
    @Binding var navigationPath: NavigationPath
    
    @State private var isFavorite = false
    
    private let backgroundStory = "这是一句富有深意的名言，体现了作者的人生智慧和哲学思考。这句话至今仍能给我们带来启发和思考。"
    private let scenarios = ["议论文开头", "写人记事", "抒情段落", "结尾升华"]
    
    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(spacing: Space.l) {
                    // 名句卡片
                    VStack(alignment: .leading, spacing: Space.m) {
                        // 作者信息
                        HStack(spacing: Space.m) {
                            // 头像（渐变）
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.brandPrimary, Color.brandAccent],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 32, height: 32)
                                .overlay(
                                    Text(String(quote.author.prefix(1)))
                                        .font(.caption1)
                                        .foregroundColor(.white)
                                )
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text(quote.author)
                                    .font(.headline)
                                    .foregroundColor(.textPrimary)
                                
                                Text(quote.theme)
                                    .font(.caption2)
                                    .foregroundColor(.textTertiary)
                            }
                            
                            Spacer()
                        }
                        
                        // 名句内容
                        Text(quote.content)
                            .font(.quoteBody)  // 18pt Medium
                            .foregroundColor(.textPrimary)
                            .instagramLineHeight(lineHeight: 28.8, fontSize: 18)
                            .fixedSize(horizontal: false, vertical: true)
                        
                        // 标签
                        HStack(spacing: Space.s) {
                            tagView(quote.difficulty.displayName)
                            tagView(quote.theme)
                        }
                    }
                    .padding(Space.l)
                    .background(Color.bgPrimary)
                    .cornerRadius(Radius.l)  // 20pt年轻化圆角
                    .applyShadow(Shadow.md)
                    
                    // 背景故事
                    VStack(alignment: .leading, spacing: Space.m) {
                        HStack(spacing: Space.s) {
                            Image(systemName: "book")
                                .font(.body)
                                .foregroundColor(.brandPrimary)
                            
                            Text("背景故事")
                                .font(.headline)
                                .foregroundColor(.textPrimary)
                        }
                        
                        Text(backgroundStory)
                            .font(.body)
                            .foregroundColor(.textSecondary)
                            .lineSpacing(8)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(Space.l)
                    .background(Color.bgSecondary)
                    .cornerRadius(Radius.m)
                    
                    // 适用场景
                    VStack(alignment: .leading, spacing: Space.m) {
                        HStack(spacing: Space.s) {
                            Image(systemName: "lightbulb")
                                .font(.body)
                                .foregroundColor(.brandPrimary)
                            
                            Text("适用场景")
                                .font(.headline)
                                .foregroundColor(.textPrimary)
                        }
                        
                        // 场景标签流式布局
                        FlowLayout(spacing: Space.s) {
                            ForEach(scenarios, id: \.self) { scenario in
                                Text(scenario)
                                    .font(.footnote)
                                    .foregroundColor(.textSecondary)
                                    .padding(.horizontal, Space.m)
                                    .padding(.vertical, Space.s)
                                    .background(Color.bgPrimary)
                                    .cornerRadius(Radius.m)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: Radius.m)
                                            .stroke(Color.bgTertiary, lineWidth: 1)
                                    )
                            }
                        }
                    }
                    .padding(Space.l)
                    .background(Color.bgPrimary)
                    .cornerRadius(Radius.m)
                    
                    // 难度等级
                    VStack(alignment: .leading, spacing: Space.m) {
                        Text("难度等级")
                            .font(.headline)
                            .foregroundColor(.textSecondary)
                        
                        HStack(spacing: Space.xs) {
                            ForEach(1...3, id: \.self) { level in
                                Image(systemName: level <= difficultyLevel ? "star.fill" : "star")
                                    .font(.body)
                                    .foregroundColor(level <= difficultyLevel ? .brandAccent : .bgTertiary)
                            }
                        }
                    }
                    .padding(Space.l)
                    .background(Color.bgPrimary)
                    .cornerRadius(Radius.m)
                    
                    // 底部空白（为固定按钮留空间）
                    Color.clear.frame(height: 80)
                }
                .padding(Space.l)
            }
            .background(Color.bgSecondary)
            
            // 底部固定按钮
            VStack(spacing: 0) {
                Divider()
                    .background(Color.bgTertiary)
                
                DesignButton("开始学习") {
                    navigationPath.append(Route.selection(quote))
                }
                .padding(Space.l)
            }
            .background(.ultraThinMaterial)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    isFavorite.toggle()
                }) {
                    Image(systemName: isFavorite ? "star.fill" : "star")
                        .font(.headline)
                        .foregroundColor(isFavorite ? .brandAccent : .textSecondary)
                }
            }
        }
    }
    
    private func tagView(_ text: String) -> some View {
        Text(text)
            .font(.caption2)
            .foregroundColor(.textSecondary)
            .padding(.horizontal, Space.s)
            .padding(.vertical, Space.xs)
            .background(Color.bgSecondary)
            .cornerRadius(Radius.m)
    }
    
    private var difficultyLevel: Int {
        switch quote.difficulty {
        case .primary: return 1
        case .junior: return 2
        case .senior: return 3
        }
    }
}

// MARK: - FlowLayout Helper
struct FlowLayout: Layout {
    var spacing: CGFloat = 8
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        var totalHeight: CGFloat = 0
        var totalWidth: CGFloat = 0
        
        var lineWidth: CGFloat = 0
        var lineHeight: CGFloat = 0
        
        for size in sizes {
            if lineWidth + size.width > proposal.width ?? 0 {
                totalHeight += lineHeight + spacing
                lineWidth = size.width
                lineHeight = size.height
            } else {
                lineWidth += size.width + spacing
                lineHeight = max(lineHeight, size.height)
            }
            totalWidth = max(totalWidth, lineWidth)
        }
        
        totalHeight += lineHeight
        return CGSize(width: totalWidth, height: totalHeight)
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var lineX = bounds.minX
        var lineY = bounds.minY
        var lineHeight: CGFloat = 0
        
        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            
            if lineX + size.width > bounds.maxX {
                lineX = bounds.minX
                lineY += lineHeight + spacing
                lineHeight = 0
            }
            
            subview.place(at: CGPoint(x: lineX, y: lineY), proposal: .unspecified)
            lineX += size.width + spacing
            lineHeight = max(lineHeight, size.height)
        }
    }
}

#Preview {
    NavigationStack {
        QuoteDetailView(quote: MockData.quotes[0], navigationPath: .constant(NavigationPath()))
    }
}

