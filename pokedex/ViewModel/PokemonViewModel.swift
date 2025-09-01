//
//  PokemonViewModel.swift
//  pokedex
//
//  Created by Shushant  on 01/09/25.
//


import Foundation


class PokemonViewModel:ObservableObject{
    
    @Published var cards:[PokemonCard] = []
    @Published var isLoading:Bool = false
    
    func fetchPokemons(of type: String, count: Int) async{
        if count < 1 {
            return
        }
        isLoading = true
        defer{
            isLoading = false
        }
        
        do{
            //fetch the list of pokemon of type provided
            guard let typeURL = URL(string: "https://pokeapi.co/api/v2/type/\(type.lowercased())/") else { return }
            let (typeData, _) = try await URLSession.shared.data(from: typeURL)
            
            let typeResponse = try JSONDecoder().decode(PokemonTypeResponse.self, from: typeData)
            
            //Shuffle the pokmon arrray
            let pokeSlots = typeResponse.pokemon.shuffled()
            
            //corner case for limit
            let limit = min(count,pokeSlots.count)
            
            var tempCards: [PokemonCard] = []
            
            //loop through the pokemon.url for each pokemon details
            for i in 0..<limit{
                guard let detailURL = URL(string: pokeSlots[i].pokemon.url) else {return}
                let (pokeData,_) = try await URLSession.shared.data(from: detailURL)
                let pokeDetails = try JSONDecoder().decode(PokemonDetailModel.self, from: pokeData)
                
                //extract image
                let imgURL = pokeDetails.sprites.other.dreamWorld.frontDefault
                
              
                
                //Build the actual detail card
                let card = PokemonCard(
                    pokeNumber: i+1,
                    name: pokeDetails.name.capitalized,
                    type: type,
                    weight: pokeDetails.weight,
                    height: pokeDetails.height,
                    imageUrl: imgURL
                )
                tempCards.append(card)
                
            }
            
            self.cards = tempCards
            print("DEBUG:>>>>> ")
            print(self.cards)
            
        }catch {
            print("❌ Error: \(error)")
        }
    }
    
    
}


struct PokemonCard: Identifiable{
    let id = UUID()
    let pokeNumber: Int
    let name: String
    let type: String
    let weight: Int
    let height: Int
    let imageUrl: String?
}

