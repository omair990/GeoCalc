import Foundation
import SwiftUI

protocol HistoryStoreProtocol {
    var records: [CalculationRecord] { get }
    func add(_ record: CalculationRecord)
    func delete(at offsets: IndexSet)
    func deleteRecord(_ record: CalculationRecord)
    func togglePin(_ record: CalculationRecord)
    func clearAll()
}

@Observable
final class HistoryStore: HistoryStoreProtocol {
    private(set) var records: [CalculationRecord] = []
    private let storageKey = "calcflow_history"

    init() {
        load()
    }

    func add(_ record: CalculationRecord) {
        records.insert(record, at: 0)
        save()
    }

    func delete(at offsets: IndexSet) {
        records.remove(atOffsets: offsets)
        save()
    }

    func deleteRecord(_ record: CalculationRecord) {
        records.removeAll { $0.id == record.id }
        save()
    }

    func togglePin(_ record: CalculationRecord) {
        if let index = records.firstIndex(where: { $0.id == record.id }) {
            records[index].isPinned.toggle()
            save()
        }
    }

    func clearAll() {
        records.removeAll()
        save()
    }

    // MARK: - Persistence

    private func save() {
        if let data = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([CalculationRecord].self, from: data) else {
            return
        }
        records = decoded
    }
}
