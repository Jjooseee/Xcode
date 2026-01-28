import Foundation

struct Personaje: Decodable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String?
    let gender: String
    let origin: Origen
    let image: String
}
