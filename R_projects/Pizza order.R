menu <- c("Pizza", "Hamburger", "Fries", "Coke", "Water")
price <- c(150, 60, 25, 20, 10)
# order dish
transaction <- function(id, order){
  if (id %in% seq(1:5)){
    quantity <- as.numeric(readline("How many?: "))
    order[id] <- order[id] + quantity
  } else {
    print("The dish is not in our menu, please order again!") 
  }
  return(order)
}
# summary part
payment <- function(total, payment_method){
  if (toupper(payment_method) == "C"){
    remain <- total
    while (remain > 0) {
      cash_receive <- as.numeric(readline("Cash receive: "))
      remain <- remain - cash_receive
      if (remain < 0) {
        print(paste("This is the change", -1*remain, "THB"))
      } else if (remain > 0) {
        print(paste("You need to pay more", remain, "THB"))
      } 
    }
    print("Thank you very much!")
  } else if (toupper(payment_method) == "O") {
    print(paste("We receive", total, "THB from customer"))
    print("Thank you very much!")
  }
}
order_system <- function(){
# set up
order <- rep(0,5)
# introduce
print("### Welcome to Pizzeria Fast Food Shop ###")
print("The menu is the following:")
for (i in 1:5){
  print(paste(i, menu[i], price[i], "THB"))
}
# add order
while(TRUE){
  item <- readline("What do you want?: ")
  if (tolower(item)=="all") {break}
  else {
  item <- as.numeric(item)
  order <- transaction(item, order)
    }
}
# summary
print("Let me summarize your order")
for (i in 1:5){
  print(paste(menu[i], order[i]))
}
total <- sum(order*price)
print(paste("Total", total, "THB"))
while (TRUE){
  payment_method <- readline("Do you want to pay by (C)ash or (O)ther?: ")
  if (tolower(payment_method) %in% c("c","o")) {
    payment(total, payment_method) 
    break
  }
}
}
# start order
order_system()