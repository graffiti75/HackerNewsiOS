//
//  DetailView.swift
//  Hacker News
//
//  Created by graffiti75 on 07/10/25.
//

import SwiftUI

struct DetailView: View {
    
    let url: String?
    
    var body: some View {
//        WebView(urlString: url)
        Group {
            if url != nil {
                WebView(urlString: url)
                    .ignoresSafeArea(edges: .bottom)
            } else {
                ContentUnavailableView(
                    "No URL Available",
                    systemImage: "link.slash",
                    description: Text("This post doesn't have a URL")
                )
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    DetailView(url: "https://www.google.com")
}
