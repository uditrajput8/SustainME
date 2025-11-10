//
//  HomeViewModel.swift
//  SustainMe
//
//  Created by Udit Rajput on 10/11/25.
//

import SwiftUI
import Foundation

class HomeViewModel: ObservableObject {

    @Published var categories: [CategoryModel] = [
        CategoryModel(title: "Filmmakers", image: "cat1"),
        CategoryModel(title: "Musicians", image: "cat2"),
        CategoryModel(title: "Filmmakers", image: "cat1"),
   
    ]

    @Published var platforms: [PlatformModel] = [
        PlatformModel(icon: "ic_mobile", title: "Smartphones",
                      description: "The Creative Network is optimized for both Android and iOS smartphones. Download our app from the Google Play Store or the Apple App Store"),
        PlatformModel(icon: "ic_tab", title: "Tablet",
                      description: "The Creative Network is optimized for both Android and iOS smartphones. Download our app from the Google Play Store or the Apple App Store"),
        PlatformModel(icon: "ic_tv", title: "Smart TV",
                      description: "The Creative Network is optimized for both Android and iOS smartphones. Download our app from the Google Play Store or the Apple App Store"),
        PlatformModel(icon: "ic_laptop", title: "Laptops",
                      description: "SThe Creative Network is optimized for both Android and iOS smartphones. Download our app from the Google Play Store or the Apple App Store")
    ]

    @Published var faqs: [FAQModel] = [
        FAQModel(question: "What is The Creative Network?",
                 answer: "TThe Creative Network is a streaming service that allows you to watch movies and shows on demand."),
        FAQModel(question: "How much does The Creative Network cost?",
                 answer: "Plans start at various pricing tiers."),
        FAQModel(question: "What content is available?",
                 answer: "Documentaries, interviews, and more."),
        FAQModel(question: "How do I watch?",
                 answer: "The Creative Network is a streaming service that allows you to watch movies and shows on demand.")
    ]

    @Published var plans: [PlanModel] = [
        PlanModel(name: "Basic Plan",
                  description: "Enjoy an extensive library of movies and shows, featuring a range of content, including recently released titles.",
                  price: "$99.99"),

        PlanModel(name: "Standard Plan",
                  description: "Enjoy an extensive library of movies and shows, featuring a range of content, including recently released titles.",
                  price: "$199.99"),

        PlanModel(name: "Premium Plan",
                  description: "Enjoy an extensive library of movies and shows, featuring a range of content, including recently released titles.",
                  price: "$299.99")
    ]
}
