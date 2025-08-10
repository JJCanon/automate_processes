# Project: Efficiency/Automatization of excel file peer seller

#Libraries
install.packages("readxl")
install.packages("writexl")
install.packages("dplyr")

#Import Libraries
library(readxl)
library(writexl)
library(dplyr)

# Root base
base_root  <- "C:/Users/jjgca/Documents/Data-Science/Introduccion a la ciencia de datos/Modulo 4/R"

# File name
file_name <- file.path(base_root,"4_Datos.xlsx")

# Read file
sales <- read_excel(file_name,sheet = "datos")

# filter sellers
sellers <- unique(sales$Vendedor)

# for each seller, filter by name, create excel file and export the data  
for (seller in sellers){
  
  # filter data by seller
  sales_filter <- sales %>% filter(Vendedor == seller)
  
  # create file name using name seller without spaces
  new_file_name <- paste0(gsub(" ","_",seller),".xlsx")
  
  # create the output path (folder + file name)
  output_path <- file.path("files",new_file_name)
  
  # Export the file in the respective path
  write_xlsx(sales_filter,path = output_path)
}