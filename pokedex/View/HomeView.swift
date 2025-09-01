//
//  HomeView.swift
//  pokedex
//
//  Created by Shushant  on 31/08/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationView{
        ZStack{
            Image("background")
                .resizable()
                .scaledToFit()
                .frame(width: 470)
                .rotationEffect(.degrees(0), anchor: .top)
                .offset(x:0,y:-40)
            
            VStack(spacing:20){
                HStack{
                    Text("Poké")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    +
                    Text("Dicks")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(
                            LinearGradient(colors: [.purple,.indigo], startPoint: .topLeading, endPoint: .bottomLeading)
                        )
                    
                }
                .padding(.bottom)
                HStack{
                    Image("homescreen")
                        .resizable()
                        .scaledToFit()
                        .padding(.horizontal,28)
                        
                        
                }
                HStack{
                    Text("Your Pokémon Explorer")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle((LinearGradient(colors: [.white,.gray], startPoint: .leading, endPoint: .trailing)))
                        .overlay(
                            Image("line")
                                .resizable()
                                .scaledToFit()
                                .offset(x: -20,y:20)
                                .frame(width: 230,height: 220)
                            
                            
                            
                        )
                    
                }
            
                HStack{
                    Text("Unleash the power of Pokémon with Pokedeck. ")
                        .foregroundStyle(.gray)
                    +
                    Text("Select number of Pokémon cards ")
                        .foregroundStyle(.white)
                        .fontWeight(.semibold)
                    +
                    Text("and choose the perfect Pokémon type. ")
                        .foregroundStyle(.white)
                        .fontWeight(.semibold)
                    +
                    Text("Whether you're a casual fan or a dedicated collector, discover the full details of each Pokémon and expand your Poké-knowledge!")
                        .foregroundStyle(.gray)
                    
                  
                    
                }.multilineTextAlignment(.center)
                    .font(.subheadline)
                    .padding(.horizontal)
                    
                    
           
                Spacer()
                
                NavigationLink(destination: FindPokemonView()){
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.white)
                        .frame(width: 370, height: 60 , alignment: .trailing)
                        .overlay(
                            HStack(spacing:10){
                                Text("Gotta catch 'em all!")
                                    .font(.title)
                                    .fontWeight(.bold)
                                Image(systemName: "chevron.right")
                            }.foregroundColor(.black)
                        )
                }
                Spacer()
                
                
                
                
            }.padding(.horizontal)
            .frame(maxHeight: 580)
            
         
           
 
            
           
            
        }
    }
    }
    
    
}

#Preview {
    HomeView()
}
