#include <stdio.h>
#include <string.h>
#include <stdlib.h>

struct items {
    char item[20];
    float price;
    int qty;
};

struct orders {
    char customer[50];
    char date[50];
    int numofItems;
    struct items itm[50];
};


void generateBillHeader(char name[50], char date[30]) {
    printf("\n\n");
    printf("\t Lokpriya Restaurant\n");
    printf("---------------------------------------\n");
    printf("Date: %s\tInvoice To: %s\n", date, name);
    printf("---------------------------------------\n");
    printf("Items\t\tQty\t\tTotal\n");
    printf("---------------------------------------\n");
}


void generateBillBody(char item[30], int qty, float price) {
    printf("%s\t\t%d\t\t%.2f\n", item, qty, qty * price);
}

void generateBillFooter(float total) {
    printf("----------------------------------------\n");
    float dis = 0.05 * total; 
    float netTotal = total - dis;
    float cgst = 0.05 * netTotal; 
    float sgst = 0.05 * netTotal; 
    float grandTotal = netTotal + cgst + sgst;

    printf("Sub Total\t\t\t%.2f\n", total);
    printf("Discount @05%%\t\t\t%.2f\n", dis);
    printf("Net Total\t\t\t%.2f\n", netTotal);
    printf("CGST @6%%\t\t\t%.2f\n", cgst);
    printf("SGST @6%%\t\t\t%.2f\n", sgst);
    printf("----------------------------------------\n");
    printf("Grand Total\t\t\t%.2f\n", grandTotal);
    printf("----------------------------------------\n");
}

int main() {
    int opt, n;
    struct orders ord;
    struct orders order;
    char saveBill = 'y', contFlag = 'y';
    char name[50];
    FILE *fp;

    while (contFlag == 'y') {
        float total = 0;
        int invoiceFound = 0;

        printf("\n========Lokpriya RESTAURANT ========\n");
        printf("\nPlease select your preferred operation:\n");
        printf("1. Generate Invoice\n");
        printf("2. Show all Invoices\n");
        printf("3. Search Invoice\n");
        
        printf("\nEnter Your choice: ");
        scanf("%d", &opt);
        fgetc(stdin); 

        switch (opt) {
            case 1: 
                printf("\nPlease enter the name of the customer: ");
                fgets(ord.customer, 50, stdin);
                ord.customer[strlen(ord.customer) - 1] = 0; 
                strcpy(ord.date, __DATE__);

                printf("Please enter the number of items: ");
                scanf("%d", &n);
                ord.numofItems = n;

                for (int i = 0; i < n; i++) {
                    fgetc(stdin); 
                    printf("\nPlease enter the item %d: ", i + 1);
                    fgets(ord.itm[i].item, 20, stdin);
                    ord.itm[i].item[strlen(ord.itm[i].item) - 1] = 0; 

                    printf("Please enter the quantity: ");
                    scanf("%d", &ord.itm[i].qty);

                    printf("Please enter the unit price: ");
                    scanf("%f", &ord.itm[i].price);

                    total += ord.itm[i].qty * ord.itm[i].price;
                }

                generateBillHeader(ord.customer, ord.date);
                for (int i = 0; i < ord.numofItems; i++) {
                    generateBillBody(ord.itm[i].item, ord.itm[i].qty, ord.itm[i].price);
                }
                generateBillFooter(total);

                printf("\nDo you want to save the invoice? [y/n]: ");
                scanf(" %c", &saveBill);
                if (saveBill == 'y') {
                    fp = fopen("RestaurantBill.txt", "a+");
                    if (fp == NULL) {
                        printf("Error opening file!\n");
                        break;
                    }
                    fwrite(&ord, sizeof(struct orders), 1, fp);
                    fclose(fp);
                    printf("\nSuccessfully saved.\n");
                }
                break;

            case 2: // Show all Invoices
                fp = fopen("RestaurantBill.txt", "r");
                if (fp == NULL) {
                    printf("No invoices found.\n");
                    break;
                }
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
                break;

            case 3: 
                printf("\nEnter the name of the customer: ");
                fgets(name, 50, stdin);
                name[strlen(name) - 1] = 0; 

                fp = fopen("RestaurantBill.txt", "r");
                if (fp == NULL) {
                    printf("No invoices found.\n");
                    break;
                }
                while (fread(&order, sizeof(struct orders), 1, fp)) {
                    if (strcmp(order.customer, name) == 0) {
                        float tot = 0;
                        generateBillHeader(order.customer, order.date);
                        for (int i = 0; i < order.numofItems; i++) {
                            generateBillBody(order.itm[i].item, order.itm[i].qty, order.itm[i].price);
                            tot += order.itm[i].qty * order.itm[i].price;
                        }
                        generateBillFooter(tot);
                        invoiceFound = 1;
                    }
                }
                if (!invoiceFound) {
                    printf("Sorry, the invoice for %s does not exist.\n", name);
                }
                fclose(fp);
                break;

            default:
                printf("Sorry, invalid option.\n");
                break;
        }

        printf("\nDo you want to perform another operation? [y/n]: ");
        scanf(" %c", &contFlag);
    }

    printf("\n\n\t Bye Bye!\n\n");
    return 0;
}