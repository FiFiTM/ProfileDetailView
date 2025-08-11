//
//  ContentView.swift
//  ProfileDetailView
//
//  Created by Bartosz Pabian on 11/08/2025.
//

import SwiftUI

struct User {
    let name: String
    let age: Int
    let location: String
    var isPremium: Bool
}

struct ProfileDetailView: View {
    @State private var user = User(name: "John Smith", age: 28, location: "New York", isPremium: true)
    
    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                VStack(spacing: 15) {
                    Text(user.name)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    HStack(spacing: 20) {
                        Text("Age: \(user.age)")
                        Text("Location: \(user.location)")
                    }
                    .foregroundColor(.gray)
                }
                .padding(30)
                .background(Color.white)
                .cornerRadius(15)
                .shadow(radius: 5)
                
                VStack {
                    HStack {
                        Spacer()
                        Text("Premium")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(8)
                            .background(user.isPremium ? Color.orange : Color.clear)
                            .cornerRadius(8)
                            .opacity(user.isPremium ? 1.0 : 0.0)
                    }
                    .padding(.top, 10)
                    .padding(.trailing, 10)
                    Spacer()
                }
            }
            
            Button("Toggle Premium") {
                user.isPremium.toggle()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ProfileDetailView()
}
