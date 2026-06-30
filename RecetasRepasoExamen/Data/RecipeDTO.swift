//
//  RecipeDTO.swift
//  RecetasRepasoExamen
//
//  Created by Tardes on 29/6/26.
//
struct RecipeDTO: Codable {
    let id: Int
    let name: String
    let image: String
    let ingredients: [String]
    let instructions: [String]
    let difficulty: String
    let type: String
    let servings: Int
    
    enum CodingKeys: String, CodingKey {
        case id,name,image,ingredients,instructions,difficulty,servings
        case type = "cuisine"
    }
}

struct RecipeListDTO: Codable {
    let recipes: [RecipeDTO]
    
}
