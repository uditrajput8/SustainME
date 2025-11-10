//
//  ArtistViewModel.swift
//  SustainMe
//
//  Created by Udit Rajput on 10/11/25.
//

import Foundation
import SwiftUI

class ArtistDirectoryViewModel: ObservableObject {

    @Published var countries = [
        DropdownItem(name: "India"),
        DropdownItem(name: "USA"),
        DropdownItem(name: "UK")
    ]

    @Published var states = [
        DropdownItem(name: "Delhi"),
        DropdownItem(name: "Maharashtra"),
        DropdownItem(name: "Karnataka")
    ]

    @Published var cities = [
        DropdownItem(name: "Mumbai"),
        DropdownItem(name: "Bangalore"),
        DropdownItem(name: "Pune")
    ]

    @Published var industries = [
        DropdownItem(name: "Film"),
        DropdownItem(name: "Music"),
        DropdownItem(name: "Art")
    ]

    @Published var categories = [
        DropdownItem(name: "Director"),
        DropdownItem(name: "Singer"),
        DropdownItem(name: "Painter")
    ]

    @Published var organisations = [
        DropdownItem(name: "TCN"),
        DropdownItem(name: "Independent"),
        DropdownItem(name: "Agency")
    ]

    // Selected Values
    @Published var selectedCountry: DropdownItem?
    @Published var selectedState: DropdownItem?
    @Published var selectedCity: DropdownItem?
    @Published var selectedIndustry: DropdownItem?
    @Published var selectedCategory: DropdownItem?
    @Published var selectedOrganisation: DropdownItem?
}


struct DropdownItem: Identifiable {
    let id = UUID()
    let name: String
}
