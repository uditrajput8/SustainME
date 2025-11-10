//
//  MoviesViewModel.swift
//  SustainMe
//
//  Created by Udit Rajput on 10/11/25.
//


import SwiftUI

class MoviesViewModel: ObservableObject {
    @Published var hero = HeroModel(
        title: "IRRFAN KHAN",
        subtitle: "THE CREATIVE NETWORK ORIGINALS",
        image: "hero"
    )

    @Published var categories: [MovieCategoryModel] = [
        
        MovieCategoryModel(
            title: "Documentaries",
            items: [
                ContentItem(image: "doc1", title: "doc1"),
                ContentItem(image: "doc2", title: "doc2"),
                ContentItem(image: "doc3", title: "doc3"),
                ContentItem(image: "doc2", title: "doc4"),
                ContentItem(image: "doc3", title: "doc5"),
                ContentItem(image: "doc1", title: "doc6"),
            ]
        ),
        
        MovieCategoryModel(
            title: "New Releases",
            items: [
                ContentItem(image: "new1", title: "new1"),
                ContentItem(image: "new2", title: "new2"),
                ContentItem(image: "new3", title: "new3"),
                ContentItem(image: "new2", title: "new4"),
                ContentItem(image: "new1", title: "new5"),
                ContentItem(image: "new2", title: "new6"),
                
            ]
        ),

        MovieCategoryModel(
            title: "Trending Now",
            items: [
                ContentItem(image: "trend1", title: "trend1"),
                ContentItem(image: "trend2", title: "trend2"),
                ContentItem(image: "trend3", title: "trend3"),
                ContentItem(image: "trend2", title: "trend4"),
                ContentItem(image: "trend1", title: "trend5"),
                ContentItem(image: "trend3", title: "trend6")
            ]
        ),
        
        MovieCategoryModel(
            title: "Recommended",
            items: [
                ContentItem(image: "new1", title: "rec1"),
                ContentItem(image: "new2", title: "rec2"),
                ContentItem(image: "new3", title: "rec3"),
                ContentItem(image: "new2", title: "rec4"),
                ContentItem(image: "new1", title: "rec5"),
                ContentItem(image: "new3", title: "rec6")
            ]
        )
    ]
}
