import Configuration
import ConsoleLogger
import Logging
import Vapor

@main
enum Entrypoint {
    static func main() async throws {
        try await withLogger(.init(label: "vapor5.logger")) { _ in
            let config = ConfigReader(providers: [
                CommandLineArgumentsProvider(),
                EnvironmentVariablesProvider(),
            ])
            ConsoleLogger.bootstrapWithConfigReader(config: config)

            {{#leaf}}let environment = try Environment.detect(from: config)
            let app = try Application(environment, configReader: config, services: makeServices(environment: environment)){{/leaf}}{{^leaf}}let app = try Application(configReader: config){{/leaf}}
            do {
                try await configure(app)
                try await app.run()
                try await app.shutdown()
            } catch {
                try? await app.shutdown()
                throw error
            }
        }
    }
}
