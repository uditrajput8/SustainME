//
//  ArtistView.swift
//  SustainMe
//
//  Created by Udit Rajput on 07/11/25.
//

import SwiftUI

struct ArtistView: View {
    
    @StateObject private var vm = ArtistDirectoryViewModel()
      @State private var searchText = ""
    var body: some View {
        ZStack(alignment :.top){
            Image("Artist_bg")
                .resizable()
              //  .scaledToFill()
                .ignoresSafeArea()

            VStack(alignment: .trailing, spacing: 20) {
                // Search bar
                HStack {
                   

                    TextField("Search your documentaries here", text: $searchText)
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
               // .padding(.horizontal)

                // Dropdowns
                VStack {
                    CustomDropdown(title: "Select Country",
                                   items: vm.countries,
                                   selectedItem: $vm.selectedCountry)

                    CustomDropdown(title: "Select State",
                                   items: vm.states,
                                   selectedItem: $vm.selectedState)

                    CustomDropdown(title: "Select City",
                                   items: vm.cities,
                                   selectedItem: $vm.selectedCity)

                    CustomDropdown(title: "Select Industry",
                                   items: vm.industries,
                                   selectedItem: $vm.selectedIndustry)

                    CustomDropdown(title: "Select Category",
                                   items: vm.categories,
                                   selectedItem: $vm.selectedCategory)

                    CustomDropdown(title: "Select Organisation",
                                   items: vm.organisations,
                                   selectedItem: $vm.selectedOrganisation)
                }.frame(width: 250)
                .padding(.horizontal)

                // Search Button
                Button(action: {}) {
                    Text("Search")
                        .foregroundColor(.black)
                        .font(.system(size: 17, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white.opacity(0.70))
                        .cornerRadius(12)
                    
                }.frame(width: 250)
                .padding(.horizontal)

            }.padding()
        }

    }
}


//MARK: - DropDown
struct CustomDropdown: View {
    var title: String
    var items: [DropdownItem]
    
    @Binding var selectedItem: DropdownItem?
    @State private var isExpanded = false

    var body: some View {
        VStack() {
            Button(action: { withAnimation { isExpanded.toggle() } }) {
                HStack() {
                    Text(selectedItem?.name ?? title)
                        .foregroundColor(Color(hex: "B3B3B3"))
                   Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(.white)
                }
                .padding()
                .background(Color(hex:"000000").opacity(0.70))
                .cornerRadius(6)
                .overlay(
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color.init(hex: "FFFFFF").opacity(0.60), lineWidth: 1)
                )
            }

            if isExpanded {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(items) { item in
                        Text(item.name)
                            .foregroundColor(.white)
                            .onTapGesture {
                                selectedItem = item
                                withAnimation { isExpanded = false }
                            }
                    }
                }.padding()
                .frame(width: 250)
                .background(Color.white.opacity(0.62))
                .cornerRadius(10)
                
                .transition(.opacity)
            }
        }
    }
}


#Preview {
    ArtistView()
}
