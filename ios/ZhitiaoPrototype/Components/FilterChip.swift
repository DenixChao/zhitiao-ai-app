import SwiftUI

struct FilterChip: View {
    let label: String
    let isActive: Bool
    let action: () -> Void
    
    init(_ label: String, isActive: Bool = false, action: @escaping () -> Void = {}) {
        self.label = label
        self.isActive = isActive
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.subhead)  // 15pt（接近14px）
                .foregroundColor(isActive ? .white : .textSecondary)
                .padding(.horizontal, Space.l)  // 16px
                .padding(.vertical, 10)  // 2.5 * 4 = 10px
                .background(isActive ? Color.brandPrimary : Color.bgSecondary)
                .cornerRadius(Radius.m)  // 12px
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Preview
#Preview {
    HStack(spacing: Space.s) {
        FilterChip("全部", isActive: true) { }
        FilterChip("简单", isActive: false) { }
        FilterChip("中等", isActive: false) { }
        FilterChip("困难", isActive: false) { }
    }
    .padding()
}

