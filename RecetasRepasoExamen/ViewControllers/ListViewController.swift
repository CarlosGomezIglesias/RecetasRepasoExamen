//
//  ViewController.swift
//  RecetasRepasoExamen
//
//  Created by Tardes on 29/6/26.
//

import UIKit

class ListViewController: UIViewController, UITableViewDataSource, UISearchBarDelegate {
    
    @IBOutlet weak var tableView: UITableView!
    
    
    var filteredRecipeList: [RecipeDTO] = []
    var recipeList: [RecipeDTO] = []

    override func viewDidLoad() {
        
        super.viewDidLoad()
        // le decimos al tableview cual es su datasource
        tableView.dataSource = self
        
        //crear el searchbar despues de añadir el navigationcontroller
        let searchController = UISearchController(searchResultsController: nil)
        searchController.searchBar.delegate = self
        searchController.searchBar.placeholder = "Filter..."
        navigationItem.searchController = searchController
        
        searchRecipes(query: "")

            
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredRecipeList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let recipe = filteredRecipeList[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "Recipe Cell", for: indexPath) as! RecipeViewCell
        cell.configure(with: recipe)
        return cell
    }
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        //filterRecipes(query: searchText)
        
    }
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
            searchRecipes(query: searchBar.text ?? "")
        }
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchRecipes(query: "")
    }
    
    func filterRecipes(query: String){
        if !query.isEmpty {
                    filteredRecipeList = recipeList.filter { recipe in
                        recipe.name.lowercased().contains(query.lowercased())
                    }
                } else {
                    filteredRecipeList = recipeList
                }
                tableView.reloadData()
            }
    func searchRecipes(query: String){
        Task {
                    print("Buscando recetas...")
                    recipeList = await RecipeApi.searchRecipesByName(query)
                    filteredRecipeList = recipeList
                    
                    DispatchQueue.main.async {
                        self.tableView.reloadData()
                    }
                }
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let destination = segue.destination as! DetailViewController
        let indexPath = tableView.indexPathForSelectedRow!
        let recipe = filteredRecipeList[indexPath.row]
        destination.recipe = recipe
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

