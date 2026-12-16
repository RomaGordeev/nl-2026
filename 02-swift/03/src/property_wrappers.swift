// Property wrappers: инкапсуляция логики свойства
// Команда: swift -swift-version 6 src/property_wrappers.swift

@propertyWrapper
struct Clamped {
    let range: ClosedRange<Int>
    var wrappedValue: Int {
        didSet {
            wrappedValue = min(max(wrappedValue, range.lowerBound), range.upperBound)
        }
    }
    init(wrappedValue: Int, _ range: ClosedRange<Int>) {
        self.range = range
        self.wrappedValue = min(max(wrappedValue, range.lowerBound), range.upperBound)
    }
}

struct Settings {
    @Clamped(0...100) var volume: Int
    init(volume: Int) {
        self._volume = Clamped(wrappedValue: volume, 0...100)
    }
}

var settings = Settings(volume: 150)
print("громкость: \(settings.volume)")   // 100
settings.volume = -10
print("после изменения: \(settings.volume)")  // 0
