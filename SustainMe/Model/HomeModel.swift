//
//  HomeViewModel.swift
//  SustainMe
//
//  Created by Udit Rajput on 10/11/25.
//



import SwiftUI

// MARK: - Category Model
struct CategoryModel: Identifiable {
    let id = UUID()
    let title: String
    let image: String
}

// MARK: - Platform Model
struct PlatformModel: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let description: String
}

// MARK: - FAQ Model
struct FAQModel: Identifiable {
    let id = UUID()
    let question: String
    let answer: String
    var isExpanded: Bool = false
}

// MARK: - Plan Model
struct PlanModel: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let price: String
}
