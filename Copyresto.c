#include <stdio.h>
#include <string.h>
#include <stdlib.h>

struct Item {
    char name[30];
    float price;
    int quantity;
};

struct Order {
    char customer[50];
    char date[30];
    int numOfItems;
    struct Item items[50];
};

// Function to generate bill header
void generateBillHeader(const char* name, const char* date) {
    printf("\n\n");
    printf("\t    Restaurant Billing System");
    printf("\n\t   ---------------------------");
    printf("\nDate: %s", date);
    printf("\nInvoice To: %s", name);
    printf("\n");
    printf("-----------------------------------------------\n");
    printf("Items\t\t");
    printf("Qty\t\t");
    printf("Total\t\t");
    printf("\n-----------------------------------------------");
    printf("\n\n");
}

// Function to generate bill body
void generateBillBody(const char* item, int qty, float price) {
    printf("%s\t\t", item);
    printf("%d\t\t", qty);
    printf("%.2f\t\t", qty * price);
    printf("\n");
}

// Function to generate bill footer
void generateBillFooter(float total) {
    float discount = 0.1 * total;
    float netTotal = total - discount;
    float cgst = 0.09 * netTotal;
    float sgst = 0.09 * netTotal;
    float grandTotal = netTotal + cgst + sgst;
    printf("\n-----------------------------------------------");
    printf("\nSub Total\t\t\t%.2f", total);
    printf("\nDiscount @10%s\t\t\t%.2f", "%", discount);
    printf("\n\t\t\t\t-------");
    printf("\nNet Total\t\t\t%.2f", netTotal);
    printf("\nCGST @9%s\t\t\t%.2f", "%", cgst);
    printf("\nSGST @9%s\t\t\t%.2f", "%", sgst);
    printf("\n-----------------------------------------------");
    printf("\nGrand Total\t\t\t%.2f", grandTotal);
    printf("\n-----------------------------------------------\n");
}

int main() {
    int opt, n;
    struct Order ord;
    struct Order order;
    char saveBill = 'y', contFlag = 'y';
    FILE *fp;

    while (contFlag == 'y') {
        float total = 0;
        int invoiceFound = 0;

        printf("\n\t============Restaurant Billing System============");
        printf("\n\nPlease select your preferred operation:\t");
        printf("\n1. Generate Invoice");
        printf("\n2. Show all Invoices");
        printf("\n3. Search Invoice");
        printf("\n4. Exit");

        printf("\n\nYour choice:\t");
        scanf("%d", &opt);
        fgetc(stdin); // To consume the newline character

        switch (opt) {
            case 1:
                printf("\nPlease enter the name of the customer:\t");
                fgets(ord.customer, sizeof(ord.customer), stdin);
                ord.customer[strcspn(ord.customer, "\n")] = 0; // Remove newline character

                printf("Please enter the date (DD/MM/YYYY):\t");
                fgets(ord.date, sizeof(ord.date), stdin);
                ord.date[strcspn(ord.date, "\n")] = 0; // Remove newline character

                printf("Enter the number of items:\t");
                scanf("%d", &n);
                fgetc(stdin); // To consume the newline character
                ord.numOfItems = n;

                for (int i = 0; i < n; i++) {
                    printf("\n\n");
                    printf("Please enter the item %d:\t", i + 1);
                    fgets(ord.items[i].name, sizeof(ord.items[i].name), stdin);
                    ord.items[i].name[strcspn(ord.items[i].name, "\n")] = 0; // Remove newline character

                    printf("Please enter the quantity:\t");
                    scanf("%d", &ord.items[i].quantity);

                    printf("Please enter the unit price:\t");
                    scanf("%f", &ord.items[i].price);
                    fgetc(stdin); // To consume the newline character

                    total += ord.items[i].quantity * ord.items[i].price;
                }

                generateBillHeader(ord.customer, ord.date);
                for (int i = 0; i < ord.numOfItems; i++) {
                    generateBillBody(ord.items[i].name, ord.items[i].quantity, ord.items[i].price);
                }
                generateBillFooter(total);

                printf("\nDo you want to save the invoice [y/n]:\t");
                scanf("%c", &saveBill);
                fgetc(stdin); // To consume the newline character

                if (saveBill == 'y') {
                    fp = fopen("RestaurantBill.dat", "a+");
                    if (fp != NULL) {
                        fwrite(&ord, sizeof(struct Order), 1, fp);
                        fclose(fp);
                        printf("\nSuccessfully saved\n");
                    } else {
                        printf("\nError saving bill. Please try again.\n");
                    }
                }
                break;

            case 2:
                fp = fopen("RestaurantBill.dat", "r");
                if (fp == NULL) {
                    printf("\nError opening file. Please try again.\n");
                    break;
                }
                printf("\n  *****Your Previous Invoices*****\n");
                while (fread(&order, sizeof(struct Order), 1, fp)) {
                    float tot = 0;
                    generateBillHeader(order.customer, order.date);
                    for (int i = 0; i < order.numOfItems; i++) {
                        generateBillBody(order.items[i].name, order.items[i].quantity, order.items[i].price);
                        tot += order.items[i].quantity * order.items[i].price;
                    }
                    generateBillFooter(tot);
                }
                fclose(fp);
                break;

            case 3:
                printf("\nEnter the name of the customer:\t");
                char name[50];
                fgets(name, sizeof(name), stdin);
                name[strcspn(name, "\n")] = 0; 

                fp = fopen("RestaurantBill.dat", "r");
                if (fp == NULL) {
                    printf("\nError opening file. Please try again.\n");
                    break;
                }
                while (fread(&order, sizeof(struct Order), 1, fp)) {
                    float tot = 0;
                    if (strcmp(order.customer, name) == 0) {
                        generateBillHeader(order.customer, order.date);
                        for (int i = 0; i < order.numOfItems; i++) {
                            generateBillBody(order.items[i].name, order.items[i].quantity, order.items[i].price);
                            tot += order.items[i].quantity * order.items[i].price;
                        }
                        generateBillFooter(tot);
                        invoiceFound = 1;
                    }
                }
                if (!invoiceFound) {
                    printf("\nSorry, the invoice for %s does not exist\n", name);
                }
                fclose(fp);
                break;

            case 4:
                printf("\nThank you for using the Restaurant Billing System. Goodbye!\n");
                exit(0);

            default:
                printf("\nInvalid option. Please select a valid operation.\n");
                break;
        }

        printf("\nDo you want to perform another operation? [y/n]:\t");
        scanf("%c", &contFlag);
        fgetc(stdin); 
    }

    return 0;
}
