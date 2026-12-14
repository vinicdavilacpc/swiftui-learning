func getName(_ item: (name: String, amount: Int)) -> String {
    return item.0
}

func createToy(name: String, amount: Int) -> (name: String, amount: Int) {
    let toy: (name: String, amount: Int) = (name, amount)
    return toy
}

func updateQuantity(_ items: [(name: String, amount: Int)], toy: String, amount: Int) -> [(name: String, amount: Int)] {
    var updatedItems = items

    for index in updatedItems.indices {
        if updatedItems[index].name == toy {
            updatedItems[index].amount = amount
        }
    }

    return updatedItems
}

func addCategory(_ items: [(name: String, amount: Int)], category: String) -> [(name: String, amount: Int, category: String)] {
    var updatedItems: [(name: String, amount: Int, category: String)] = []

    for index in items.indices {
        updatedItems.append((name: items[index].name, amount: items[index].amount, category: category))
    }

    return updatedItems
}