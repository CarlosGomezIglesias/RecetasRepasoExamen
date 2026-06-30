//
//  RecipeApi.swift
//  RecetasRepasoExamen
//
//  Created by Tardes on 29/6/26.
//

import Foundation



class RecipeApi {
    
    static let BASE_URL = "https://dummyjson.com/recipes"
    
    static func searchRecipesByName(_ query: String) async -> [RecipeDTO] {
        guard let url = URL(string: "\(BASE_URL)/search?limit=0&q=\(query)") else {
            print ("Invalid URL")
            return []
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            return try JSONDecoder().decode(RecipeListDTO.self, from: data).recipes
        }catch {
            print("Invalid data")
            return []
        }
    }
    
    static func getRecipeById(_ id: Int) async -> RecipeDTO? {
        guard let url = URL(string: "\(BASE_URL)/\(id)") else {
            print ("Invalid URL")
            return nil
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            return try JSONDecoder().decode(RecipeDTO.self, from: data)
        }catch {
            print("Invalid data")
            return nil
        }
    }
    
    static func getRecipesList() async -> [RecipeDTO] {//limit=0 devuelve todas las recetas, lo suyo es hacerlo paginado
        guard let url = URL(string: "\(BASE_URL)?limit=0") else {
            print ("Invalid URL")
            return []
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            return try JSONDecoder().decode(RecipeListDTO.self, from: data).recipes
        }catch {
            print("Invalid data")
            return []
        }
    }
    
    
}
