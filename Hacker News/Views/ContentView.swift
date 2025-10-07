//
//  ContentView.swift
//  Hacker News
//
//  Created by graffiti75 on 06/10/25.
//

import SwiftUI

struct ContentView: View {
    
//    @ObservedObject var networkManager = NetworkManager()
    
    @StateObject private var networkManager = NetworkManager()
    
    var body: some View {
        NavigationStack {
            Group {
                if networkManager.isLoading {
                    ProgressView("Loading...")
                } else if let error = networkManager.errorMessage {
                    VStack(spacing: 16) {
                        Text("Error")
                            .font(.headline)
                        Text(error)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                        Button("Retry") {
                            Task {
                                await networkManager.fetchData()
                            }
                        }
                    }
                    .padding()
                } else {
                    List(networkManager.posts) { post in
                        NavigationLink(destination: DetailView(url: post.url)) {
                            HStack(spacing: 12) {
                                Text("\(post.points)")
                                    .font(.system(.body, design: .rounded))
                                    .fontWeight(.semibold)
                                    .foregroundColor(.orange)
                                    .frame(minWidth: 40, alignment: .trailing)
                                Text(post.title)
                                    .font(.body)
                                    .lineLimit(2)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .refreshable {
                        await networkManager.fetchData()
                    }
                }
            }
            .navigationTitle("Hacker News")
        }
        .task {
            await networkManager.fetchData()
        }
        
        /*
        NavigationView {
            List(networkManager.posts) { post in
                NavigationLink(destination: DetailView(url: post.url)) {
                    HStack {
                        Text(String(post.points))
                        Text(post.title)
                    }
                }
            }
            .navigationTitle("Hacker News")
        }
        .onAppear() {
            networkManager.fetchData()
        }
         */
    }
}

#Preview {
    ContentView()
}
