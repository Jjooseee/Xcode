import SwiftUI

struct ContentView: View {

    @State var personajes: [Personaje] = []

    let api = PersonajesAPI()

    var body: some View {
        NavigationStack {
            List(personajes, id: \.id) { personaje in
                HStack(spacing: 16) {

                    AsyncImage(url: URL(string: personaje.image)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 60, height: 60)
                    .clipShape(Circle())

                    VStack(alignment: .leading) {
                        Text(personaje.name)
                            .font(.headline)

                        Text(personaje.species)
                            .font(.subheadline)
                            .foregroundStyle(.primary)
                        
                        Text(personaje.status)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        Text(personaje.origin.name)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                         
                        
                        Text(personaje.gender)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        Text(personaje.type ?? "")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.vertical, 4)
            }
            .navigationTitle("Personajes")
            .task {
                personajes = (try? await api.fetchPersonajes()) ?? []
            }
        }
    }
}

#Preview {
    ContentView()
}
