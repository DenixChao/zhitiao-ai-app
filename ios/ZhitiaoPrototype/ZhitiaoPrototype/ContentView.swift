//
//  ContentView.swift
//  ZhitiaoPrototype
//
//  Created by 曹俊仁 on 2025/10/12.
//

import SwiftUI

struct ContentView: View {
    @State private var navigationPath = NavigationPath()
    @State private var selectedTab: Int = 0
    @State private var showToast = false
    @State private var toastMessage = ""
    @State private var toastType: ToastType = .info
    @State private var showSearchSheet = false
    @State private var searchNavigationPath = NavigationPath()
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Tab 1: 名句
            NavigationStack(path: $navigationPath) {
                QuoteListView(
                    navigationPath: $navigationPath,
                    onSearchTap: { showSearchSheet = true }
                )
                .navigationDestination(for: Route.self) { route in
                    destinationView(for: route)
                }
            }
            .tabItem {
                Label("名句", systemImage: "book.fill")
            }
            .tag(0)
            
            // Tab 2: 练习 (暂未实现)
            NavigationStack {
                Text("练习功能")
                    .font(.title2)
                    .foregroundColor(.textSecondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.bgSecondary)
            }
            .tabItem {
                Label("练习", systemImage: "brain.fill")
            }
            .tag(1)
            
            // Tab 3: 我的
            NavigationStack {
                SettingsView()
            }
            .tabItem {
                Label("我的", systemImage: "person.fill")
            }
            .tag(2)
        }
        .accentColor(.brandPrimary)
        .toast(isPresented: $showToast, message: toastMessage, type: toastType)
        .sheet(isPresented: $showSearchSheet, onDismiss: {
            searchNavigationPath = NavigationPath()
        }) {
            NavigationStack(path: $searchNavigationPath) {
                QuoteSearchView(navigationPath: $searchNavigationPath)
                    .navigationDestination(for: Route.self) { route in
                        searchDestinationView(for: route)
                    }
            }
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
        }
    }
    
    @ViewBuilder
    private func destinationView(for route: Route) -> some View {
        switch route {
        case .quoteList:
            QuoteListView(
                navigationPath: $navigationPath,
                onSearchTap: { showSearchSheet = true }
            )
        case .quoteDetail(let quote):
            QuoteDetailView(quote: quote, navigationPath: $navigationPath)
        case .quoteSearch:
            QuoteSearchView(navigationPath: $navigationPath)
        case .selection(let quote):
            SelectionView(quote: quote, navigationPath: $navigationPath)
        case .generation:
            GenerationView(navigationPath: $navigationPath)
        case .generationResult(let paragraph):
            GenerationResultView(paragraph: paragraph, navigationPath: $navigationPath)
        case .settings:
            SettingsView()
        }
    }
    
    @ViewBuilder
    private func searchDestinationView(for route: Route) -> some View {
        switch route {
        case .quoteDetail(let quote):
            QuoteDetailView(quote: quote, navigationPath: $searchNavigationPath)
        case .selection(let quote):
            SelectionView(quote: quote, navigationPath: $searchNavigationPath)
        case .generation:
            GenerationView(navigationPath: $searchNavigationPath)
        case .generationResult(let paragraph):
            GenerationResultView(paragraph: paragraph, navigationPath: $searchNavigationPath)
        default:
            EmptyView()
        }
    }
}

#Preview {
    ContentView()
}
