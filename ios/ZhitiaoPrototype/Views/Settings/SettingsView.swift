import SwiftUI

struct SettingsView: View {
    @AppStorage("user_grade") private var userGrade: String = "JUNIOR"
    @State private var showGradeSelector = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: Space.xl) {
                // 年级设置
                VStack(alignment: .leading, spacing: Space.m) {
                    Text("学习设置")
                        .font(.headline)
                        .foregroundColor(.textPrimary)
                    
                    SettingRow(
                        icon: "graduationcap.fill",
                        title: "当前年级",
                        value: gradeDisplayName,
                        showArrow: true
                    ) {
                        showGradeSelector = true
                    }
                }
                .padding(Space.l)
                .background(Color.bgSecondary)
                .cornerRadius(Radius.l)
                
                // 通用设置
                VStack(alignment: .leading, spacing: Space.m) {
                    Text("通用")
                        .font(.headline)
                        .foregroundColor(.textPrimary)
                    
                    VStack(spacing: 0) {
                        SettingRow(
                            icon: "bell.fill",
                            title: "通知设置",
                            showArrow: true
                        ) {
                            // TODO: 跳转到通知设置
                        }
                        
                        Divider()
                            .padding(.leading, 56)
                        
                        SettingRow(
                            icon: "trash.fill",
                            title: "清除缓存",
                            showArrow: true
                        ) {
                            // TODO: 清除缓存功能
                        }
                    }
                    .background(Color.bgPrimary)
                    .cornerRadius(Radius.m)
                }
                .padding(Space.l)
                .background(Color.bgSecondary)
                .cornerRadius(Radius.l)
                
                // 帮助与关于
                VStack(alignment: .leading, spacing: Space.m) {
                    Text("帮助与关于")
                        .font(.headline)
                        .foregroundColor(.textPrimary)
                    
                    VStack(spacing: 0) {
                        SettingRow(
                            icon: "questionmark.circle.fill",
                            title: "帮助与反馈",
                            showArrow: true
                        ) {
                            // TODO: 跳转到帮助页面
                        }
                        
                        Divider()
                            .padding(.leading, 56)
                        
                        SettingRow(
                            icon: "info.circle.fill",
                            title: "关于我们",
                            showArrow: true
                        ) {
                            // TODO: 跳转到关于页面
                        }
                    }
                    .background(Color.bgPrimary)
                    .cornerRadius(Radius.m)
                }
                .padding(Space.l)
                .background(Color.bgSecondary)
                .cornerRadius(Radius.l)
                
                // 版本信息
                Text("版本 1.0.0")
                    .font(.caption1)
                    .foregroundColor(.textTertiary)
                    .padding(.top, Space.l)
            }
            .padding(Space.xl)
        }
        .navigationTitle("设置")
        .navigationBarTitleDisplayMode(.large)
        .sheet(isPresented: $showGradeSelector) {
            GradeSelectorSheet(selectedGrade: $userGrade)
        }
    }
    
    private var gradeDisplayName: String {
        switch userGrade {
        case "PRIMARY": return "小学"
        case "JUNIOR": return "初中"
        case "SENIOR": return "高中"
        default: return "未设置"
        }
    }
}

// MARK: - Setting Row
struct SettingRow: View {
    let icon: String
    let title: String
    var value: String? = nil
    let showArrow: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: Space.l) {
                Image(systemName: icon)
                    .font(.callout)
                    .foregroundColor(.brandPrimary)
                    .frame(width: 24)
                
                Text(title)
                    .font(.body)
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                if let value = value {
                    Text(value)
                        .font(.body)
                        .foregroundColor(.textSecondary)
                }
                
                if showArrow {
                    Image(systemName: "chevron.right")
                        .font(.footnote)
                        .foregroundColor(.textTertiary)
                }
            }
            .padding(Space.l)
        }
    }
}

// MARK: - Grade Selector Sheet
struct GradeSelectorSheet: View {
    @Binding var selectedGrade: String
    @Environment(\.dismiss) private var dismiss
    
    let grades = [
        ("PRIMARY", "小学", "适合 6-12 岁学生"),
        ("JUNIOR", "初中", "适合 12-15 岁学生"),
        ("SENIOR", "高中", "适合 15-18 岁学生")
    ]
    
    var body: some View {
        NavigationView {
            VStack(spacing: Space.xl) {
                Text("AI 将根据你的年级生成适合的文段")
                    .font(.body)
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.top, Space.xl)
                
                VStack(spacing: Space.l) {
                    ForEach(grades, id: \.0) { grade in
                        GradeOptionCard(
                            code: grade.0,
                            title: grade.1,
                            description: grade.2,
                            isSelected: selectedGrade == grade.0
                        ) {
                            selectedGrade = grade.0
                            dismiss()
                        }
                    }
                }
                .padding(.horizontal, Space.xl)
                
                Spacer()
            }
            .navigationTitle("选择年级")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("取消") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Grade Option Card
struct GradeOptionCard: View {
    let code: String
    let title: String
    let description: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: Space.l) {
                VStack(alignment: .leading, spacing: Space.s) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.textPrimary)
                    
                    Text(description)
                        .font(.footnote)
                        .foregroundColor(.textSecondary)
                }
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.headline)
                        .foregroundColor(.brandPrimary)
                }
            }
            .padding(Space.xl)
            .background(isSelected ? Color.brandPrimary.opacity(0.1) : Color.bgPrimary)
            .cornerRadius(Radius.l)
            .overlay(
                RoundedRectangle(cornerRadius: Radius.l)
                    .stroke(isSelected ? Color.brandPrimary : Color.borderDefault, lineWidth: 2)
            )
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}

