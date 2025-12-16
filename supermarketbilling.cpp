#include<iostream>
#include<fstream>
#include<string>
 using namespace std;
 class shopping
 {
private:

 int pcode;
 float price;
 float dis;
 string pname;
 
  
  public:
  void menu();
  void administrator();
  void buyer();
  void add();
  void edit();
  void rem();
  void list();
  void receipt();
 };
void shopping::menu() {
    m: 
        int choice;
        string email;
        string password;
        cout << "\t\t\t\t__________________________________\n";
        cout << "\t\t\t\t                                  \n";
        cout << "\t\t\t\t        SUPERMARKET MENU          \n";
        cout << "\t\t\t\t                                  \n";
        cout << "\t\t\t\t__________________________________\n";
        cout << "\t\t\t\t                                  \n";
        cout << "\t\t\t\t        (1) Administrator          \n";
        cout << "\t\t\t\t                                  \n";
        cout << "\t\t\t\t        (2) Buyer                  \n";
        cout << "\t\t\t\t                                  \n";
        cout << "\t\t\t\t        (3) Exit                   \n";
        cin >> choice;

        switch (choice) {
            case 1:
                cout << "\t\t\t  Enter email    \n";
                cin >> email;
                cout << "\t\t\t  password   \n";
                cin >> password;

                if ((email == "rushikeshdige25@gmail.com" && password == "rushikesh25") ||
                    (email == "sachinlad33@gmail.com" && password == "sachin33")) {
                    administrator();
                } else {
                    cout << "Invalid email or password\n";
                }
                break; 

            case 2: {
                buyer();
                break;
            }
            case 3: {
                exit(0); 
            }
            default:
                cout << "Please Select from the given options\n";
        }
        goto m;
    }

void shopping ::administrator()
{    
    m:
    int choice;
    cout<<"\n\n\n\t\t\t Administrator Menu";
    cout<<"\n\t\t\t|____(1)Add the product_____|";
    cout<<"\n\t\t\t|                           |";
    cout<<"\n\t\t\t|____(2)Modify The Product__|";
    cout<<"\n\t\t\t|                           |";
    cout<<"\n\t\t\t|____(3)Delete The Product__|";
    cout<<"\n\t\t\t|                           |";
    cout<<"\n\t\t\t|____(4)Back To Main Menu___|";
    cout<<"\n\n\t Please Enter Your Choice";
    cin>>choice;
    switch(choice)
    {
        case 1: add();
        break;
        case 2: edit();
        break;
        case 3: rem();
        break;
        case 4: menu();
        break;
        default:
        cout<<"Invalid Choice";
    }
    goto m;
}

 void shopping :: buyer()
 {    
    m:
    int choice;
    cout<<"\n\t\t\t____________________________________";
    cout<<"\n\t\t\t|             Buyer                |";
    cout<<"\t\t\t\t|__________________________________|";
    cout<<"\n\t\t\t|         (1) Buy product          |";
    cout<<"\t\t\t\t|__________________________________|";
    cout<<"\n\t\t\t|                                  |";
    cout<<"\t\t\t\t|__________________________________|";
    cout<<"\n\t\t\t|         (2) Go Back              |";
    cout<<"\t\t\t\t|__________________________________|";
    cout<<"\n\t\t\tEnter your choice:\t   ";
    cin>>choice;
    switch(choice)
    {
        case 1: receipt(); break;
        case 2: menu(); break;
        default:
            cout<<"Invalid choice";
        
    }
    goto m;
 }
 void shopping ::add()
 {
    m:
    fstream data;
    int c;
    int token=0;
    float p;
    float d;
    string n;
    

cout<<"\n\n\t\t\t  Add New product";
cout<<"\n\n\t Product code of the product ";
cin>>pcode;
cout<<"\n\n\t Name of the product";
cin>>pname;
cout<<"\n\n\t Price of product";
cin>>price;
cout<<"\n\n\t Discount on product";
cin>>dis;

data.open("database.txt",ios::in);
if(!data)
{
data.open("database.txt",ios::app|ios::out);
data<<" "<<pcode<<" "<<pname<<" "<<price<<" "<<dis<<" "<<"\n";
data.close();
}
else
{
    data>>c>>n>>p>>d;
    while(!data.eof())
    {
        if(c==pcode)
        {
            token++;
        }
        data>>c>>n>>p>>d;
    }
    data.close();
if(token==1)
goto m;

else{
    data.open("database.txt",ios::app|ios::out);
    data<<" "<<pcode<<" "<<pname<<" "<<price<<" "<<dis<<" "<<"\n";
    data.close();
} 
}
 cout<<"\n\n\t\t  Record inserted!";
}

 void shopping :: edit()
 {
    fstream data,data1;
    int pkey;
    int token=0;
    int c;
    float p;
    float d;
    string n;
    
    cout<<"\n\t\t\t| Modify your product  |";
    cout<<"\n\t\t\t|  product code        |";
    cin>>pkey;
    
    data.open("database.txt",ios::in);
    if(!data)
    {
    cout<<"\n\nFile Doesn't Exist! ";
}
else
{
data1.open("database1.txt",ios::app|ios::out);
data>>pcode>>pname>>price>>dis;

while(!data.eof())
{
    if(pkey==pcode)
    {
        cout<<"\n\t\t product new code";
        cin>>c;
        cout<<"\n\t\t Name of the product";
        cin>>n;
        cout<<"\n\t\t Price";
        cin>>p;
        cout<<"Discount";
        cin>>d;
        
        data1<<" "<<c<<" "<<n<<" "<<p<<" "<<d<<"\n";
        cout<<"\n\n\t\t Record edited";
        token++;
    }
    else{
        data1<<" "<<pcode<<" "<<pname<<" "<<price<<" "<<dis<<"\n";
    }
    data>>pcode>>pname>>price>>dis;
}
data.close();
data1.close();
remove("database.txt");
rename("database1.txt","database.txt");

if(token==0)
{
    cout<<"Record Not Found";
      }
   }
}
 void shopping::rem()
 {
    fstream data,data1;
    int pkey;
    int token=0;
    cout<<"\n\n\t Delete product";
    cout<<"\n\n\t Enter the product code";
    cin>>pkey;
    data.open("database.txt",ios::in);
    if(!data)
    {
        cout<<"File Doesnt Exist";
    }
    else{
        data1.open("database1.txt",ios::app|ios::out);
        data>>pcode>>pname>>price>>dis;
        while(!data.eof())
        {
            if(pcode==pkey)
            {
                cout<<"\n\n\t Product Deleted Succesfully";
                token++;
            }
            else{
                data<<" "<<pcode<<" "<<pname<<" "<<price<<" "<<dis<<"\n";
            }
            data>>pcode>>pname>>price>>dis;
        }
        data.close();
        data1.close();
        remove("database.txt");
        rename("database1.txt","database.txt");
        
        if(token==0)
        {
            cout<<"\n\n Record Not Found";
        }
    }
 }
 void shopping:: list()
 {
fstream data;
data.open("database.txt",ios::in);
cout<<"\n\n|_______________________________________|\n";
cout<<"Product no\t\tName\t\tPrice\n";
cout<<"\n\n|_______________________________________|\n";

data>>pcode>>pname>>price>>dis;
while(!data.eof())
{
    cout<<pcode<<"\t\t"<<pname<<"\t\t"<<price<<"\n";
    data>>pcode>>pname>>price>>dis;
}
data.close();
}

 void shopping:: receipt()
 {
    m:
    fstream data;
    int arrc[100];
    int arrq[100];
    char choice;
    int c=0;
    float amount=0;
    float dis=0;
    float total=0;
    cout<<"\n\n\t\t\t\t  RECEIPT";
    
    data.open("database.txt",ios::in);
    if(!data)
    {
        cout<<"\n\n Empty database";
    }
    else
    {
        data.close();
        list();

        cout<<"\n|_______________________________________|\n";
        cout<<"\n                                         \n";
        cout<<"          Plese plase the order            \n";
        cout<<"\n|_______________________________________|\n";
        do{
            cout<<"\n\n Enter the product code";
            cin>>arrc[c];
            cout<<"\n\n Enter the product Quantity";
            cin>>arrq[c];
            for(int i=0;i<c;i++)
            {
                if(arrc[c]==arrc[i])
                {
                    cout<<"\n\n Duplicate product code. please try again";
                    goto m;
                }
            }
            c++;
            cout<<"\n\nDo you want to buy another product yes or no";
            cin>>choice;
        }
        while(choice=='y');
        cout<<"\n\n\t\t\t|________________Receipt___________|\n";
        cout<<"\nproduct no\t product name\tproduct quantity\t price\tamount\tdiscount";
         for(int i=0;i<c;i++)
         {
            data.open("database.txt",ios::in);
            data>>pcode>>pname>>price>>dis;
            
            while(!data.eof())
            {
                if(pcode==arrc[i])
                {
                    amount=price*arrq[i];
                    dis=amount-(amount*dis/100);
                    total=total+dis;
                    cout<<"\n"<<pcode<<"\t\t"<<pname<<"\t\t"<<arrq[i]<<"\t\t"<<price<<"\t"<<amount<<"\t\t"<<dis;
                }
                data>>pcode>>pname>>price>>dis;
            }
         }
         data.close();
    }
    cout<<"\n\n|___________________________________|\n";
    cout<<"\n Total Amount:"<<total;
    
     }
     int main()
     {
        shopping s;
        s.menu();
     }