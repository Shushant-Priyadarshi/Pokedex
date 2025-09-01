//
//  PokemonModel.swift
//  pokedex
//
//  Created by Shushant  on 01/09/25.
//



import Foundation


struct PokemonTypeResponse:Decodable{
    let pokemon: [PokemonSlot]
    
}

struct PokemonSlot:Decodable{
    let pokemon:PokemonAPIContent
}


struct PokemonAPIContent:Decodable{
    let name:String
    let url:String
}


struct PokemonDetailModel:Decodable{
    let name:String
    let height:Int
    let weight:Int
    let sprites: SpriteDetail
  
    
}



//sprites:
struct SpriteDetail:Decodable{
    let other: MorePokemonImages
}

struct MorePokemonImages:Decodable{
    let dreamWorld: DreamWorldDetail
    
    enum CodingKeys: String, CodingKey {
           case dreamWorld = "dream_world"
       }
}

struct DreamWorldDetail:Decodable{
    let frontDefault:String?
    
    enum CodingKeys: String, CodingKey {
           case frontDefault = "front_default"
       }
}
