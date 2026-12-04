{{#fluent}}import FluentKit
{{/fluent}}import RoutingKit
import Vapor

func routes(_ app: Application{{#fluent}}, databases: Databases{{/fluent}}) async throws {
    {{#leaf}}let renderer = app.viewRenderer
    app.get { _ in
        try await renderer.render("index", ["title": "Hello Vapor!"])
    }{{/leaf}}{{^leaf}}app.get { req async in
        "It works!"
    }{{/leaf}}

    app.get("hello") { req async -> String in
        "Hello, world!"
    }{{#fluent}}

    try await app.register(collection: TodoController(databases: databases)){{/fluent}}
}
