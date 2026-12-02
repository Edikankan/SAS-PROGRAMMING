/* cap input rows for the captured run */
options obs=100;
/* sample stand-ins for the Orion training tables the script reads */
libname orion ".";
data orion.order_fact;
  input Customer_ID Employee_ID Order_Date :date9. Total_Retail_Price;
  format Order_Date date9.;
  datalines;
5 99999999 15JAN2007 100.5
9 120454 02FEB2007 250
10 120454 11MAR2006 80
12 120457 20JUN2007 310
12 120457 21JUL2007 40
14 120460 05MAY2005 99
;
run;
data orion.customer;
  length Customer_Name $30;
  input Customer_ID Customer_Name & $;
  datalines;
4 Ulrich Kaiser
5 Ulrich Eisenmann
9 Lena Cantrell
10 Cleo Fonseca
12 Hanna Ohm
14 Daniel Ng
;
run;
data orion.employee_organization;
  input Employee_ID;
  datalines;
120101
120102
120103
120104
120105
;
run;
data orion.employee_donations;
  input Employee_ID;
  datalines;
120101
120103
;
run;
data orion.employee_addresses;
  length Employee_Name $30;
  input Employee_ID Employee_Name & $;
  datalines;
120454 Dixon, Denise
120457 Hotstone, Dennis
120460 Kaiser, Marcel
120461 Lyon, Jill
;
run;
data orion.sales;
  length Job_Title $30 Gender $1;
  input Employee_ID Job_Title & $ Gender $ Salary;
  datalines;
120454 Sales Rep. I  F 26000
120457 Sales Rep. II  M 29000
120460 Sales Rep. III  M 31000
120461 Sales Rep. I  F 27000
120462 Sales Manager  F 52000
;
run;
data orion.qtr1_2007;
  input Order_ID Order_Type Total_Retail_Price;
  datalines;
1 1 100
2 2 200
;
run;
data orion.qtr2_2007;
  input Order_ID Order_Type Customer_ID;
  datalines;
3 1 9
4 3 12
;
run;
