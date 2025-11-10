//
//  HomeView.swift
//  SustainMe
//
//  Created by Udit Rajput on 07/11/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var vm = HomeViewModel()
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 0) {
                
                    ZStack(alignment: .top){
                        HeroGridSection()
                        
                        Image("ic_tcn").padding(.top,50)
                    }
                VStack(spacing: 30){
                    IntroSection()
                        .padding(.top,-50)
                    
                    ExploreCategoriesBar()
                    
                    CategoryCardsSection(categories: vm.categories)
                    
                    StreamingDevicesSection(platforms: vm.platforms)
                    
                    FAQSection(faqs: $vm.faqs)
                    
                    PlansSection(plans: vm.plans)
                    
                    FinalTrialBanner()
                }
            }
            .padding(.bottom, 40)
        }.background(Color.black.ignoresSafeArea())
        .ignoresSafeArea()
    }
}

struct HeroGridSection: View {
    var body: some View {
        VStack(spacing: 16) {
            Image("ic_grid_hero")
                .resizable()

        }
    }
}

struct IntroSection: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("The Creative Network")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(.white)

            Text("The Creative Network delivers the best creative stories with documentaries, interviews, and exclusive series.")
                .foregroundColor(.gray)
                .font(.system(size: 15))
                .multilineTextAlignment(.center)

            Button(action: {}) {
                Text("Explore now")
                    .foregroundColor(.black)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(Color("ThemeYellow"))
                    .cornerRadius(8)
            }
           
        }.padding()
        
    }
}


struct ExploreCategoriesBar: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Explore our wide variety of categories:")
                .foregroundColor(.white)
                .font(.system(size: 22, weight: .medium))

           
            Text("The Creative Network delivers the best creative stories with documentaries, interviews, and exclusive series.")
                .foregroundColor(.gray)
                .font(.system(size: 15))
        }
        .padding(.horizontal, 15)
    }
}
struct CategoryCardsSection: View {
    let categories: [CategoryModel]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 15) {
                ForEach(categories) { cat in
                    VStack {
                        Image(cat.image)
                            .resizable()
                        
                        
                        HStack() {
                            Text(cat.title)
                                .foregroundColor(.white)
                                .font(.system(size: 17, weight: .medium))
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundColor(.white.opacity(0.8))
                        }
                        
                        Spacer()
                    }
                    .padding(20)
                    .background(Color.white.opacity(0.05))
                    .cornerRadius(12)
                    //.padding(.horizontal)
                }
            }
        }.padding(.leading,15)
    }
}

struct StreamingDevicesSection: View {
    let platforms: [PlatformModel]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text("We Provide you streaming experience across various devices.")
                .font(.system(size: 22, weight: .medium))
                .foregroundColor(.white)
                .padding(.horizontal)
           
            
            Text(" With The Creative Network, you can enjoy your favorite movies and TV shows anytime, anywhere.")
                .foregroundColor(.gray)
                .font(.system(size: 15))
                .padding(.horizontal)
           

            ForEach(platforms) { p in
                VStack(alignment: .leading, spacing: 8) {

                    HStack(spacing: 12) {
                        Image(p.icon)
                            .foregroundColor(Color("ThemeYellow"))
                           

                        Text(p.title)
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))
                        Spacer()
                    }

                    Text(p.description)
                        .foregroundColor(.gray)
                        .font(.system(size: 14))
                        .padding(.top, 20)
                }
                .padding()
                .background(
                           LinearGradient(
                               colors: [
                                 Color(hex: "FDC33B").opacity(0.0),
                                 Color(hex: "FDC33B").opacity(0.0),
                                 Color(hex: "FDC33B").opacity(0.0),
                                 Color(hex: "FDC33B").opacity(0.15),
                                  
                               ],
                               startPoint: .bottom,
                               endPoint: .topTrailing
                           )
                       )
                .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color(hex:"262626"), lineWidth: 1.5)
                        )
                .cornerRadius(8)
                .padding(.horizontal)
            }
        }
    }
}


struct FAQSection: View {
    @Binding var faqs: [FAQModel]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            Text("Frequently Asked Questions")
                .foregroundColor(.white)
                .font(.system(size: 22, weight: .bold))
                .padding(.horizontal)

            Text(" Got questions? We've got answers! Check out our FAQ section to find answers to the most common questions about The Creative India.")
                .foregroundColor(.gray)
                .font(.system(size: 15))
                .padding(.horizontal)
            
            
            Button(action: {}) {
                Text("Ask a Question")
                    .foregroundColor(.black)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(Color("ThemeYellow"))
                    .cornerRadius(8)
            }
            .padding(.horizontal)
            
            ForEach($faqs) { $faq in
                VStack(alignment: .leading, spacing: 20) {

                    HStack {
                        Text(faq.question)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)

                        Spacer()

                        Image(systemName: faq.isExpanded ? "minus" : "plus")
                            .foregroundColor(Color("ThemeYellow"))
                    }
                    .onTapGesture {
                        faq.isExpanded.toggle()
                    }

                    if faq.isExpanded {
                        Text(faq.answer)
                            .foregroundColor(.gray)
                            .font(.system(size: 15))
                    }

                    Image("ic_line")
                  //  Divider().background(Color.white.opacity(0.2))
                }
                .padding(.horizontal)
            }.padding(.top,10)
        }
    }
}


struct PlansSection: View {
    let plans: [PlanModel]

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Choose the plan that's right for you")
                .foregroundColor(.white)
                .font(.system(size: 26, weight: .bold))
                .padding(.horizontal)

            Text("Join The Creative Network and select from our flexible subscription options tailored to suit your viewing preferences. Get ready for non-stop entertainment!")
                .foregroundColor(.gray)
                .font(.system(size: 15))
                .padding(.horizontal)
            
            
            
            ForEach(plans) { plan in
                VStack(alignment: .leading, spacing: 20) {

                    Text(plan.name)
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .medium))

                    Text(plan.description)
                        .foregroundColor(.gray)
                        .font(.system(size: 14))

                   // HStack{
                        Text(plan.price)
                            .foregroundColor(.white)
                            .font(.system(size: 22, weight: .bold))
                        +
                        Text("/year")
                            .foregroundColor(.gray)
                            .font(.system(size: 14))
                   // }

                    HStack {
                        
                        Button(action: {}) {
                            Text(" Start Free Trial")
                                .foregroundColor(Color.white)
                                .padding()
                                .background(Color.black)
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.init(hex: "262626"))
                                )
                        }
                        
                        Button(action: {}) {
                            Text("Choose Plan")
                                .foregroundColor(.black)
                                .padding()
                                .background(Color("ThemeYellow"))
                                .cornerRadius(8)
                        }

                        
                    }
                    
                    Spacer()
                }
                .padding()
                .background(Color(hex: "1A1A1A"))
                .cornerRadius(6)
                .overlay(
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color.init(hex: "262626"), lineWidth: 1.5)
                )
                .padding(.leading, 15)
               
            }
        }
    }
}


struct FinalTrialBanner: View {
    var body: some View {
        ZStack {
            Image("trial")
                .resizable()
                .scaledToFill()
                .frame(height: 334)
                .clipped()

            VStack(spacing: 10) {
                VStack(spacing: 10){
                    Text("Start your free trial today!")
                        .foregroundColor(.white)
                        .font(.system(size: 26, weight: .bold))
                        .multilineTextAlignment(.center)
                    
                    Text("This is a clear and concise call to action that encourages users to sign up for a free trial of The Creative Network.")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))
                        .multilineTextAlignment(.center)
                }.frame(width: 280)
                
                                                                                                    
                Button(action: {}) {
                    Text("Start a Free Trial")
                        .foregroundColor(.black)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(Color("ThemeYellow"))
                        .cornerRadius(8)
                }.padding(.top,30)
            }
        }
        .cornerRadius(12)
        .padding()
    }
}





#Preview {
    HomeView()
}
