//
//  RecipeViewCell.swift
//  RecetasRepasoExamen
//
//  Created by Tardes on 29/6/26.
//

import UIKit

class RecipeViewCell: UITableViewCell {
    
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var recipeImageView: UIImageView!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func configure(with recipe: RecipeDTO) {
        self.nameLabel.text = recipe.name
        self.recipeImageView.image = nil //para que no se vean otras imagenes de recetas ya cargadas al reusar una celda
        self.recipeImageView.loadFrom(url: recipe.image)
        
    }

}
