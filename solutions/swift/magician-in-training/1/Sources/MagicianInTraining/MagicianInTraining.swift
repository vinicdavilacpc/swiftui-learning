func getCard(at index: Int, from stack: [Int]) -> Int {
    return stack[index]
}

func setCard(at index: Int, in stack: [Int], to newCard: Int) -> [Int] {
    guard stack.indices.contains(index) else {
        return stack
    }
    
    var modifiedStack: [Int] = stack
    modifiedStack[index] = newCard
    return modifiedStack
}

func insert(_ newCard: Int, atTopOf stack: [Int]) -> [Int] {
    var modifiedStack: [Int] = stack
    modifiedStack.append(newCard)
    return modifiedStack
}

func removeCard(at index: Int, from stack: [Int]) -> [Int] {
    guard stack.indices.contains(index) else {
        return stack
    }

    var modifiedStack: [Int] = stack
    modifiedStack.remove(at: index)
    return modifiedStack
}

func insert(_ newCard: Int, at index: Int, from stack: [Int]) -> [Int] {
    guard (0...stack.count).contains(index) else {
        return stack
    }

    var modifiedStack: [Int] = stack
    modifiedStack.insert(newCard, at: index)
    return modifiedStack
}

func checkSizeOfStack(_ stack: [Int], _ size: Int) -> Bool {
    return stack.count == size
}