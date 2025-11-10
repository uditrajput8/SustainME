//
//  MoviesModel.swift
//  SustainMe
//
//  Created by Udit Rajput on 10/11/25.
//

import Foundation
import SwiftUI



struct HeroModel: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let image: String
}

struct ContentItem: Identifiable {
    let id = UUID()
    let image: String
    let title: String
}

struct MovieCategoryModel: Identifiable {
    let id = UUID()
    let title: String
    let items: [ContentItem]
}
