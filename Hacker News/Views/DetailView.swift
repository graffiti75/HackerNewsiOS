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
        WebView(urlString: url)
    }
}

#Preview {
    DetailView(url: "https://www.google.com")
}
