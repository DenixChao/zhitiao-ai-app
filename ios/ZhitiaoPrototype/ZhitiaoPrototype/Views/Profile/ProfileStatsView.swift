import SwiftUI

struct ProfileStatsView: View {
    let level: Int
    let levelTitle: String
    let currentXP: Int
    let nextLevelXP: Int
    let totalQuotes: Int
    let totalParagraphs: Int
    let totalPractices: Int
    let averageAccuracy: Int
    let studyDays: Int
    let streak: Int
    
    private var xpProgress: Double {
        Double(currentXP) / Double(nextLevelXP)
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: Space.xl) {
                // 等级卡片
                VStack(alignment: .leading, spacing: Space.l) {
                    HStack(alignment: .firstTextBaseline, spacing: Space.s) {
                        Text("Lv.\(level)")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text(levelTitle)
                            .font(.title3)
                            .foregroundColor(.white.opacity(0.8))
                    }
                    
                    Text("经验: \(currentXP)/\(nextLevelXP)")
                        .font(.footnote)
                        .foregroundColor(.white.opacity(0.8))
                    
                    // XP进度条
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: Radius.pill)
                                .fill(Color.white.opacity(0.2))
                                .frame(height: 6)
                            
                            RoundedRectangle(cornerRadius: Radius.pill)
                                .fill(Color.white)
                                .frame(width: geometry.size.width * xpProgress, height: 6)
                                .animation(.easeOut(duration: 0.5), value: xpProgress)
                        }
                    }
                    .frame(height: 6)
                }
                .padding(Space.xl)
                .background(
                    LinearGradient(
                        colors: [Color.brandPrimary, Color.brandAccent],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .cornerRadius(Radius.l)
                .applyShadow(Shadow.lg)
                
                // 学习数据
                VStack(alignment: .leading, spacing: Space.l) {
                    Text("学习数据")
                        .font(.headline)
                        .foregroundColor(.textPrimary)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: Space.m) {
                        statCard(value: totalQuotes, label: "累计学习", suffix: "句")
                        statCard(value: totalParagraphs, label: "生成段落", suffix: "篇")
                        statCard(value: totalPractices, label: "练习次数", suffix: "次")
                        statCard(value: averageAccuracy, label: "平均正确率", suffix: "%")
                    }
                }
                
                // 学习日历
                VStack(alignment: .leading, spacing: Space.l) {
                    HStack {
                        Text("学习日历")
                            .font(.headline)
                            .foregroundColor(.textPrimary)
                        
                        Spacer()
                        
                        HStack(spacing: Space.xs) {
                            Image(systemName: "arrow.up.right")
                                .font(.caption1)
                                .foregroundColor(.brandAccent)
                            
                            Text("连续 \(streak) 天")
                                .font(.footnote)
                                .foregroundColor(.brandAccent)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: Space.m) {
                        Text("已学习 \(studyDays) 天")
                            .font(.body)
                            .foregroundColor(.textSecondary)
                        
                        // 简化的日历展示（7x4网格）
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 7), spacing: 4) {
                            ForEach(0..<28, id: \.self) { index in
                                RoundedRectangle(cornerRadius: 2)
                                    .fill(index < studyDays ? Color.brandPrimary : Color.bgTertiary)
                                    .frame(height: 24)
                            }
                        }
                    }
                    .padding(Space.l)
                    .background(Color.bgPrimary)
                    .cornerRadius(Radius.m)
                }
                
                // 成就徽章（占位）
                VStack(alignment: .leading, spacing: Space.l) {
                    Text("成就徽章")
                        .font(.headline)
                        .foregroundColor(.textPrimary)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: Space.m) {
                            ForEach(0..<5, id: \.self) { index in
                                VStack(spacing: Space.s) {
                                    ZStack {
                                        Circle()
                                            .fill(
                                                LinearGradient(
                                                    colors: [Color.brandAccent, Color.brandPrimary],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                            .frame(width: 60, height: 60)
                                        
                                        Image(systemName: "star.fill")
                                            .font(.title2)
                                            .foregroundColor(.white)
                                    }
                                    
                                    Text("成就\(index + 1)")
                                        .font(.caption2)
                                        .foregroundColor(.textSecondary)
                                }
                            }
                        }
                        .padding(.vertical, Space.xs)
                    }
                }
            }
            .padding(Space.l)
        }
        .background(Color.bgSecondary)
        .navigationTitle("数据统计")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func statCard(value: Int, label: String, suffix: String) -> some View {
        VStack(spacing: Space.m) {
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text("\(value)")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.brandPrimary)
                
                Text(suffix)
                    .font(.footnote)
                    .foregroundColor(.textTertiary)
            }
            
            Text(label)
                .font(.caption2)
                .foregroundColor(.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(Space.l)
        .background(Color.bgSecondary)
        .cornerRadius(Radius.l)
    }
}

#Preview {
    NavigationStack {
        ProfileStatsView(
            level: 5,
            levelTitle: "勤学苦练",
            currentXP: 750,
            nextLevelXP: 1000,
            totalQuotes: 48,
            totalParagraphs: 32,
            totalPractices: 15,
            averageAccuracy: 85,
            studyDays: 18,
            streak: 7
        )
    }
}

