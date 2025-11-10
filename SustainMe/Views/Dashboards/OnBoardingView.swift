//
//  OnBoardingView.swift
//  SustainMe
//
//  Created by Udit Rajput on 07/11/25.
//

import SwiftUI

struct OnBoardingView: View {
        
        var body: some View {
            VStack(spacing: 0) {
                // MARK: - Main Content
                VStack(alignment: .leading, spacing: 30) {
                    
                    // Top Bar (Close Button)
                    HStack {
                        Spacer()
                        Button(action: {
                            
                            print("Close")
                        }) {
                            Image(systemName: "xmark")
                                .foregroundColor(.white)
                                .font(.system(size: 20, weight: .bold))
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)
                    
                    // Buttons (Sign Up / Log In)
                    HStack(spacing: 12) {
                        Button(action: {
                            print("Sign Up tapped")
                        }) {
                            Text("Sign Up")
                                .font(.system(size: 16, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color("ThemeYellow"))
                                .foregroundColor(.black)
                                .cornerRadius(6)
                        }
                        
                        Button(action: {
                            print("Log In tapped")
                        }) {
                            Text("Log In")
                                .font(.system(size: 16, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .overlay(
                                    RoundedRectangle(cornerRadius: 6)
                                        .stroke(Color("ThemeYellow"), lineWidth: 1.5)
                                )
                                .foregroundColor(Color("ThemeYellow"))
                        }
                    }
                    .padding(.horizontal)
                    
                    VStack(spacing: 10) {
                                
                                menuRow(icon: "ic_name", title: "Name of the Profile")

                                dividerLine

                                menuRow(icon: "ic_watchlist", title: "Watchlist / Favourites")

                                dividerLine

                                menuRow(icon: "ic_download", title: "Downloads")

                                dividerLine

                                menuRow(icon: "ic_subscription", title: "Buy Subscription / Plan")

                                dividerLine

                                menuRow(icon: "ic_contactus", title: "Contact Us")

                                dividerLine

                                menuRow(icon: "ic_privacy", title: "Privacy Policy")

                                dividerLine

                                logoutRow
                            }
                            .padding(.vertical, 15)
                            .padding(.horizontal, 20)
                            .background(Color(hex: "21222C"))
                            .cornerRadius(16)
                            .overlay(
                                RoundedRectangle(cornerRadius: 6)
                                    .stroke(Color.init(hex: "262626"), lineWidth: 1)
                            )
                            .padding(.horizontal)
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.black.ignoresSafeArea())
                
                // MARK: - Bottom Tab Bar
                //CustomTabBar(selectedTab: $selectedTab)
            }
            .background(Color("Black"))
        }
    
    
    private var dividerLine: some View {
        Rectangle()
            .fill(Color.white.opacity(0.15))
            .frame(height: 1)
            .padding(.vertical, 10)
    }

    private func menuRow(icon: String, title: String, underline: Bool = false) -> some View {
        HStack(spacing: 15) {
            Image(icon)
                .frame(width: 22)

            if underline {
                Text(title)
                    .foregroundColor(.white)
                    .underline(true, color: Color.blue)
            } else {
                Text(title)
                    .foregroundColor(.white)
            }

            Spacer()
        }
        .font(.system(size: 17))
    }

    
    private var logoutRow: some View {
        HStack(spacing: 15) {
            Image("ic_logout")
                .foregroundColor(.red)
                .frame(width: 22)

            Text("Logout")
                .foregroundColor(.red)

            Spacer()
        }
        .font(.system(size: 17))
    }
    
}






#Preview {
    OnBoardingView()
}
