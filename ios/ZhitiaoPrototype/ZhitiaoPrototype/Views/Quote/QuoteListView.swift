import SwiftUI

struct QuoteListView: View {
    @Binding var navigationPath: NavigationPath
    let onSearchTap: () -> Void
    @State private var quotes: [Quote] = MockData.quotes
    @State private var searchText: String = ""
    @State private var selectedTheme: String? = nil
    @State private var selectedDifficulty: Quote.Difficulty? = nil
    
    var body: some View {
        VStack(spacing: 0) {
            // AI搜索栏
            SearchBar(
                placeholder: "AI搜索名句、作者...",
                onTap: onSearchTap
            )
            
            // 名句列表
            ScrollView {
                LazyVStack(spacing: Space.m) {  // Instagram 风格：12px 间距
                    ForEach(filteredQuotes) { quote in
                        QuoteCard(quote: quote)
                            .onTapGesture {
                                navigationPath.append(Route.selection(quote))
                            }
                            .transition(.opacity.combined(with: .move(edge: .bottom)))
                    }
                }
                .padding(Space.l)  // Instagram 风格：16px 内边距
            }
        }
        .navigationTitle("名句库")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    navigationPath.append(Route.settings)
                }) {
                    Image(systemName: "gearshape.fill")
                        .font(.headline)
                        .foregroundColor(.brandPrimary)
                }
            }
        }
    }
    
    private var filteredQuotes: [Quote] {
        quotes.filter { quote in
            (searchText.isEmpty || quote.content.contains(searchText) || quote.author.contains(searchText)) &&
            (selectedTheme == nil || quote.theme == selectedTheme) &&
            (selectedDifficulty == nil || quote.difficulty == selectedDifficulty)
        }
    }
}

#Preview {
    NavigationStack {
        QuoteListView(
            navigationPath: .constant(NavigationPath()),
            onSearchTap: {
                print("Search tapped")
            }
        )
    }
}

