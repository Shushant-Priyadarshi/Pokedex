import SwiftUI
import SDWebImageSwiftUI

struct PokemonDetailView: View {
    let pokemon: PokemonCard
    
    var body: some View {
        ZStack {
            // Background gradient based on type
            LinearGradient(
                gradient: Gradient(colors: backgroundColors(for: pokemon.type)),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            
                VStack(spacing: 20) {
                    Spacer()
                    
                    // Pokemon Image
                    if let urlString = pokemon.imageUrl,
                       !urlString.isEmpty,
                       let url = URL(string: urlString) {
                        WebImage(url: url)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 180, height: 180)
                            .shadow(color: .black.opacity(0.2), radius: 10, x: 5, y: 5)
                            .padding(.top, 40)
                    }else{
                        Image("pokeball")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 68, height: 68)
                            .padding([.bottom, .trailing], 4)
                        
                    }
                    
                    // Name & Type
                    VStack(spacing: 8) {
                        Text(pokemon.name.capitalized)
                            .font(.largeTitle.bold())
                            .foregroundColor(.white)
                            .shadow(radius: 5)
                        
                        HStack{
                            Text(pokemon.type.capitalized)
                                .font(.headline)
                                .foregroundColor(.white.opacity(0.9))
                                .padding(.horizontal, 16)
                                .padding(.vertical, 6)
                                .background(
                                    Capsule()
                                        .fill(Color.white.opacity(0.2))
                                )
                            
                            Text("Height: \(pokemon.height)")
                                .font(.headline)
                                .foregroundColor(.white.opacity(0.9))
                                .padding(.horizontal, 16)
                                .padding(.vertical, 6)
                                .background(
                                    Capsule()
                                        .fill(Color.white.opacity(0.2))
                                )
                            
                            Text("Height: \(pokemon.weight)")
                                .font(.headline)
                                .foregroundColor(.white.opacity(0.9))
                                .padding(.horizontal, 16)
                                .padding(.vertical, 6)
                                .background(
                                    Capsule()
                                        .fill(Color.white.opacity(0.2))
                                )
                        }
                        
                    }
                    .padding(.bottom, 60)
                    
                    
                    Spacer()
                    
                    
                }
                
          
        }
        
    }
    
    // MARK: - Background Gradient by Type
    func backgroundColors(for type: String) -> [Color] {
        switch type.lowercased() {
        case "normal":   return [.gray.opacity(0.6), .gray.opacity(0.3)]
        case "fire":     return [.red, .orange]
        case "water":    return [.blue, .cyan]
        case "grass":    return [.green, .mint]
        case "electric": return [.yellow, .orange]
        case "ice":      return [.cyan, .teal]
        case "fighting": return [.orange, .red]
        case "poison":   return [.purple, .indigo]
        case "ground":   return [.brown, .orange.opacity(0.8)]
        case "flying":   return [.indigo, .blue]
        case "psychic":  return [.pink, .purple]
        case "bug":      return [.green, .yellow]
        case "rock":     return [.brown, .gray]
        case "ghost":    return [.indigo, .black]
        case "dragon":   return [.purple, .blue]
        case "dark":     return [.black, .gray]
        case "steel":    return [.gray, .blue.opacity(0.5)]
        case "fairy":    return [.pink, .purple.opacity(0.6)]
        default:         return [.teal, .blue] // fallback
        }
    }

}


#Preview(){
    PokemonDetailView(
        pokemon:PokemonCard(
            pokeNumber: 10,
            name: "meoth",
            type: "normal",
            weight:45,
            height: 45,
            imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/dream-world/235.svg")
    )
}

