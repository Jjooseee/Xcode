import Foundation

final class PersonajesAPI {

    func fetchPersonajes() async throws -> [Personaje] {
        
        let url: URL
        let data: Data
        let respuesta: PersonajesRespuesta
        let personajes: [Personaje]
        let response: URLResponse
        
        url = URL(string: "https://rickandmortyapi.com/api/character")!
        (data, response) = try await URLSession.shared.data(from: url)

        respuesta = try JSONDecoder().decode(
            PersonajesRespuesta.self,
            from: data
        )

        return respuesta.results
    }
}

