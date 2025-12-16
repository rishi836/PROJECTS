#include<stdio.h>
#include<string.h>
#include<stdlib.h>
struct items{
	char item[20];
	float price;
	int qty;
};

struct orders{
	char customer[50];
	char date[50];
	int numofItems;
	struct items itm[50];
};


void generateBillHeader(char name[50],char date[30])
{
 printf("\n\n");
 printf("\t Taste & Tradition Restaurant\n");
 printf("---------------------------------------");
 printf("\nDate:%s",date);
 printf("\tInvoice To:%s",name);
 printf("\n");
 printf("---------------------------------------");
 printf("\nItems\t\t");
 printf("Qty\t");
 printf("\tTotal\t\t");
 printf("\n\n");
}
void generateBillBody(char item[30],int qty,float price)
{
 printf("%s\t\t",item);
 printf("%d\t\t",qty);
 printf("%.2f\t\t",qty*price);
 printf("\n"); 
}
void generateBillFooter(float total)
{
 printf("\n");
 float dis=0.035*total;
 float netTotal=total-dis;
 float cgst=0.009*netTotal,grandTotal=netTotal+2*cgst;
 printf("----------------------------------------\n");
 printf("Sub Total\t\t\t%.2f",total);
 printf("\nDiscount @05%s\t\t\t%.2f","%",dis);
 printf("\nNet Total\t\t\t%.2f",netTotal);
 printf("\nCGST @9%s\t\t\t%.2f","%",cgst);
 printf("\nSGST @9%s\t\t\t%.2f","%",cgst);
 printf("\n----------------------------------------");
 printf("\n Grand Total\t\t\t%.2f",grandTotal);
printf("\n----------------------------------------"); 

}
void showAllInvoices() {
    FILE *fp = fopen("RestaurantBill.txt", "r");
    if (fp == NULL) {
        printf("\nError opening file!");
        return;
    }

    struct orders order;
    printf("\n*** Your Previous Invoices ***\n");
    while (fread(&order, sizeof(struct orders), 1, fp)) {
        float tot = 0;
        generateBillHeader(order.customer, order.date);
        for (int i = 0; i < order.numofItems; i++) {
            generateBillBody(order.itm[i].item, order.itm[i].qty, order.itm[i].price);
            tot += order.itm[i].qty * order.itm[i].price;
        }
        generateBillFooter(tot);
    }
    fclose(fp);
}
int main()
{

  float total;	
 int opt,n;
struct orders ord; 
struct orders order;
char saveBill='y',contFlag='y';
char name[50];
FILE *fp;
 
 while(contFlag == 'y')
 {
	 float total =0;
	 int invoiceFound =0;
 printf("========Taste & Tradition RESTAURANT========");
 printf("\n\n Please select your prefered opreation");
 printf("\n\n1.Generate Invoice");
 printf("\n2.Show all Invoice");
 printf("\n3.Search Invoice");
 
 
 printf("\n\nEnter Your choice:\t");
 scanf("%d",&opt);
 fgetc(stdin); 
 switch(opt)
 {
	

  case 1:
 printf("\n Please enter the name of the customer:\t"); 
 fgets(ord.customer,50,stdin);
 ord.customer[strlen(ord.customer)-1]=0;
 strcpy(ord.date,__DATE__);
 printf("\n Please enter the number of items:\t");
 scanf("%d",&n);
 ord.numofItems=n;
 for(int i=0;i<n;i++)
 {
  fgetc(stdin);
  printf("\n\n");
printf(" Please enter the item %d:\t",i+1);
 fgets(ord.itm[i].item,20,stdin);
 ord.itm[i].item[strlen(ord.itm[i].item)-1]=0;
 printf("Please enter the quantity:\t");
 scanf("%d",&ord.itm[i].qty);
 printf("Please enter the unit price\t");
 scanf("%f",&ord.itm[i].price);
  total +=ord.itm[i].qty * ord.itm[i].price;
 }
 generateBillHeader(ord.customer,ord.date);
 for(int i=0;i<ord.numofItems;i++)
 {
  generateBillBody(ord.itm[i].item,ord.itm[i].qty,ord.itm[i].price);
    
 }
 generateBillFooter(total);
 
 printf("\n Do you want to save invoice[y/n]:\t");
 scanf("%s",&saveBill);
 if(saveBill == 'y')
 {
	 fp=fopen("RestaurantBill.txt","a+");
	 fwrite(&ord,sizeof (struct  orders),1,fp);
	 if(fwrite != 0)
	 {	 
	 printf("\n Successfuiiy saved");
	 }
	 else
	 {
		 printf("\n Error saving");
	 }
	 fclose(fp);
 }
 break;
 
 case 2:
 
	 showAllInvoices();
	 break;

 
 fp=fopen("RestaurantBill.txt","r");
 printf("\n***Your Previous Invoice");
 while(fread (& order,sizeof(struct orders),1,fp))
 {
	 float tot=0;
	 generateBillHeader(order.customer,order.date);
	 for(int i=1;i<order.numofItems;i++)
	 {
		 generateBillBody(order.itm[i].item,order.itm[i].qty,order.itm[i].price);
		 tot +=order.itm[i].qty * order.itm[i].price;
	 } 
	 generateBillFooter(tot);
		 
 }
 fclose(fp);
 break;
 
 case 3:
 printf("\n Enter name of the customer:\t ");
 fgets(name,50,stdin);
 name[strlen(name)-1]=0;

 fp=fopen("RestaurantBill.txt","r");
 printf("\t***** Invoice of %s*\n",name);
 while(fread (&order,sizeof(struct orders),1,fp))
 {
	 float tot=0;
	 if(!strcmp (order.customer,name))
	 {
		generateBillHeader(order.customer,order.date);
	 for(int i=1;i<order.numofItems;i++)
	 {
		 generateBillBody(order.itm[i].item,order.itm[i].qty,order.itm[i].price);
		 tot +=order.itm[i].qty * order.itm[i].price;
	 } 
	  generateBillFooter(tot);
	  invoiceFound =1;
	  
	 }
 }
 if(!invoiceFound)
 {
	 printf("Sorry the invoice for %s Doesnot exists",name);
 }
fclose(fp);
break; 

default:
printf("Sorry invalid option");
break;
 
 }
 printf("\n Do you want to perfrom another opertion?[y/n]:\t");
 scanf("%s",&contFlag);
 }
 printf("\n\n\t Bye Bye :\n");
 printf("\n\n");
 
 return 0;
 

}