//
//  ZhitiaoPrototypeApp.swift
//  ZhitiaoPrototype
//
//  Created by 曹俊仁 on 2025/10/12.
//

import SwiftUI

@main
struct ZhitiaoPrototypeApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                #if DEBUG
                .onReceive(NotificationCenter.default.publisher(for: Notification.Name("INJECTION_BUNDLE_NOTIFICATION"))) { _ in
                    print("🔥 Hot reload triggered")
                }
                #endif
        }
    }
}
