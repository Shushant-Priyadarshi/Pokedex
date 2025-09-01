//
//  FindPokemonView.swift
//  pokedex
//
//  Created by Shushant  on 31/08/25.
//

import SwiftUI

struct FindPokemonView: View {
    
    let types = ["Normal","Fire","Water","Grass","Electric","Ice",
                 "Fighting","Poison","Ground","Flying","Psychic",
                 "Bug","Rock","Ghost","Dragon","Dark","Steel","Fairy"]
    
    @StateObject var pokemonviewmodel = PokemonViewModel()
    @State private var selectedType:String = "Normal"
    @State private var limit:String = ""
  
    
    let columns = [
         GridItem(.flexible()),
         GridItem(.flexible())
     ]
    
    var body: some View {
        
        
        VStack(spacing: 20){
            
            HStack{
                Text("Select Pokémon Type")
                    .font(.title3)
                Spacer()
                
                Menu {
                    ForEach(types, id: \.self) { type in
                        Button(type) {
                            selectedType = type
                        }
                    }
                } label: {
                    Label(selectedType, systemImage: "chevron.down")
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(10)
                        .foregroundStyle(.white)
                        .frame(width: 150)
                }
                
            }
            
            HStack{
                Text("Number of Cards")
                    .font(.title3)
                    .frame(width: 180, alignment: .leading)
                Spacer()
                TextField("Enter Number",text: $limit)
                    .keyboardType(.numberPad)
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.6))
                    )
                    .frame(width: 150)
                
                
                
                
            }
            
            HStack{
                Button {
                    Task{
                         await pokemonviewmodel.fetchPokemons(of: selectedType, count: Int(limit) ?? 5)
                        
                    }
                } label: {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(LinearGradient(colors: [.purple, .indigo], startPoint: .topLeading, endPoint: .bottomLeading))
                        .frame(width: 370, height: 60 , alignment: .trailing)
                        .overlay(
                            HStack(spacing:10){
                                Image(systemName: "magnifyingglass")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                Text("Fetch Cards")
                                    .font(.title2)
                                    .fontWeight(.semibold)
                                
                            }.foregroundColor(.white)
                        )
                }
                
            }
            
            if pokemonviewmodel.isLoading{
                ProgressView("Loading..")
            }else{
                ScrollView{
                    LazyVGrid(columns: columns, spacing: 2){
                        ForEach(pokemonviewmodel.cards, id: \.id){pokemon in
                            NavigationLink {
                                PokemonDetailView(pokemon: pokemon)
                            } label: {
                                PokemonCardView(pokemon: pokemon)
                            }

                           
                        }
                    }
                }
            }
           
            Spacer()
            
            
        }
        .padding()
        .navigationTitle("Find Pokémon")
    }
}

#Preview {
    NavigationView{
        FindPokemonView()
    }
}
