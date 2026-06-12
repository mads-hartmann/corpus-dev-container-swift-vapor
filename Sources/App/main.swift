import Vapor

struct HealthResponse: Content {
    let status: String
    let framework: String
}

var environment = try Environment.detect()
try LoggingSystem.bootstrap(from: &environment)

let app = Application(environment)
defer { app.shutdown() }

app.http.server.configuration.hostname = "0.0.0.0"
app.http.server.configuration.port = Environment.get("PORT").flatMap(Int.init) ?? 3000

app.get { _ in
    "Hello from Swift Vapor"
}

app.get("healthz") { _ in
    HealthResponse(status: "ok", framework: "vapor")
}

try app.run()
