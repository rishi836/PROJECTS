#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define TOTAL_QUESTIONS 40
#define QUIZ_QUESTIONS 40

void shuffle(int arr[], int n) {
    for (int i = n - 1; i > 0; i--) {
        int j = rand() % (i + 1);
        int temp = arr[i];
        arr[i] = arr[j];
        arr[j] = temp;
    }
}


int main() {
    srand(time(NULL));

    
    int found=0;
    char *questions[TOTAL_QUESTIONS] = {
    "Who is the father of the C language?",
    "What is the size of int in C?",
    "Which keyword is used to define a constant in C?",
    "Which data type is used to store a single character?",
    "What will sizeof(char) return?" ,
    "What is the extension of a C program file?",
    "How do you comment a single line in C?"  ,
    "Which function is used to print to the console?" , 
    "Which header file is required for printf() and scanf()?",  
    "What will be the output of printf(\"%d\", 5/2);",
    "Which operator is used for address-of?",
    "How do you declare a pointer in C?",
    "Which keyword is used to exit a loop early?",
    "Which loop executes at least once?",
    "What does sizeof(int*) return?",
    "What is the default value of an uninitialized int variable in C?",
    "Which header file contains the malloc() function?",
    "What does return 0; indicate in main()?",
    "What will printf(\"%c\", 'A' + 1); output?",
    "What is the function of getchar()?",
    "What will printf(\"%d\", sizeof(float)); return?",
    "Which loop is used for traversing an array?",
    " What is the purpose of typedef?",
    "What is the function of free()?",
    "What is #define used for?",
    "What is void in C?",
    " What is NULL in C?",
    " What is the output of printf(\"%d\", 10+20);?",
    "Which of the following is used to define a preprocessor macro?",
    "Which function is used to compare two strings in C?",
    "Which header file is needed for using the strcpy() function?",
    "Which header file is required for using the exit() function?",
    "What is the difference between ++i and i++?",
    "What is a dangling pointer?",
    "Which of the following is a valid file opening mode in C?",
    "All keywords in C are in ____________",
    "What is the result of a logical or relational expression in C?",
    "What is the size of a double data type in C on a standard 32-bit system?",
    "Which of the following cannot be a variable name in C?",
    "Which of the following operators has the highest precedence in C?"
    };

    char *options[TOTAL_QUESTIONS][4] = {
        {"Bjarne Stroustrup" ,"James Gosling","Dennis Ritchie ","Guido van Rossum"},
        {"2 bytes","4 bytes","Compiler-dependent","8 bytes"},
        {"const","constant","final","static"},
        {"char","string","int","float"},
        {"1","2","4","Compiqler-dependent"},
        {".cpp",".c",".py",".java"},
        {"/* comment */","// comment","# comment","$ comment"},
        {"print()","write()","printf()","cout"},
        {"stdlib.h","std.h", "string.h","stdio.h"},
        {"2.5","2","2.0","Error"},
        { "&","*","%","#"},
        {"int ptr;"," int *ptr;","ptr *int;", "pointer int ptr;"},
        {"stop","break"," return"," continue"},
        {"for","while","do-while","if-else"},
        { "2","4","8","Compiler-dependent"},
        {"0","Garbage value","NULL","Undefined"},
        {"stdio.h","stdlib.h","malloc.h","memory.h"},
        {"Successful execution","Error occurred"," Infinite loop"," End of program"},
        { "A","B", "66"," Error"},
        {"Reads a string","Reads an integer","Reads a single character","None of the above"},
        {"Compiler-dependent","2","8","4"},
        {"while","for","do-while","switch"},
        {"Define macros"," Create new data type names","Allocate memory", "Define loops"},
        {"Allocates memory","Creates variables","Release memory","None of the above"},
        {"Memory allocation","Creating macros","File handling","Loop execution"},
        { "Data type","Keyword","Return type","All of the above"},        // Add 45 more sets of options...
        { "0","Undefined value","Unused memory","Empty string"},  
        {"30","10+20","1020","Error"},
        {"#include","#define","#ifdef","#ifndef"},
        {"10","30","0","20"},
        {"compare()","strcomp()","equals()","strcmp()"},
        { "stdio.h","conio.h","string.h","stdlib.h"},
        { "stdio.h","conio.h","stdlib.h","math.h"},
        {"No difference"
           " b) ++i increments then returns, i++ returns then increments"
            "c) ++i returns then increments, i++ increments then returns"
            " ++i is for integers, i++ is for floats"
            },
        {   " A pointer that points to a valid memory location",
            " A pointer that points to a memory location that has been freed",
            " A pointer that points to NULL",
            "A pointer that is not initialized"},
        {"ra","xy","wb+","op"},
        { "Lowercase letters",
            "Uppercase letters",
            " CamelCase letters",
            "None of the mentioned"},
        {  " True or False",
             "0 or 1",
             " 0 if an expression is false and any positive number if an expression is true",
             "None of the mentioned"
            },
        {"2 bytes","4 bytes","8 bytes","16 bytes"},
        {" volatile","true","friend","export"},
        {"* (multiplication)","+ (addition)","&& (logical AND)","|| (logical OR)"}
    };

    int answers[TOTAL_QUESTIONS] = {3,3,1,1,1,2,2,3,4,2,1,2,2,3,4,2,2,1,2,3,
                  4, 2,2,3,2,1,1,2,4,4,3,3,2,2,3,1,2,3,1};

    int play_again;
    
     do {
        int score = 0, answer;
        printf("\n!! Welcome to the Quiz Game, %s !!\n");

        do {
            printf("\nEnter 7 to start the game: ");
            scanf("%d",&play_again);
            while(getchar()!='\n');
            if (play_again != 7) 
            printf("\nInvalid input. Try again.");
        } while (play_again != 7);

        printf("\n-- Game has started --\n"); 

        int question_order[TOTAL_QUESTIONS];
        for (int i = 0; i < TOTAL_QUESTIONS; i++) 
        question_order[i] = i;
        shuffle(question_order, TOTAL_QUESTIONS);

        for (int i = 0; i < QUIZ_QUESTIONS; i++) 
        {
            int q_index = question_order[i];
            printf("\n%d) %s\n", i + 1, questions[q_index]);
            for (int j = 0; j < 4; j++) {
                printf("%d) %s\n", j + 1, options[q_index][j]);
            }

            printf("Enter your answer: ");
            scanf("%d", &answer);

            if (answer == answers[q_index]) {
                printf("Correct answer!\n");
                score++;
            } else {
                printf("Wrong answer!\n");
            }
        }

        printf("\nQuiz over! Your final score is: %d/%d\n", score, QUIZ_QUESTIONS);

       /*  FILE *file = fopen("result1.txt", "a");
        if (file == NULL) {
            printf("Error opening results file!\n");
            return 1;
        }
        fprintf(file, "Player: %s | Score: %d/%d\n", logged_in_user, score, QUIZ_QUESTIONS);
        fclose(file);

        printf("\nYour result has been saved.\n");
 */
        printf("\nDo you want to restart the quiz? Enter 7 to restart or any other key to exit: ");
        scanf("%d",&play_again);
        while (getchar()!='\n');
        {
            /* code */
        }
        
    } while (play_again == 7);

    printf("\n* Thank you for playing the game! *\n");
    return 0;
}