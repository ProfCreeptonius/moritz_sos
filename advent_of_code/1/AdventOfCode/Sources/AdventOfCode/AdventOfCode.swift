// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

@main
struct AdventOfCode {

    static func cStrToString(_ cString: [CChar]) -> String {
        return String(cString: cString)
    }

    static func read(file: String) -> String {
        let fd = open(file, O_RDONLY)
        defer { close(fd) }
        var filestats = stat()
        fstat(fd, &filestats)
        var chars = [CChar](repeating: 0, count: filestats.st_size + 1)
        Foundation.read(fd, &chars, filestats.st_size)
        return cStrToString(chars)
    }

    static func main() {
        let file_path = "numbers.txt"
        let numbers = read(file: file_path)
            .split(separator: "\n")
            .map({ line in
                Int(line)
            })
        let count = numbers.count
        var frequencies = [(Int, Int)](repeating: (0, 0), count: count)
        for i in 0..<count {
            frequencies[i].0 = i
        }
        for number in numbers {
            frequencies[number!].1 += 1
        }
        let descending = frequencies.sorted(by: { first, second in
            first.1 > second.1
        })
        let ascending = frequencies.sorted(by: { first, second in
            first.1 < second.1
        })
        print(descending[0].0 * descending[1].0 * descending[2].0)
        let firstNonzero = ascending.firstIndex(where: { freq in
            freq.1 > 0
        })
        print(
            ascending[firstNonzero!].0 * ascending[firstNonzero! + 1].0
                * ascending[firstNonzero! + 2].0)

    }
}
