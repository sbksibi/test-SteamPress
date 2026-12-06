import UIKit
import SQLite3

class AppDelegate: UIResponder, UIApplicationDelegate {
    var database: OpaquePointer?

    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey: Any] = [:]) -> Bool {
        guard let items = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems else { return false }
        let title = items.first(where: { $0.name == "title" })?.value ?? ""
        let statement = "UPDATE notes SET pinned = 1 WHERE title = '\(title)'"
        return sqlite3_exec(database, statement, nil, nil, nil) == SQLITE_OK
    }
}
