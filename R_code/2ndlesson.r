x = 3 # Assigning the value 3 to the variable x
print(x) # Printing the value of x 3

# Use the following operators to perform basic arithmetic operations in R
2 + 7
9 / 3
7 * 2
15 - 7

3 * (7 + 2) # This will calculate 7 + 2 first, then multiply the result by 3

floor(5.9) # This will round down the number 5.9 to the nearest whole number, which is 5

ceiling(5.1) # This will round up the number 5.1 to the nearest whole number, which is 6

round(5.6) # This will round the number 5.6 to the nearest whole number, which is 6
round(5.4) # This will round the number 5.4 to the nearest whole number, which is 5

# Use Ctrl + L to clean your console in RStudio
2e3 # This is scientific notation and represents the number 2000 (2 * 10^3)
2e-3 # This is scientific notation and represents the number 0.002 (2 * 10^-3)

# Default digits in R are 7, but you can change this using the options() function up to a maximum of 22 digits
options(digits = 20) # This will set the number of digits to display to 20
2345 * 999999999999999999999999999999999999999999999999999999999999999999999

# Variable definitions in R can be done using the assignment operator <- or =. For example:
y <- 13 # Assigning the value 13 to the variable y using the <- operator
print(y) # Printing the value of y 13
z = 5 # Assigning the value 5 to the variable z using the = operator
print(z) # Printing the value of z 5
25 -> w # Assigning the value 25 to the variable w using the -> operator
print(w) # Printing the value of w 25

# Number array with : that creates a sequence of numbers from 1 to 100
x = 1:100 # This will create a sequence of numbers from 1 to 100
print(x) # Printing the sequence of numbers from 1 to 100
x[47] # This will print the 47th element of the sequence, which is 47. And you can change.

# Vectors in R are created using the c() function, which stands for "combine" or "concatenate". For example:
my_vector = c(1, 2, 3, 4, 5)
print(my_vector) # Printing the vector [1] 1 2 3 4 5
my_vector[3] # This will print the 3rd element of the vector, which is 3
my_vector[c(1, 3, 5)] # This will print the 1st, 3rd, and 5th elements of the vector, which are 1, 3, and 5

# Data Types in R (detect data type using class() function)
# Numeric: This data type represents numbers, including integers and floating-point numbers. For example:
num_var = 42 # This is a numeric variable
print(num_var) # Printing the numeric variable 42
class(num_var) # This will print the class of the numeric variable "numeric"

# Integer: This data type represents whole numbers. In R, you can create an integer by appending an "L" to a number. For example:
int_var = 42L # This is an integer variable
print(int_var) # Printing the integer variable 42
class(int_var) # This will print the class of the integer variable "integer"

# Character: This data type represents text or strings. You can create a character variable by enclosing text in quotes. For example:
char_var = "Hello, R!" # This is a character variable. You can use '' or " to define a character variable.
print(char_var) # Printing the character variable "Hello, R!"
class(char_var) # This will print the class of the character variable "character"

# Logical: This data type represents boolean values, which can be either TRUE or FALSE. 
# True is equals to 1, False is equals to 0. For example:
log_var = TRUE # This is a logical variable. You can use T and F to define a logical variable, but it is recommended to use TRUE and FALSE for clarity.
print(log_var) # Printing the logical variable TRUE
class(log_var) # This will print the class of the logical variable "logical"

# Complex: This data type represents complex numbers, which have a real and an imaginary part. You can create a complex variable using the complex() function. For example:
comp_var = complex(real = 2, imaginary = 3) # This is a complex variable with a real part of 2 and an imaginary part of 3
print(comp_var) # Printing the complex variable 2+3i
class(comp_var) # This will print the class of the complex variable "complex"

# There is a dominant data type in R, which means that if you combine different data types in a vector, R will automatically convert them to the most flexible data type. 
# The order of dominance is: character > complex > numeric > integer > logical. For example:
x <- c(1, 2, 3, 4, "5") # This is a character vector because it contains a string element
print(x) # Printing the character vector [1] "1" "2" "3" "4" "5"
class(x[5]) # This will print the class of the 5th element of the vector, which is "character"
class(x[1]) # This will print the class of the 1st element of the vector, which is "character"

z <- c(1, 2, 3, 4, TRUE, F) # This is a numeric vector because it contains a logical element
print(z) # Printing the numeric vector [1] 1 2 3 4 1 0  
class(z[5]) # This will print the class of the 5th element of the vector, which is "numeric"
class(z[1]) # This will print the class of the 1st element of the vector, which is "numeric"

# rm() function is used to remove objects from the workspace. For example:
rm(x) # This will remove the variable x from the workspace 
print(x) # This will give an error because x has been removed from the workspace
rm(x,y) # This will remove the variables x and y from the workspace
print(y) # This will give an error because y has been removed from the workspace
rm(list = ls()) # This will remove all objects from the workspace
print(z) # This will give an error because all objects have been removed from the workspace
print(comp_var) # This will give an error because all objects have been removed from the workspace
print(int_var) # This will give an error because all objects have been removed from the workspace
print(num_var) # This will give an error because all objects have been removed from the workspace
print(log_var) # This will give an error because all objects have been removed from the workspace
print(char_var) # This will give an error because all objects have been removed from the workspace
print(w) # This will give an error because all objects have been removed from the workspace"

# seq() function is used to create a sequence of numbers in R. For example:
seq(1, 10) # This will create a sequence of numbers from 1 to 10 (default step size is 1)
seq(from = 1, to = 10, by = 2) # This will create a sequence of numbers from 1 to 10 with a step size of 2 
seq(1, 10, length.out = 5) # This will create a sequence of 5 numbers

# rep() function is used to create a vector by repeating elements in R. For example:
rep(1, 5) # This will create a vector with the number 1 repeated 5 times
rep(c(1, 2, 3), times = 3) # This will create a vector with the numbers 1, 2, and 3 repeated 3 times
rep(c(1, 2, 3), each = 3) # This will create a vector with the numbers 1, 2, and 3 repeated 3 times each
m <- c(1, 2, 3)
rep(m, times = 3) # This will create a vector with the numbers 1, 2, and 3 repeated 3 times
rep(m, each = 3) # This will create a vector with the numbers 1, 2, and 3 repeated 3 times each 
rep(m, times = 3, each = 2) # This will create a vector with the numbers 1, 2, and 3 repeated 3 times each, and each number will be repeated 2 times
rep(m, times = c(2, 4, 7))) # This will create a vector with the numbers 1, 2, and 3 repeated 3 times each, and each number will be repeated 2, 4, and 7 times respectively