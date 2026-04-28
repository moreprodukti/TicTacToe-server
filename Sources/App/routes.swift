import Swinject
import Vapor
import Web

func routes(_ app: Application, container: Container) throws {
    let controller = container.resolve(GameController.self)!
    try app.register(collection: controller)
}
