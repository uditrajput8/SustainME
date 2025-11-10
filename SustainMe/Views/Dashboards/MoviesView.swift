//
//  MoviesView.swift
//  SustainMe
//
//  Created by Udit Rajput on 07/11/25.
//

import SwiftUI

struct MoviesView: View {
    @StateObject private var vm = MoviesViewModel()
       @State private var searchText = ""

    
    var body: some View {
        VStack(spacing: 0) {

                   ScrollView(.vertical, showsIndicators: false) {
                       VStack(alignment: .leading, spacing: 2) {
                           
                           // MARK: - Search Bar
                           SearchBar(text: $searchText)
                           
                           HeroBanner(hero: vm.hero)
                           
                           
                           
                           
                           // MARK: - Dynamic Categories
                           VStack(spacing: 40) {
                           ForEach(vm.categories) { category in
                               VStack(alignment: .leading, spacing: 25) {
                                   Text(category.title)
                                       .foregroundColor(.white)
                                       .font(.system(size: 18, weight: .semibold))
                                       .padding(.horizontal)
                                   
                                   ScrollView(.horizontal, showsIndicators: false) {
                                       HStack(spacing: 12) {
                                           ForEach(category.items) { item in
                                               Image(item.image)
                                                   .resizable()
                                                   
                                           }
                                       }
                                       .padding(.horizontal)
                                   }
                               }
                           }
                           }.padding(.leading,10)

                           Spacer(minLength: 40)
                       }
                   }.frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.black.ignoresSafeArea())

                   // Bottom tab bar
                 
               }.background(Color("Black"))
           }
}


struct SearchBar: View {
    @Binding var text: String

    var body: some View {
        HStack {
           

            TextField("Search your artist here", text: $text)
                .foregroundColor(.white)
            
            Spacer()
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.init(hex: "141414"))
        .overlay(
            RoundedRectangle(cornerRadius: 4)
                .stroke(Color.init(hex: "262626"), lineWidth: 1.5)
        )
        .padding([.leading,.trailing],15)
        .padding(.horizontal)
    }
}

struct HeroBanner: View {
    let hero: HeroModel

    var body: some View {
        ZStack(alignment: .bottom) {
            Image(hero.image)
                .resizable()
                .scaledToFill()
                .frame(height: 500)
                

            VStack(spacing: 10) {
                Text(hero.subtitle)
                    .foregroundColor(.white)
                    .font(.system(size: 14))
                    .tracking(1)

                Text(hero.title)
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)

                Button(action: {}) {
                    HStack {
                        Image(systemName: "play.fill")
                        Text("Play Now")
                    }
                    .foregroundColor(.black)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(Color.white)
                    .cornerRadius(8)
                }

                Button(action: {}) {
                    Text("More Details")
                        .foregroundColor(.white.opacity(0.9))
                        .font(.system(size: 14))
                }.padding(.top,20)
            }
            .padding(.bottom, 40)
        }
    }
}




#Preview {
    MoviesView()
}
