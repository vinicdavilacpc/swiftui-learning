// TODO: define the 'ranks' constant
let ranks = 1...8

// TODO: define the 'files' constant
let files = "A"..."H"

func isValidSquare(rank: Int, file: String) -> Bool {
  if (!ranks.contains(rank) || !files.contains(file)) {
    return false
  } else {
    return true
  }
}

func getRow(_ board : [String], rank: Int) -> [String] {
  guard ((1...8).contains(rank)) else {
    return board
  }

  let startIndex: Int = 8 * (rank - 1)
  let endIndex: Int = 8 * (rank - 1) + 7
  let row: [String] = Array(board[startIndex...endIndex])
  return row
}