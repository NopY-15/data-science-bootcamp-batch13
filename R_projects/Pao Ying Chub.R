# translate decision
trans_to_num <- function(choose){
  if (toupper(choose) == "R") {return(1)}
  else if (toupper(choose) == "S") {return(2)}
  else if (toupper(choose) == "P") {return(3)}
  else {return(0)}
}
# game regulation
regulation <- function(player, comp, result){
  point_table <- matrix(c("D","L","W","W","D","L","L","W","D"), ncol=3)
  choice_player <- trans_to_num(player)
  choice_comp <- trans_to_num(comp)
  if (point_table[choice_player,choice_comp] == "W") {
    print("You win!")
    result[1] <- result[1] + 1
  } else if (point_table[choice_player,choice_comp] == "D") {
    print("Draw!")
    result[2] <- result[2] + 1
  } else if (point_table[choice_player,choice_comp] == "L") {
    print("You loss!")
    result[3] <- result[3] + 1
  }
  return(result)
}
# summary display
summary_display <- function(result){
  print("### Game Summary ###")
  print(paste("You have played for", sum(result), "times"))
  for (r in 1:3){
    print(paste(names(result[r]), result[r], "times"))
  }
}
# main
game <- function() {
  print("### Welcome to Pao Ying Chub Game! ###")
  result_table <- rep(0,3)
  names(result_table) <- c("Win", "Draw", "Loss")
  while (TRUE) {
    player <- readline("Your choice -> (R)ock, (S)cissors, or (P)aper: ")
    if (tolower(player) == "end") {break}
    else if (trans_to_num(player)==0) {
      print("Invalid choice, Try again!")
    }
    else {
    comp <- sample(c("R","S","P"), size=1)
    result_table <- regulation(player, comp, result_table)
    }
  }
  summary_display(result_table)
}
# start the game
game()
