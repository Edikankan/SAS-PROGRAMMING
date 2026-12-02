/* cap input rows for the captured run */
options obs=100;
/* sample stand-ins for the Orion training tables the script reads */
libname orion ".";
data orion.employee_payroll;
  input Employee_ID Employee_Gender $ Marital_Status $ Salary Birth_Date :date9. Employee_Hire_Date :date9. Employee_Term_Date :date9.;
  format Birth_Date Employee_Hire_Date Employee_Term_Date date9.;
  datalines;
120101 M S 163040 18AUG1980 01JUN2003 .
120102 M O 108255 11AUG1973 01JUN1981 .
120103 M M 87975 22JAN1953 01JAN1974 .
120104 F M 46230 11MAY1958 01MAY1981 .
120105 F S 27110 21DEC1944 01JUL1978 31DEC2006
120106 M S 26960 28OCT1944 01JUL1979 31MAR2005
120107 M S 30475 04JUN1964 01FEB1991 .
120108 M S 27660 03JAN1964 01MAR1986 30JUN2005
120109 F S 26495 24JAN1964 01JUN1989 .
120110 M M 28615 17JAN1964 01JUL1993 .
;
run;
data orion.product_dim;
  length Supplier_Name $30 Product_Group $20 Product_Name $40 Product_Category $15 Supplier_Country $2;
  input Supplier_Name & $ Product_Group & $ Product_Name & $ Product_Category & $ Supplier_Country $;
  datalines;
3Top Sports  Outdoor Things  Pro Fit Gel Gloves  Clothes  AU
Greenline Sports Ltd  Shoes  Lucky Tech Shoes  Clothes  AU
Hamant Pro Sportswear  Eclipse Clothing  Fleece Pants  Clothes  AU
Hamant Pro Sportswear  Eclipse Clothing  Anorak Jacket  Clothes  AU
Sportino Inc  Golf  Ace Golf Balls  Sports  US
Mayday Corp  Swim  Dive Fins  Sports  US
;
run;
data orion.customer;
  length Customer_LastName $20 Customer_FirstName $15 Gender $1 Country $2;
  input Customer_ID Customer_LastName $ Customer_FirstName $ Gender $ Country $ Birth_Date :date9.;
  format Birth_Date date9.;
  datalines;
4 Kaiser Ulrich M DE 10JAN1960
5 Eisenmann Ulrich F US 12FEB1945
9 Cantrell Lena F US 20JUL1950
10 Fonseca Cleo M US 03MAR1936
11 Klein Wolf F DE 14JUN1980
12 Ohm Hanna F AU 05SEP1975
13 Blake Colin M US 01JAN1999
14 Ng Daniel M AU 30NOV1981
15 Tse Wei F AU 22APR1970
;
run;
data orion.employee_addresses;
  length Employee_Name $30 City $20;
  input Employee_ID Employee_Name & $ City & $;
  datalines;
120101 Abbott, Ray  Philadelphia
120102 Aisbitt, Sandy  Philadelphia
120103 Baker, Gabriele  Philadelphia
120104 Bahlman, Alvin  Miami-Dade
120105 Barbis, Viney  Miami-Dade
120106 Billington, Kareen  San Diego
;
run;
