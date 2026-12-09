func totalBirdCount(_ birdsPerDay: [Int]) -> Int {
  var count: Int = 0

  for numberOfBirds in birdsPerDay {
    count += numberOfBirds
  }

  return count
}

func birdsInWeek(_ birdsPerDay: [Int], weekNumber: Int) -> Int {
  guard ((weekNumber - 1) * 7 < birdsPerDay.count && weekNumber > 0) else {
    return 0
  }  

  var count: Int = 0
  let startIndex: Int = (weekNumber - 1) * 7
  let endIndex: Int = startIndex + 6
  let week: [Int] = Array(birdsPerDay[startIndex...endIndex])

  for numberOfBirds in week {
    count += numberOfBirds
  }

  return count
}

func fixBirdCountLog(_ birdsPerDay: [Int]) -> [Int] {
  var birdsPerDayFixed = birdsPerDay  

  for index in stride(from: 0, to: birdsPerDay.count - 1, by: 2) {
    birdsPerDayFixed[index] += 1
  }

  return birdsPerDayFixed  
}