import Foundation

let morse: [[Int]] = [
    [1,1],[3,1],[2,2],[2,1],[1,0],[3,1],[1,2],[4,0],[2,0],[1,3],
    [2,1],[3,1],[0,2],[1,1],[0,3],[3,1],[1,3],[2,1],[3,0],[0,1],
    [2,1],[3,1],[1,2],[2,2],[1,3],[2,2]
]

if let line = readLine() {
    let words = line.split(separator: " ")
    var unique = Set<String>()
    
    for word in words {
        var dots = 0, dashes = 0
        for ch in word {
            let idx = Int(ch.asciiValue! - 97)
            dots += morse[idx][0]
            dashes += morse[idx][1]
        }
        unique.insert("\(dots):\(dashes)")
    }
    print(unique.count)
}
