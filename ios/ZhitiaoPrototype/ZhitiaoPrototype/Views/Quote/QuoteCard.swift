import SwiftUI

// MARK: - Instagram Style Quote Card
/// 名句卡片组件（Instagram 风格）
struct QuoteCard: View {
    let quote: Quote
    
    var body: some View {
        VStack(alignment: .leading, spacing: Space.m) {
            // 作者信息（类似 Instagram 的 User Header）
            HStack(spacing: Space.s) {
                // 作者头像占位（未来可添加）
                Circle()
                    .fill(Color.brandPrimary.opacity(0.1))
                    .frame(width: 32, height: 32)
                    .overlay(
                Text(String(quote.author.prefix(1)))
                    .font(.caption1)  // 12pt - Avatar内文字
                    .foregroundColor(.brandPrimary)
                    )
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(quote.author)
                        .font(.headline)  // 17pt semibold - 作者名
                        .foregroundColor(.textPrimary)
                    
                    Text(quote.theme)
                        .font(.caption1)  // 12pt - 主题标签
                        .foregroundColor(.textSecondary)
                }
                
                Spacer()
            }
            
            // 名句内容（系统字体版本，更注重可读性）
            Text(quote.content)
                .font(.quoteBody)  // 17px Regular
                .foregroundColor(.textPrimary)
                .instagramLineHeight(lineHeight: 26, fontSize: 17)
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
            
            // 底部信息栏（类似 Instagram Post Info）
            HStack(spacing: Space.m) {
                // 左侧：标签
                HStack(spacing: Space.s) {
                    tagView(quote.theme, color: .brandPrimary)
                    tagView(quote.difficulty.displayName, color: .textSecondary)
                }
                
                Spacer()
                
                // 右侧：热度
                HStack(spacing: Space.xs) {
                    Image(systemName: "flame.fill")
                        .font(.caption1)  // 12pt - 图标
                        .foregroundColor(.brandPrimary)
                    Text("\(quote.hotness)")
                        .font(.caption1)  // 12pt - 热度数字
                        .foregroundColor(.textSecondary)
                }
            }
        }
        .padding(Space.l)  // Instagram 风格：16px 内边距
        .background(Color.bgPrimary)  // 纯白背景
        .cornerRadius(Radius.l)  // 20pt v2.2年轻化圆角
        .applyShadow(Shadow.sm)  // Instagram 极轻阴影
    }
    
    // MARK: - Tag View（Instagram 风格标签）
    private func tagView(_ text: String, color: Color) -> some View {
        Text(text)
            .font(.caption2)  // 11pt - 标签文字
            .foregroundColor(color)
            .padding(.horizontal, Space.s)  // 8px
            .padding(.vertical, Space.xs)  // 4px
            .background(color.opacity(0.1))
            .cornerRadius(Radius.xs)  // 4px 小圆角
    }
}

#Preview {
    QuoteCard(quote: MockData.quotes[0])
        .padding()
}

