#' FizzBuzz Function
#'
#' Creates a FizzBuzz vector from 1 to n.
#' Numbers divisible by 3 and 5 return "Fizz-Buzz".
#' Numbers divisible by 3 return "Fizz".
#' Numbers divisible by 5 return "Buzz".
#' All other numbers return their original number.
#'
#' @param n A positive integer indicating the length of the output.
#'
#' @return A vector containing the FizzBuzz results from 1 to n.
#'
#' @examples
#' FizzBuzz(50)
#'
FizzBuzz <- function(n)
{
  if (length(n) != 1 || !is.numeric(n) || is.na(n) || is.infinite(n)) {
    stop("n must be a single positive integer.")
  }

  if (n < 0) {
    stop("n cannot be negative.")
  }

  if (n == 0) {
    stop("n cannot be zero.")
  }

  if (n != as.integer(n)) {
    stop("n must be an integer.")
  }

  output <- 1:n

  for(i in output)
  {
    if(i %% 3 == 0 & i %% 5 == 0) output[i] <- 'Fizz-Buzz'
    if(i %% 3 == 0 & i %% 5 != 0) output[i] <- 'Fizz'
    if(i %% 3 != 0 & i %% 5 == 0) output[i] <- 'Buzz'
    if(i %% 3 != 0 & i %% 5 != 0) output[i] <- i
  }

  return(output)
}
